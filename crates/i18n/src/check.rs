//! The one validator of a Fluent file against English, its coverage, and the remote panel's projection: `checks`, the
//! settings and the panel read the same answers.

use std::collections::{BTreeMap, BTreeSet};

use fluent_syntax::{
    ast::{CallArguments, Entry, Expression, InlineExpression, Pattern, PatternElement},
    parser,
};

/// A message id's prefix: the panel's messages, kept apart from the desktop's.
pub const PANEL: &str = "panel-";
/// The built-in source's messages in the app's catalogs.
pub const WAND: &str = "wand-";

#[derive(Clone, Copy, Default, Debug, PartialEq, Eq)]
pub struct Count {
    /// English's messages.
    pub total: usize,
    pub valid: usize,
    pub missing: usize,
    /// Messages English does not have.
    pub extra: usize,
    /// Present but unusable: empty, repeated, a reference that does not resolve, an English `$variable` dropped or one
    /// English neither takes nor names as optional.
    pub broken: usize,
}

#[derive(Clone, Default, Debug, PartialEq, Eq)]
pub struct Coverage {
    pub all: Count,
    pub app: Count,
    pub wand: Count,
    pub panel: Count,
    /// What is broken, one line each, for a log.
    pub problems: Vec<String>,
}

impl Coverage {
    /// Whole percent of English's messages that are valid.
    pub fn percent(&self) -> u32 {
        (self.all.valid * 100).checked_div(self.all.total).unwrap_or(100) as u32
    }

    /// Counts one message by `add` in `all` and in its part.
    fn tally(&mut self, id: &str, add: impl Fn(&mut Count)) {
        add(&mut self.all);
        add(match () {
            _ if id.starts_with(PANEL) => &mut self.panel,
            _ if id.starts_with(WAND) => &mut self.wand,
            _ => &mut self.app,
        });
    }
}

/// A message as checked: its `$variables` and the messages and terms it names.
#[derive(Default)]
struct Message {
    empty: bool,
    variables: BTreeSet<String>,
    /// Those its comment names (`# Optional selector: $count`): given by the code, which a translation may use too.
    optional: BTreeSet<String>,
    /// Each as written, `id` or `id.attribute`.
    references: BTreeSet<String>,
    attributes: BTreeSet<String>,
}

/// Each id's messages (a repeated id has two), and the syntax errors.
fn read(ftl: &str) -> (BTreeMap<String, Vec<Message>>, Vec<String>) {
    let (resource, errors) = match parser::parse(ftl) {
        Ok(resource) => (resource, Vec::new()),
        Err((resource, errors)) => (resource, errors.iter().map(|error| format!("does not parse: {error:?}")).collect()),
    };
    let mut messages: BTreeMap<String, Vec<Message>> = BTreeMap::new();
    for entry in resource.body {
        let (id, value, attributes, comment) = match entry {
            Entry::Message(message) => (message.id.name.to_owned(), message.value, message.attributes, message.comment),
            Entry::Term(term) => (format!("-{}", term.id.name), Some(term.value), term.attributes, term.comment),
            _ => continue,
        };
        let named = comment.iter().flat_map(|comment| comment.content.iter()).flat_map(|line| line.split('$').skip(1));
        let optional = named.map(|rest| rest.split(|c: char| !(c.is_alphanumeric() || c == '-' || c == '_')).next().unwrap_or_default());
        let optional = optional.filter(|name| !name.is_empty()).map(str::to_owned).collect();
        let own = attributes.iter().map(|attribute| attribute.id.name.to_owned()).collect();
        let mut message = Message { empty: value.as_ref().is_none_or(blank), optional, attributes: own, ..Message::default() };
        for pattern in value.iter().chain(attributes.iter().map(|attribute| &attribute.value)) {
            walk_pattern(pattern, &mut message);
        }
        messages.entry(id).or_default().push(message);
    }
    (messages, errors)
}

/// Only spaces written, or an empty quote (`{ "" }`); a quoted space is a mark (`number-group`).
fn blank(pattern: &Pattern<&str>) -> bool {
    pattern.elements.iter().all(|element| match element {
        PatternElement::TextElement { value } => value.trim().is_empty(),
        PatternElement::Placeable { expression: Expression::Inline(InlineExpression::StringLiteral { value }) } => value.is_empty(),
        PatternElement::Placeable { .. } => false,
    })
}

fn walk_pattern(pattern: &Pattern<&str>, into: &mut Message) {
    for element in &pattern.elements {
        if let PatternElement::Placeable { expression } = element {
            walk_expression(expression, into);
        }
    }
}

fn walk_expression(expression: &Expression<&str>, into: &mut Message) {
    match expression {
        Expression::Select { selector, variants } => {
            walk_inline(selector, into);
            variants.iter().for_each(|variant| walk_pattern(&variant.value, into));
        }
        Expression::Inline(inline) => walk_inline(inline, into),
    }
}

fn reference(id: &str, attribute: Option<&fluent_syntax::ast::Identifier<&str>>) -> String {
    attribute.map_or_else(|| id.to_owned(), |attribute| format!("{id}.{}", attribute.name))
}

/// A message or term `given` has, and the attribute it names.
fn resolves(reference: &str, given: &BTreeMap<String, Vec<Message>>) -> bool {
    match reference.split_once('.') {
        Some((id, attribute)) => given.get(id).is_some_and(|found| found[0].attributes.contains(attribute)),
        None => given.contains_key(reference),
    }
}

/// The panel ships alone: what it names must ship with it.
fn closed(reference: &str) -> bool {
    reference.strip_prefix('-').unwrap_or(reference).starts_with(PANEL)
}

fn walk_arguments(arguments: &CallArguments<&str>, into: &mut Message) {
    arguments.positional.iter().chain(arguments.named.iter().map(|named| &named.value)).for_each(|value| walk_inline(value, into));
}

fn walk_inline(inline: &InlineExpression<&str>, into: &mut Message) {
    match inline {
        InlineExpression::VariableReference { id } => drop(into.variables.insert(id.name.to_owned())),
        InlineExpression::MessageReference { id, attribute } => drop(into.references.insert(reference(id.name, attribute.as_ref()))),
        InlineExpression::TermReference { id, attribute, arguments: called } => {
            into.references.insert(reference(&format!("-{}", id.name), attribute.as_ref()));
            if let Some(called) = called {
                walk_arguments(called, into);
            }
        }
        InlineExpression::FunctionReference { arguments: called, .. } => walk_arguments(called, into),
        InlineExpression::Placeable { expression } => walk_expression(expression, into),
        InlineExpression::StringLiteral { .. } | InlineExpression::NumberLiteral { .. } => {}
    }
}

/// `ftl` against `english` (English against itself checks English). A translation may be partial: what it lacks shows
/// in English, so it is counted, not refused.
pub fn coverage(english: &str, ftl: &str) -> Coverage {
    let (wanted, _) = read(english);
    let (given, errors) = read(ftl);
    let mut coverage = Coverage { problems: errors, ..Coverage::default() };
    for (id, english) in wanted.iter().filter(|(id, _)| !id.starts_with('-')) {
        coverage.tally(id, |count| count.total += 1);
        let Some(found) = given.get(id) else {
            coverage.tally(id, |count| count.missing += 1);
            continue;
        };
        match problem(id, found, &english[0], &given) {
            Some(why) => {
                coverage.problems.push(format!("{id}: {why}"));
                coverage.tally(id, |count| count.broken += 1);
            }
            None => coverage.tally(id, |count| count.valid += 1),
        }
    }
    // Terms are not counted; what breaks in one is still listed.
    for (id, found) in given.iter().filter(|(id, _)| id.starts_with('-')) {
        coverage.problems.extend(unresolved(id, &found[0], &given).map(|why| format!("{id}: {why}")));
    }
    let extra = given.keys().filter(|id| !id.starts_with('-') && !wanted.contains_key(*id));
    for id in extra {
        coverage.problems.push(format!("{id}: not in English"));
        coverage.tally(id, |count| count.extra += 1);
    }
    coverage
}

fn problem(id: &str, found: &[Message], english: &Message, given: &BTreeMap<String, Vec<Message>>) -> Option<String> {
    let message = &found[0];
    if found.len() > 1 {
        return Some("defined twice".into());
    }
    if message.empty {
        return Some("empty".into());
    }
    if let Some(why) = unresolved(id, message, given) {
        return Some(why);
    }
    let allowed = |name: &String| english.variables.contains(name) || english.optional.contains(name);
    let fits = english.variables.is_subset(&message.variables) && message.variables.iter().all(allowed);
    (!fits).then(|| format!("takes {:?}, English {:?}", message.variables, english.variables))
}

/// A reference that does not resolve, or one a panel message or term makes outside the panel.
fn unresolved(id: &str, message: &Message, given: &BTreeMap<String, Vec<Message>>) -> Option<String> {
    if let Some(gone) = message.references.iter().find(|reference| !resolves(reference, given)) {
        return Some(format!("names {gone}, which it lacks"));
    }
    let outside = message.references.iter().find(|reference| !closed(reference)).filter(|_| closed(id));
    outside.map(|outside| format!("names {outside}, outside the panel"))
}

/// A language's `ftl`, then what it lacks of `english` as comments: a translator takes the leading `# ` off a message
/// and translates it. What is there already, even broken, stays as it is.
pub fn template(english: &str, ftl: &str) -> String {
    let (given, _) = read(ftl);
    let mut out = ftl.to_owned();
    if !out.is_empty() && !out.ends_with('\n') {
        out.push('\n');
    }
    let mut started = false;
    for (_, lines) in entries(english).into_iter().filter(|(id, _)| !given.contains_key(*id)) {
        if !std::mem::replace(&mut started, true) {
            out.push_str("\n# Not translated yet: take the leading \"# \" off a message and translate it.\n\n");
        }
        for line in lines {
            out.push_str("# ");
            out.push_str(line);
            out.push('\n');
        }
        out.push('\n');
    }
    out
}

/// A file's entries as written, `(id, lines)`, the comment right above one going with it; cut as `panel_projection` cuts.
fn entries(ftl: &str) -> Vec<(&str, Vec<&str>)> {
    let mut found: Vec<(&str, Vec<&str>)> = Vec::new();
    let mut notes: Vec<&str> = Vec::new();
    let mut open = false;
    for line in ftl.lines() {
        if line.is_empty() || line.starts_with('#') {
            open = false;
            match line.is_empty() {
                true => notes.clear(),
                false => notes.push(line),
            }
        } else if starts_entry(line) {
            let id = line.split('=').next().unwrap_or_default().trim();
            found.push((id, notes.drain(..).chain([line]).collect()));
            open = true;
        } else if let (true, Some((_, lines))) = (open, found.last_mut()) {
            lines.push(line);
        }
    }
    found
}

/// An entry starts in the first column; a select's `}` there closes the one above.
fn starts_entry(line: &str) -> bool {
    line.starts_with(|c: char| !c.is_whitespace() && c != '}')
}

/// A Fluent file's `panel-*` messages and `-panel-*` terms, as written: an entry starts in the first column, a select's
/// `}` closes the one above. The panel's build makes the same cut (`web/panel/locales.ts`).
pub fn panel_projection(ftl: &str) -> String {
    let mut keep = false;
    let mut kept = String::with_capacity(ftl.len() / 8);
    for line in ftl.lines() {
        if starts_entry(line) {
            keep = line.starts_with(PANEL) || line.starts_with(&format!("-{PANEL}"));
        }
        if keep {
            kept.push_str(line);
            kept.push('\n');
        }
    }
    kept
}
