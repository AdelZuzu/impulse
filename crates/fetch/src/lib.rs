//! Public files over HTTPS: a blocking GET for CDNs (catalog, art, trainer DLLs).

use std::{sync::LazyLock, time::Duration};

use anyhow::{Result, anyhow, bail};
use ureq::{Agent, http::HeaderValue};
use url::{Host, Url};

mod guarded;

pub use guarded::{Refused, guarded};

// Public CDNs send no CORS headers, so the null-origin bridge cannot read them.
static AGENT: LazyLock<Agent> = LazyLock::new(|| {
    Agent::config_builder()
        .http_status_as_error(false)
        // Redirect hops are checked by hand so HTTPS never downgrades to HTTP.
        .max_redirects(0)
        .user_agent("Impulse")
        // Covers connecting and reading the body: a server that stalls must not hold a worker, or a run, forever.
        .timeout_global(Some(Duration::from_secs(120)))
        // Map tiles load 6 at a time; a reopened connection costs a TLS handshake.
        .max_idle_connections_per_host(6)
        .max_idle_age(Duration::from_secs(90))
        .build()
        .into()
});

/// The most bytes a body may have.
pub const MAX_BODY: u64 = 64 << 20;
const MAX_REDIRECTS: usize = 5;

pub struct Response {
    pub status: u16,
    pub etag: Option<String>,
    pub body: Vec<u8>,
    /// Who answered an error (`server`, `cf-ray`, `cf-cache-status`), for the log; empty for a success.
    pub edge: String,
}

impl Response {
    fn of(answer: &Answer, body: Vec<u8>) -> Self {
        let (status, headers) = (answer.status().as_u16(), answer.headers());
        let etag = headers.get("etag").and_then(|v| v.to_str().ok()).map(|v| v.trim_start_matches("W/").trim_matches('"').to_owned());
        let named = |name| headers.get(name).and_then(|v| v.to_str().ok()).map(|v| format!("{name} {v}"));
        let edge = if status < 400 { Vec::new() } else { ["server", "cf-ray", "cf-cache-status"].into_iter().filter_map(named).collect() };
        Self { status, etag, body, edge: edge.join(", ") }
    }
}

type Answer = ureq::http::Response<ureq::Body>;

/// Follows redirects by hand: `check` judges the first URL and every hop, `call` asks one (`true` for the first).
fn follow(
    mut current: Url,
    check: impl Fn(&Url) -> Result<()>,
    mut call: impl FnMut(&Url, bool) -> Result<Answer, ureq::Error>,
) -> Result<(Url, Answer)> {
    for hop in 0..=MAX_REDIRECTS {
        check(&current)?;
        let answer = call(&current, hop == 0).map_err(|e| failed("GET", &current, e))?;
        let location = answer.headers().get("location").and_then(|v| v.to_str().ok());
        match redirect_target(&current, answer.status().as_u16(), location)? {
            Some(next) => current = next,
            None => return Ok((current, answer)),
        }
    }
    bail!("too many redirects")
}

fn redirect_target(base: &Url, status: u16, location: Option<&str>) -> Result<Option<Url>> {
    if !matches!(status, 301 | 302 | 303 | 307 | 308) {
        return Ok(None);
    }
    let Some(location) = location else { return Ok(None) };
    // Relative locations resolve against the hop that sent them.
    let next = base.join(location).map_err(|_| anyhow!("redirect to an invalid URL"))?;
    Ok(Some(next))
}

/// `error` named by its host alone: a URL's query may hold a private feed's token.
fn failed(op: &str, url: &Url, error: ureq::Error) -> anyhow::Error {
    let host = url.host_str().unwrap_or_default();
    match error {
        ureq::Error::Other(inner) if inner.is::<Refused>() => {
            anyhow::Error::new(Refused).context(format!("{op} {host}: no public address"))
        }
        ureq::Error::BadUri(_) | ureq::Error::RequireHttpsOnly(_) => anyhow!("{op} {host}: bad URL"),
        other => anyhow::Error::new(other).context(format!("{op} {host}")),
    }
}

fn loopback(url: &Url) -> bool {
    match url.host() {
        Some(Host::Ipv4(ip)) => ip.is_loopback(),
        Some(Host::Ipv6(ip)) => ip.is_loopback(),
        Some(Host::Domain(host)) => host.eq_ignore_ascii_case("localhost"),
        None => false,
    }
}

/// Blocking GET; `etag` makes it conditional (304 has an empty body).
pub fn get(url: &str, etag: Option<&str>) -> Result<Response> {
    let first = Url::parse(url).map_err(|_| anyhow!("not a valid URL"))?;
    // Plain http only to this machine (a feed under test), and never after https.
    let plain = first.scheme() == "http";
    let check = |hop: &Url| match hop.scheme() {
        "https" => Ok(()),
        "http" if plain && loopback(hop) => Ok(()),
        scheme => bail!("{} over {scheme} refused", hop.host_str().unwrap_or_default()),
    };
    let if_none_match = etag.and_then(|tag| HeaderValue::from_str(&format!("\"{tag}\"")).ok());
    let (at, mut answer) = follow(first, check, |hop, first| {
        let request = AGENT.get(hop.as_str());
        match if_none_match.as_ref().filter(|_| first) {
            Some(tag) => request.header("If-None-Match", tag).call(),
            None => request.call(),
        }
    })?;
    // An error's body is never used: one past the limit must not hide its status. A 304 sends none, yet may name an
    // encoding (GitHub's does): reading it would fail in the decoder.
    let body = match answer.status().as_u16() {
        304 | 400.. => Vec::new(),
        _ => answer.body_mut().with_config().limit(MAX_BODY).read_to_vec().map_err(|e| failed("read", &at, e))?,
    };
    Ok(Response::of(&answer, body))
}

#[cfg(test)]
mod tests {
    use std::{
        io::{Read, Write},
        net::TcpListener,
        thread,
    };

    use super::*;

    /// GitHub answers a conditional request with a 304 that names an encoding and sends no body.
    #[test]
    fn a_not_modified_answer_that_names_an_encoding_has_no_body() {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let url = format!("http://{}/feed", listener.local_addr().unwrap());
        let server = thread::spawn(move || {
            let (mut stream, _) = listener.accept().unwrap();
            let _ = stream.read(&mut [0; 1024]);
            stream.write_all(b"HTTP/1.1 304 Not Modified\r\nETag: \"x\"\r\nContent-Encoding: gzip\r\nConnection: close\r\n\r\n").unwrap();
        });
        let response = get(&url, Some("x")).unwrap();
        server.join().unwrap();
        assert_eq!((response.status, response.etag.as_deref(), response.body.len()), (304, Some("x"), 0));
    }

    #[test]
    fn a_bad_etag_asks_unconditionally_and_errors_name_the_host_alone() {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let addr = listener.local_addr().unwrap();
        let server = thread::spawn(move || {
            let (mut stream, _) = listener.accept().unwrap();
            let _ = stream.read(&mut [0; 1024]);
            stream.write_all(b"HTTP/1.1 200 OK\r\nContent-Length: 2\r\nConnection: close\r\n\r\nok").unwrap();
        });
        let response = get(&format!("http://{addr}/feed"), Some("bad\ntag")).unwrap();
        server.join().unwrap();
        assert_eq!((response.status, response.body.as_slice()), (200, b"ok".as_slice()));
        let err = get(&format!("https://user:secret@{addr}/feed?token=SECRET"), None).err().unwrap();
        let msg = format!("{err:#}");
        assert!(!msg.contains("secret") && !msg.contains("SECRET") && !msg.contains("user"), "{msg}");
        assert!(get("http://example.com/feed", None).is_err());
    }
}
