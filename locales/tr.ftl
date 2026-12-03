## Shared

off = Kapalı
on = Açık
# decrease = Decrease
# increase = Increase
# reveal = Show password
# close = Close
# A number's marks: between thousands, before decimals.
number-group = .
number-decimal = ,

## Tray: Windows menu words

tray-open = Impulse'u aç
tray-stop = Trainerı durdur
tray-overlay = Overlay
tray-quit = Çık

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = bağlantı yok
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = giriş yapılmadı
failure-not-found = bulunamadı
failure-unsupported = henüz desteklenmiyor
failure-setup-needed = bir ayar eksik. Ayarlar → Genel bölümüne bak
failure-game-not-found = oyun bulunamadı
failure-launch-failed = başlatıcı oyunu başlatamadı, ayrıntılar logda
failure-not-started = oyun zamanında başlamadı: başlatıcısını kontrol edip tekrar deneyin
failure-not-running = oyun zamanında başlatılmadı: oyunu kendiniz başlatıp tekrar deneyin
failure-external-launch = bu trainer yalnızca kendiniz başlattığınız bir oyunla çalışır: oyunu başlatın, sonra Oyun + trainer düğmesine basın
failure-game-exited = oyun, trainer bağlanmadan kapandı
failure-refused = reddedildi
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = oyunun koruması trainer'lara izin vermiyor
failure-needs-64 = trainer oyunun 64 bit sürümünü istiyor: o sürümü başlatın
failure-needs-32 = trainer oyunun 32 bit sürümünü istiyor: o sürümü başlatın
failure-load-failed = trainer oyuna yüklenemedi, ayrıntılar logda
failure-trainer-failed = trainer oyunda başlamadı, ayrıntılar logda
failure-restart = oyun zaten çalışıyor: kapat, sonra buradan başlat
failure-internal = bir şeyler ters gitti, ayrıntılar logda
failure-place = { $why }. Ayarlar → Genel bölümüne bak

## Page

catalog-failed-tag = [ Katalog yok ]
catalog-failed = Oyun kataloğu açılamadı
catalog-failed-body = İndirilemedi: { $why }. Impulse bir sonraki açılışta tekrar dener.
library-filter = filtrele
picker-filter = oyun adı
# Optional selector: $count
page-search = { $trainers } trainer içinde ara
page-search-none = trainer ara
page-search-key = Ctrl K
page-add-game = Oyun ekle
page-get-on = { $store } üzerinden al
page-add-manually = Oyunu elle ekle...
page-signed-out = Oturum yok
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Overlay
page-star = Favori
page-folder = Oyunun klasörünü aç
page-launcher = { $launcher } üzerinden aç
page-source = Oyun seçenekleri
page-overlay-default = Overlay: ayarlardaki gibi
page-overlay-in-game = Overlay: oyun içi
page-overlay-over = Overlay: oyun üstü
# page-overlay-off = Overlay: off
page-custom = Özel
page-live = Aktif
page-active = { $active }/{ $total } açık
page-idle = Boşta
page-log = Log
page-binding = Tuşlara bas · Esc iptal · Bksp sıfırla
page-binding-unbind = Tuşlara bas · Esc iptal · Bksp sıfırla · Del kaldır
page-hotkeys-on = Kısayol açık
page-hotkeys-off = Kısayol kapalı
disclaimer-title = Başlamadan önce
# disclaimer-lead = Impulse is an unofficial app for your { $sources } account, not made or endorsed by { $sources }.
# disclaimer-does = What Impulse does
# disclaimer-does-sign-in = Signs in to your account.
# disclaimer-does-ask = Gets your games, trainers and maps from { $sources }.
# disclaimer-does-download = Downloads missing components only when you press Download.
# disclaimer-does-local = Keeps your sign-in and settings on this PC.
# disclaimer-not = What Impulse does not do
# disclaimer-not-password = Save your password or send it anywhere but { $sources }.
# disclaimer-not-change = Change your account or your { $sources } app.
# disclaimer-not-analytics = Collect analytics or send anything about you to its developers.
# disclaimer-risk = Trainers can get you banned in online games. Use them at your own risk.
disclaimer-accept = Kabul ediyorum
disclaimer-exit = Çık
signed-out-title = Giriş yapılamadı
signed-out-body = Impulse { $sources } hesabına giriş yapamadı. Uygulamanın bu bilgisayarda kurulu olduğunu, oturumunun açık olduğunu ve internete bağlı olduğunu kontrol edip tekrar dene. Giriş yapmadan trainerlar yüklenmez.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Yeniden dene
signed-out-why = Neden: { $why }
signed-out-trying = Giriş yapılıyor…
signed-out-close = Kapat
# signed-out-form-title = Sign in
# signed-out-unofficial = Unofficial sign-in
# signed-out-form-body = Impulse is not made by { $sources }. Your password goes only to { $sources } and is not kept.
# signed-out-login = Email or username
# signed-out-password = Password
# signed-out-sign-in = Sign in
# signed-out-confirm = Confirm you are human in the small window
# signed-out-no-account = No account?
# signed-out-sign-up = Create one
# signed-out-reset = Forgot password?
# setup-title = Components
# setup-title-missing = Missing
# setup-body = Impulse needs these to sign in and run trainers.
# setup-missing = Not on this PC
# setup-download = Download
# setup-update = Update to { $version }
# setup-cancel = Cancel
# setup-retry = Try again
# setup-why = Reason: { $why }
# setup-installing = Installing…
# setup-progress = { $done } of { $total } MB
# setup-progress-open = { $done } MB
# setup-check = Check for updates
# setup-checking = Checking…
# setup-current = Everything is up to date
# setup-open = Open
# page-minimize = Minimize
# page-maximize = Maximize
# page-restore = Restore

## Library

library-favorites = Favoriler
library-games = Oyunlar
library-no-match = Eşleşen oyun yok
library-add = + Ekle
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = Aktif
library-scanning-tag = [ Tarama ]
library-scanning = Kurulu oyunlar aranıyor
library-scanning-body = Oyun kataloğu ve başlatıcıların taranıyor.
library-empty-tag = [ Oyun yok ]
library-empty = Kurulu oyun bulunamadı
library-empty-body = Impulse, trainerı olan oyunları Steam, Epic, GOG, Ubisoft, Xbox, Rockstar ve EA'da arar.
library-source-exe = EXE  { $file }
library-source-add = + .exe ekle
library-source-change = .exe değiştir
library-source-remove = .exe kaldır
library-source-trainer = Trainer değiştir...
library-source-own-trainer = Kendi trainer'ı
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Oyun ekle
picker-owned = Birden fazla oyun bulundu. Hangisi?
picker-unowned = Katalogda eşleşme yok. Oyun adıyla ara
picker-in-library = { $store }  Kütüphanede
picker-prompt = Oyunun .exe dosyasını seç
picker-trainer-title = Trainer seç
picker-trainer = Önce diğer mağazalar, sonra ada göre: başka sürüm için trainer uymayabilir
picker-in-use = Kullanımda
picker-find-title = Oyun bul
picker-find = Tüm trainerlar ada göre · ↑ ↓ seç, Enter ile aç

## Cheats

cheats-failed-tag = [ Veri yok ]
cheats-failed = Hile listesi indirilemedi
cheats-failed-body = İndirilemedi: { $why }. Oyunu açtığında Impulse tekrar dener.
cheats-filter = hile ara
cheats-pinned = Sabit
cheats-kept = Bir kez indirilir, sonra diskte kalır.
cheats-notes = Oynamadan önce oku
cheats-no-trainer-tag = [ Trainer yok ]
cheats-no-trainer = { $game } için henüz trainer yok
cheats-no-trainer-body = Bu oyun için henüz trainer yok. Çıktığında kütüphanende görürsün.
cheats-other-store = Bu mağaza için henüz yok, ama { $store } sürümünde var. Sürümler mağazalar arasında farklı olabilir, bu yüzden seninkine uymayabilir.
cheats-use-trainer = { $store } trainer'ını kullan
cheats-other-trainer = Başka trainer...
cheats-not-installed = Kurulu değil · hileleri kullanmak için oyunu ekle
cheats-loading-tag = [ Yükleniyor ]
cheats-loading = Hile listesi yükleniyor
# Optional selector: $count
cheats-shown = { $shown } hile
cheats-no-match = Eşleşen hile yok
cheats-updated = Oyun güncellendi
cheats-updated-body = Oyunun sürümü trainerın desteklediği sürümden daha yeni. Trainer güncellenene kadar bazı hileler çalışmayabilir.
cheats-set = Ata
cheats-set-done = OK
cheats-execute = Uygula
cheats-execute-done = Tamam
cheats-save = Kaydet
# Optional selector: $count
cheats-saved = { $saved } kayıtlı
cheats-save-tip = Oturumu bitirirken açık bıraktığın hileler sonraki oturumda yeniden açılır.
cheats-reset = Sıfırla
cheats-no-collections = Koleksiyon yok
cheats-collect-tip = Açık hileleri koleksiyon olarak kaydet.
cheats-edit = Düzenle
cheats-delete = Sil
cheats-name-field = ad
cheats-cancel = İptal
cheats-name = Ad
cheats-icon = Simge
# Optional selector: $count
cheats-collection-mods = { $mods } hile
cheats-edit-collection = Koleksiyonu düzenle
cheats-new-collection = Yeni koleksiyon
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Tuşlara bas
hotkeys-off = Kapalı
hotkeys-in-game = Oyun içi
hotkeys-global = Genel
hotkeys-enabled = Kısayollar
hotkeys-enabled-hint = trainer kısayolları oturum boyunca çalışır
hotkeys-works-in = Nerede çalışır?
hotkeys-works-in-hint = oyun içi kısayollar sadece oyun penceresi öndeyken çalışır
hotkeys-bind-hint = Esc iptal · Bksp sıfırla · Del kaldır
hotkeys-clash = { $keys } zaten kullanımda: { $name }
hotkeys-clash-overlay = { $keys } overlay için ayrılmış
hotkeys-keep = İkisini de tut
hotkeys-rebind = Yeniden ata
hotkeys-shared-tip = başka bir hilede de bu kısayol var: ikisi de çalışır

## Trainer

trainer-none = Trainer yok
trainer-mods = { $count } hile
trainer-from = { $store } trainer
trainer-version = v{ $version }
trainer-version-unknown = Sürüm bilinmiyor
trainer-not-installed = Kurulu değil
trainer-update-pending = Güncelleme bekliyor
trainer-sessions = { $count ->
    [one] { $count } oturum
   *[other] { $count } oturum
}
trainer-played-min = { $count } dk
# Optional selector: $count
trainer-played-hours = { $hours } sa

## Run

run-no-cheats = hile listesi yüklenmedi
run-preparing = Trainer hazırlanıyor
run-launching = Oyun açılıyor
run-waiting = Oyun bekleniyor
run-attaching = Trainer yükleniyor
run-stopping = Trainer kapanıyor
run-stop = Durdur
run-launch = Oyun + trainer
run-enter = Enter
run-session = Oturum
run-last-session = Son oturum
run-active = Açık
run-hotkeys = Kısayol
run-idle = Trainer kapalı · hileler için başlat
run-unconfirmed-title = Oyun güncellendi
run-unconfirmed-body = Oyunun sürümü trainerın desteklediği sürümden daha yeni. Trainer güncellenene kadar bazı hileler çalışmayabilir. Yine de başlatılsın mı?
run-unconfirmed-skip = Her zaman başlat
run-ask-cancel = İptal
run-unconfirmed-play = Yine de başlat
run-unconfirmed-ask = Oyun güncellenince sor
run-unconfirmed-ask-hint = oyunun sürümü trainerın desteklediğinden yeniyse başlatmadan önce sor
run-outside-title = Oyunu kendiniz başlatın
run-outside-body = Bu trainer yalnızca Impulse dışında başlatılan bir oyuna bağlanır ve oyun çalışmıyor. Oyunu başlatın, yüklenmesini bekleyin, sonra Oyun + trainer düğmesine basın.
run-outside-start = Oyunu başlat
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Işınlanma başarısız: { $why }
map-failed-tag = [ Harita yok ]
map-failed = Harita açılamadı
map-failed-body = Yüklenemedi: { $why }.
map-title = Harita
map-none = Bu oyun için etkileşimli harita yok
map-link = Harita bağla
map-unlink = Bağı kaldır
map-link-title = Harita bağla
map-link-caption = Oyunu listeden seç
map-link-empty = Harita kaynaklarında bu adla bir oyun bulunamadı.
map-refresh = Yenile
map-loading-tag = [ Yükleniyor ]
map-loading = Harita yükleniyor
map-loading-body = İşaretler ve harita parçaları ilk yüklemeden sonra diskte kalır.
map-search = yer, grup veya kelime ara
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = Harita henüz tamamlanmadı. Bazı işaretler eksik olabilir ya da yer değiştirebilir.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Bulundu
map-found-count = Bulunan
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = Buldum
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = Bulunmayan
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Işınlan
# map-teleportable-only = Teleportable only
map-teleport-here = Buraya ışınlan
map-teleport-height = Işınlanma yüksekliği
map-teleport-height-hint = Haritadaki işaretlere ve noktalara ışınlanma yüksekliğine eklenir, oyun birimiyle
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Onayla
map-delete = Sil
# outdated, English now: Add my pin here
map-add-pin = İşaret ekle
map-my-pin = İşaretim
map-my-pins = İşaretlerim
# Optional selector: $count
map-pin-name = İşaret { $number }
map-name-field = işaret adı
map-note-field = not
map-no-pins = İşaret eklemek için haritaya sağ tıkla.
map-regions = Bölgeler
map-layer-regions = Bölgeler
# Optional selector: $count
map-places = { $places } yer
map-no-matches = Sonuç yok. Bir grup adı veya daha kısa bir kelimeyle ara.
# map-show-more = Show { $count } more
map-nearby = Yakında
map-copy = Kopyala
map-copied = Kopyalandı
map-hide-group = Haritada gizle: { $group }
map-pin-hide = Bu işareti gizle
map-pin-unhide = Bu işareti göster
map-pin-move = Taşı
map-add-media = Medya ekle
map-hidden-pins = Gizli işaretler
map-pin-drag = Alt + sürükle taşır
map-video = Video
map-photo = Fotoğraf
map-layer-labels = Yer adları
map-layer-clusters = Yakın işaretleri grupla
map-layer-mini-clusters = Mini haritada da
map-layer-rises = Yakındaki yükseklikler
map-axis-x = X
map-axis-y = Y
map-axis-z = Z
# map-open = Open map
# map-sidebar = Toggle sidebar
# map-media = Media
# map-follow = Follow player
# map-zoom-in = Zoom in
# map-zoom-out = Zoom out
# map-layers = Layers
# map-style = Map style
# map-show-on-map = Show on map
# map-more = More
# map-keys-game = With the game in front
# map-pin-off = Start the game to pin where you stand
# map-follow-off = Start the game to follow
# map-teleport-off = Start the game to teleport
# map-this-spot = This spot
# map-pin-name-new = My pin { $number }
# map-teleported = Teleported
# map-pin-deleted = Pin deleted
# map-with-key = { $name } ({ $key })
# map-keys-map = In the map
# map-find = Search
# map-sidebar-key = Ctrl B
# map-follow-key = F
# map-found-key = M
# map-teleport-key = T

## Overlay

overlay-dock-mods = Hile
overlay-dock-map = Harita
overlay-dock-session = Oturum
overlay-dock-minimap = Mini harita
overlay-minimap-tag = [ Mini harita ]
overlay-no-live-map = Canlı harita yok
overlay-no-live-map-hint = Mini haritanın seni takip etmesi için oyunun haritası olmalı ve trainer oyun içindeki konumunu okuyabilmeli.
overlay-mode = Mod
overlay-mode-hint = oyun içi modda katman, oyun izin veriyorsa doğrudan oyunun görüntüsüne çizilir ve odak oyunda kalır
overlay-mode-over = Oyun üstü
overlay-mode-in-game = Oyun içi
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = Kısayol
overlay-hotkey-hint = Ctrl, Shift veya Alt ile bir tuş seç. Başka uygulamalarda ya da hilelerde kullanılan bir kısayol olmasın. Sadece oyun penceresi öndeyken çalışır.
overlay-minimap-hotkey = Mini harita kısayolu
overlay-minimap-hotkey-hint = mini haritayı açıp kapatır; sadece oyun penceresi öndeyken çalışır
overlay-zoom-in-hotkey = Yakınlaştır
overlay-zoom-in-hotkey-hint = mini haritayı yakınlaştırır; sadece oyun penceresi öndeyken çalışır
overlay-zoom-out-hotkey = Uzaklaştır
overlay-zoom-out-hotkey-hint = mini haritayı uzaklaştırır; sadece oyun penceresi öndeyken çalışır
overlay-exclusive-title = Özel tam ekran
overlay-exclusive-body = Özel tam ekranda overlay görünmeyebilir veya oyun simge durumuna küçülebilir. En iyi sonuç için oyunun görüntü ayarlarından kenarlıksız pencere moduna geç.
overlay-exclusive-chip = Özel tam ekran · kenarlıksız pencereye geç
overlay-exclusive-skip = Bir daha gösterme
overlay-exclusive-ok = Tamam
overlay-exclusive-ask-hint = Overlay özel tam ekrandaki bir oyunun üzerinde açılırken sor.

## Settings

settings = Ayarlar
settings-appearance = Görünüm
settings-overlay = Overlay
settings-hotkeys = Kısayol
settings-app = Genel
settings-resources = Depolama
settings-plugins = Eklentiler
settings-about = Hakkında
accent = Vurgu rengi
accent-hint = yalnızca aktif durumu vurgular
sidebar = Yan çubuk
sidebar-hint = oyun adının yanında ne görünsün?
sidebar-number = Numara
sidebar-thumbnail = Küçük resim
panels = Paneller
panels-hint = harita ve oturum panelleri hilelerin üstünde mi, yanında mı?
panels-top = Üst
panels-side = Yan
# banner = Game banner
# banner-hint = The game's art behind its title
language = Dil
language-hint = Impulse'un arayüz dili
language-system = Sistem
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = Tepsiye küçült
close-to-tray-hint = Kapat düğmesi Impulse'u gizler. Çıkmak için sistem tepsisi simgesini kullan.
hide-from-capture = Kayıtta gizle
hide-from-capture-hint = ekran görüntüleri, kayıtlar ve yayınlarda Impulse penceresi görünmez
hide-from-capture-inside = oyun içi overlay oyunun görüntüsünün bir parçasıdır: yalnızca Impulse penceresi gizlenir, oyunun içine çizdikleri gizlenmez
folder-path = klasör yolu
folder-select = Klasörü seç
# folder-choices = Found folders
settings-sounds = Sesler
sounds-toggle-on = Açma
sounds-toggle-on-hint = hile açıldığında yükselen bir ses
sounds-toggle-off = Kapama
sounds-toggle-off-hint = hile kapandığında alçalan bir ses
sounds-slider = Kaydırıcılar
sounds-slider-hint = kaydırıcıyı sürüklerken her adımda bir tık
sounds-number = Sayılar
sounds-number-hint = değer değiştiğinde bir tık
sounds-button = Düğmeler
sounds-button-hint = hileyi uygulayan düğmeye basınca bir tık
sounds-selection = Seçenekler
sounds-selection-hint = farklı bir seçeneğe geçince çalan ses
sounds-listen = Dinle
sounds-choose = Özel ses için bir WAV dosyası seç
sounds-reset = Varsayılan sese dön
sounds-refused = WAV dosyası değil ya da 1 MB'tan büyük
sounds-prompt = Bir WAV dosyası seç

## Look

# look-preset = Presets
# look-preset-hint = Load or save a look
# look-preset-default = Default
# look-preset-web = Web
# look-name = Name
# look-save = Save
# look-rename = Rename
# look-delete = Delete
# look-refused-name = Give it a name
# look-refused-full = Too many saved looks: delete one
# look-refused-big = Too large to save
# look-accent-auto = Auto
# look-mode = Mode
# look-mode-hint = Dark or light
# look-mode-dark = Dark
# look-mode-light = Light
# look-style = Style
# look-style-hint = Soft, or a HUD's capitals and frames
# look-style-soft = Soft
# look-style-hud = HUD
# look-surface = Surface
# look-surface-hint = How panels sit over the page
# look-surface-flat = Flat
# look-surface-subtle = Subtle
# look-surface-glass = Glass
# look-stage = Background
# look-stage-hint = What lies behind everything
# look-stage-plain = Plain
# look-stage-clean = Clean
# look-stage-noisy = Noisy
# look-stage-grid = Grid
# look-stage-image = Image
# look-stage-video = Video
# look-media = File
# look-media-none = No file
# look-media-choose = Choose file
# look-blur = Blur
# look-blur-hint = Over the picture, in px
# look-fps = Max fps
# look-fps-hint = Frames a second the video draws
# look-dim = Dim
# look-dim-hint = How much of the page's color covers it
# look-density = Density
# look-density-hint = How much room a control takes
# look-density-compact = Compact
# look-density-comfortable = Comfortable
# look-density-spacious = Spacious
# look-motion = Motion
# look-motion-hint = How much of the interface moves
# look-motion-none = None
# look-motion-reduced = Reduced
# look-motion-full = Full
# look-theme = Theme
# look-layout = Layout
# look-color = Color
# look-details = Details
# look-advanced = Advanced
# look-lightness = Accent lightness
# look-lightness-hint = How light the picked color is
# look-chroma = Accent chroma
# look-chroma-hint = How vivid it is
# look-hue = Accent hue
# look-hue-hint = Where it sits on the color wheel
# look-contrast = Contrast
# look-contrast-hint = How strongly text and strokes stand off
# look-ground = Ground
# look-ground-hint = The page's lightness
# look-lift = Lift
# look-lift-hint = How far panels stand off the page
# look-pop-lift = Pop lift
# look-pop-lift-hint = The same for menus and dialogs
# look-tint = Tint
# look-tint-hint = The accent's hue in the greys
# look-veil = Veil
# look-veil-hint = Its own color over what is behind it
# look-frost = Frost
# look-frost-hint = The blur behind it, in px
# look-pop-veil = Pop veil
# look-pop-veil-hint = The same for menus and dialogs
# look-pop-frost = Pop frost
# look-pop-frost-hint = And their blur
# look-lens = Lens
# look-lens-hint = How far the edge bends what is behind
# look-radius = Radius
# look-radius-hint = How round the corners are, in px
# look-text = Text size
# look-text-hint = Body text, in px
# look-nose = Nose
# look-nose-hint = A pop points at its target
# look-font = Interface font
# look-mono = Mono font
# look-font-default = Default
# look-font-list = Installed fonts
# look-colors = Colors
# look-colors-hint = #RRGGBB, empty to derive
# look-color-page = Page
# look-color-text = Text
# look-color-success = Success
# look-color-warning = Warning
# look-color-danger = Danger
# look-color-info = Info
# look-color-unset = Derived
# look-file = Theme file
# look-file-hint = The look as JSON
# look-copy = Copy JSON
# look-paste = Paste JSON
# look-reset = Reset

## Remote

remote = Uzaktan kontrol
remote-open = Impulse'u telefondan kontrol et
remote-switch = Telefon erişimi
remote-hint = Impulse'u aynı ağa bağlı telefonundan kontrol et
remote-address = Adres
remote-address-hint = QR kodunu telefonunun kamerasıyla tara. Kod tek kullanımlık ve beş dakikada bir yenilenir.
remote-failed = kullanılabilir ağ adresi bulunamadı
remote-devices = Cihazlar
remote-devices-hint = Eşleşen telefonlar ve tarayıcılar. Kaldırdığın cihazın oturumu hemen kapanır.
remote-no-devices = henüz cihaz yok
remote-device = cihaz { $number }
remote-unknown-device = Tarayıcı
remote-revoke = Kaldır
remote-trust = Bağlantı şifrelenmez (HTTP). Bu ağdaki herkes trafiği görebilir. Sadece güvendiğin ağlarda kullan.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Telefon bağlanmazsa
remote-tip-network = Telefon ve bilgisayar aynı ağda olmalı. Mobil veri, misafir Wi-Fi ağı veya VPN kullanma.
remote-tip-firewall = Windows Güvenlik Duvarı, özellikle genel ağlarda, Impulse'u uyarı vermeden engelleyebilir. Ağ profilini Özel yap veya Windows Güvenliği → Güvenlik duvarı ve ağ koruması → Güvenlik duvarı üzerinden bir uygulamaya izin ver yolunu izleyip Impulse'a izin ver.
remote-tip-isolation = Bazı modem ve yönlendiriciler Wi-Fi cihazlarının birbirine bağlanmasını engeller. AP veya istemci izolasyonunu kapat ya da başka bir ağ dene.
remote-note-changed = Liste değişti. Tekrar dene.
remote-note-not-live = Önce oyunu başlat.
remote-note-busy = Başka bir oturum açık ya da trainer henüz hazır değil.
remote-note-nothing-on = Önce en az bir hile aç.
remote-note-name = Önce koleksiyona ad ver.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Kur
plugins-install-hint = manifest.json içeren bir klasör ya da .zip dosyası seç. Kurmadan önce erişim izinlerini onayla.
plugins-folder = Klasör
plugins-zip = ZIP
plugins-pick-folder = Eklentinin klasörünü seç
plugins-pick-zip = Eklentinin .zip dosyasını seç
plugins-none = kurulu eklenti yok
plugins-approve-title = { $name } { $version } kurulsun mu?
plugins-replaces = { $version } sürümünün yerini alır
plugins-hosts = Veri kaynakları
plugins-links = Açabildiği siteler
plugins-no-hosts = yok
plugins-new = Yeni
plugins-sandbox = Eklenti yalıtılmış bir ortamda çalışır ve yalnızca listedeki adreslere erişebilir. Sadece güvendiğin eklentileri kur.
plugins-approve = Onayla
plugins-cancel = İptal
plugins-version = sürüm { $version } · { $size }
plugins-remove = Kaldır
plugins-value = değer

## Resources

media-pictures = Görseller
media-pictures-hint = oyun görselleri ve harita işaretlerindeki resimler
media-tiles = Harita parçaları
media-tiles-hint = açtığın haritaların zemin görselleri
media-videos = Videolar
media-videos-hint = harita işaretlerindeki videolar
resources-reading = Boyut hesaplanıyor...
resources-in-use = Disk kullanımı
resources-in-use-hint = Impulse'un bu bilgisayarda sakladığı tüm veriler
resources-clear = Temizle
resources-on-restart = Sonraki açılışta
resources-clears-on-restart = Sonraki açılışta silinir
resources-clear-caches = Önbelleği temizle
resources-clear-caches-hint = aşağıda listelenen veriler silinmez
resources-clear-all = Hepsini temizle
resources-limit = Medya sınırı
resources-limit-hint = Sınır aşılırsa en uzun süredir kullanılmayan medya dosyaları silinir.
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-none = Yok
resources-kept = Saklanan
resources-progress = Harita ilerlemesi
resources-progress-hint = bulunan işaretler ve kendi işaretlerin
resources-hotkeys = Kısayollar
resources-hotkeys-hint = atadığın tuşlar
resources-logs = Loglar
resources-logs-hint = en fazla iki dosya, Log panelinde görüntülenir
resources-bytes = { $size } B
resources-kilobytes = { $size } KB
resources-megabytes = { $size } MB
resources-gigabytes = { $size } GB

## Log

log-title = Log
log-error = Hata
log-warn = Uyarı
log-info = Bilgi
log-debug = Debug
log-filter = logda ara
log-follow = Takip et
log-copy-all = Hepsini kopyala
log-copy = { $count } kaydı kopyala
log-copied = Kopyalandı
log-clear = Temizle
log-folder = Klasör
log-detail-empty = Kaydın tamamını görmek için bir satıra tıkla

## About

about-version = Sürüm { $version }
about-tagline = Ücretsiz ve açık kaynak
about-intro = Impulse'u tek kişi, boş zamanında geliştiriyor. Ücretsiz ve açık kaynak. Bir yıldız, bir hata bildirimi ya da bir kahve onu ayakta tutuyor.
about-github = GitHub
about-github-hint = kodu oku, sürümleri takip et ve başkaları da bulsun diye bir yıldız bırak.
about-star = Yıldız
about-discord = Discord
about-discord-hint = soru sor, bir oyun ya da özellik iste, diğer kullanıcılarla sohbet et.
about-join = Katıl
about-bug = Hata mı buldun?
about-bug-hint = ne olduğunu ve ne beklediğini yazan bir issue aç. Durum çubuğundaki Log işe yarar.
about-report = Bildir
about-support = Impulse'u destekle
about-support-hint = ücretsiz ve açık kaynak; bir kahve her güncellemeye giden zamanın karşılığı olur.
about-coffee = Kahve ısmarla
about-contact = İletişim
about-contact-hint = diğer her şey ya da özel bir konu için: { $address }
about-email = E-posta
alpha = Alpha
plugins-alpha-hint = Eklentiler deneysel. Biçim değişebilir ve bir eklenti güncellemeden sonra çalışmayabilir.
remote-copy = adresi kopyala

## Updates

update-title = Güncellemeler
update-state-idle = sürüm { $version }
update-state-current = en son sürümdesin, { $version }
update-state-skipped = { $version } sürümü atlandı: Şimdi denetle onu yeniden sunar
update-state-checking = güncellemeler aranıyor...
update-state-available = { $version } sürümü hazır
update-state-downloading = { $version } indiriliyor...
update-state-ready = { $version } hazır: kurmak için Impulse'u yeniden başlat
update-check-failed = sürüm listesine ulaşılamadı
update-install-failed = güncelleme kurulamadı
update-check = Şimdi denetle
update-changelog = Değişiklikler
update-channel = Güncelleme kanalı
update-channel-hint = ön sürümler daha erken gelir ve kararsız olabilir; kararlı kanala dönmek asla eski sürüme düşürmez
update-channel-stable = Kararlı
update-channel-pre = Ön sürüm
update-auto = Güncellemeleri denetle
update-auto-hint = açılışta ve birkaç saatte bir; yalnızca sürüm listesi istenir, hakkında hiçbir şey gönderilmez
update-title-available = Güncelleme var
update-title-new = { $version } sürümünde yeniler
update-from-to = { $current } sürümünden { $latest } sürümüne
update-later = Sonra
update-skip = Bu sürümü atla
update-restart = Şimdi yeniden başlat
update-close = Kapat
update-busy = bir trainer çalışıyor: güncelleme Impulse'tan çıkınca kurulur
update-no-notes = sürüm notu yok
update-chip-available = Güncelle { $version }
update-chip-downloading = İndiriliyor...
update-chip-ready = Güncellemek için yeniden başlat
update-changelog-hint = her sürümde neyin değiştiği
update-open = Aç

## Help

# help = Help
# help-filter = search help
# help-tour = Tour
# help-start = Start
# help-no-match = Nothing matches: ask on Discord
# tour-next = Next
# tour-done = Done
# tour-back = Back
# tour-skip = Skip step
# tour-exit = End tour
# tour-missing = It is not on screen: skip this step or end the tour.
# tour-onboarding-title = Getting started
# tour-onboarding-keywords = start first basics overview where tour welcome
# tour-onboarding-search = Find any game with a trainer here, or press Ctrl K anywhere.
# tour-onboarding-add = A game missing from the list? Add it here by its executable.
# tour-onboarding-log = Something went wrong? The log here shows why. Please attach it when you open an issue.
# tour-onboarding-hotkey = Prefer a different key? Click a mod's hotkey, then press the keys you want.
# tour-onboarding-hotkeys = Hotkeys work while a game runs. To change one, open a game and click a mod's hotkey.
# tour-onboarding-settings = Open Settings to set up the overlay, hotkeys, sounds, language and the look of Impulse.
# tour-onboarding-remote = Control your mods from your phone, or from the web browser in the Steam overlay.
# tour-onboarding-links = Join our Discord to keep up with the news, report bugs on GitHub, or support Impulse by becoming a sponsor.
# tour-onboarding-help = Stuck? Tours and answers are here, and F1 opens them too.
# answer-missing-game-title = My game is not in the list
# answer-missing-game-body = Impulse lists the games your launchers know. Search (Ctrl K) finds any game with a trainer; Add game takes one installed elsewhere by its executable.
# answer-missing-game-keywords = not found missing list add exe executable detect installed
# answer-hotkeys-title = Hotkeys do nothing
# answer-hotkeys-body = Hotkeys work while a trainer runs. In Settings, Hotkeys: check they are on; In game listens only while the game is in front.
# answer-hotkeys-keywords = hotkeys keys keyboard not working
# answer-overlay-title = The overlay does not show
# answer-overlay-body = In exclusive fullscreen the overlay may not show: switch the game to borderless windowed. The game's options (⋯) switch the overlay between in-game and over the game.
# answer-overlay-keywords = overlay hud not visible fullscreen exclusive borderless

## Wand

wand-store-maps = Haritalar
wand-store-maps-hint = işaretler, bölgeler ve simgeler
wand-store-catalog = Katalog
wand-store-catalog-hint = oyunlar ve hesap adın
wand-store-trainers = Trainerlar
wand-store-trainers-hint = hile listeleri
wand-store-trainer-files = Trainer dosyaları
wand-store-trainer-files-hint = CDN'den trainer DLL'leri
wand-store-browser = Tarayıcı
wand-store-browser-hint = WebView2 önbelleği
wand-folder = Wand klasörü
wand-folder-hint = Impulse trainer dosyalarını bu klasörden alır
wand-folder-empty = bu klasörde Wand trainer dosyası yok
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = Wand klasörü seçilmemiş
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Zorluk
wand-category-enemies = Düşmanlar
wand-category-game = Oyun
wand-category-inventory = Envanter
wand-category-physics = Fizik
wand-category-player = Oyuncu
wand-category-stats = Değerler
wand-category-teleport = Işınlanma
wand-category-vehicles = Araçlar
wand-category-weapons = Silahlar
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = Wand'da oturum açık değil. Wand'ı açıp giriş yap
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand bu bilgisayarda ayarlanmamış. Wand'ı yükleyip aç ve giriş yap
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = Wand bağlantı testi de başarısız oldu. Bağlantını ve VPN veya proxy ayarlarını kontrol et
wand-probe-ok = Wand bağlantı testi başarılı oldu, ancak API isteği bilinmeyen bir nedenle başarısız oldu
wand-proxy-missing = Wand klasöründe GameLauncher.exe yok, Wand'ı güncelle ya da geçerli klasörünü ayarla
wand-proxy-failed = oyun hile koruması olmadan başlayacak şekilde hazırlanamadı
wand-proxy-restart = oyunun hile koruması çalışıyor: oyunu kapat ve trainer ile başlat
wand-service-silent = Wand hizmeti yanıt vermedi, Wand'ı güncelle ya da geçerli klasörünü ayarla
wand-activate-unsupported = bu trainer Wand'ın kendi yükleme yöntemini gerektiriyor, bu henüz desteklenmiyor
wand-trainer-file-missing = trainer dosyası bulunamadı (404): oyunu yeniden aç ya da trainer'ı bir kez Wand'da çalıştır

## Panel

panel-brand = Impulse · Uzaktan kontrol
panel-no-game = Açık oyun yok
panel-dock-no-run = Oturum yok
panel-drawer-close = Kapat
panel-search-clear = Aramayı temizle
panel-link-open = Çevrimiçi
panel-link-connecting = Bağlanıyor
panel-link-lost = Çevrimdışı
panel-connection-title = Bağlantı
panel-connection-close = Bağlantı panelini kapat
panel-connection-pairing = Başka bir cihazı eşleştirmek için Impulse'un üst çubuğundaki telefon simgesine tıkla. QR kodunu eşleştireceğin cihazla tara.
panel-connection-follows = Panel, Impulse'taki dil ve vurgu rengini kullanır.
panel-placeholder-refused = Cihaz eşleştirilemedi
panel-placeholder-refused-body = Kod kullanılmış, süresi dolmuş ya da çok fazla denenmiş. Impulse'taki QR kodunu yeniden tara.
panel-placeholder-outdated = Sayfayı yenile
panel-placeholder-outdated-body = Impulse güncellendi. Devam etmek için bu sayfayı yenile.
panel-placeholder-reload = Yenile
panel-placeholder-offline = Bağlantı yok
panel-placeholder-offline-body = Bilgisayarında Impulse'u aç ve üst çubuktaki telefon simgesine tıkla. Telefon erişimini açıp QR kodunu tara. Bu cihaz bilgisayarla aynı ağda olmalı.
panel-placeholder-connecting = Impulse'a bağlanıyor
panel-placeholder-pick = Bir oyun seç
panel-placeholder-pick-body = Açık oyun yok. Kütüphaneyi açıp birini seç.
panel-placeholder-browse = Kütüphaneyi aç
panel-library-title = Kütüphane
panel-library-close = Kütüphaneyi kapat
panel-library-count = { $count ->
    [one] { $count } oyun
   *[other] { $count } oyun
}
panel-library-search = Oyun ara
panel-library-playing = Aktif oyun
panel-library-favorites = Favoriler
panel-library-all = Tüm oyunlar
panel-library-open = Açık
panel-library-no-match = “{ $query }” ile eşleşen oyun yok
panel-library-empty = Kütüphane boş.
panel-game-start = Oyunu ve trainerı başlat
panel-game-stop = Trainerı durdur
panel-game-favorite = Favorilere ekle
panel-game-unfavorite = Favorilerden kaldır
panel-run-idle = Trainer kapalı
panel-run-starting = Başlatılıyor
panel-run-live = Trainer açık
panel-run-stopping = Trainer kapanıyor
panel-run-failed = Başlatılamadı
panel-sheet-none = Henüz trainer yok
panel-sheet-none-body = Bu oyun için henüz trainer yok. Çıktığında kütüphanende görürsün.
panel-sheet-pending = Hile listesi yükleniyor
panel-sheet-failed = Hile listesi indirilemedi
panel-sheet-search = Hile ara
panel-sheet-start-first = Hileleri kullanmak için oyunu başlat.
panel-sheet-no-match = “{ $query }” ile eşleşen hile yok
panel-sheet-matches = { $count ->
    [one] { $count } sonuç
   *[other] { $count } sonuç
}
panel-sheet-end = Son · { $count ->
    [one] { $count } hile
   *[other] { $count } hile
}
panel-section-mods = { $count ->
    [one] { $count } hile
   *[other] { $count } hile
}
panel-section-mods-on = { $count ->
    [one] { $count } hile
   *[other] { $count } hile
} · { $on }/{ $toggles } açık
panel-cheat-pin = Sabitle: { $name }
panel-cheat-unpin = Sabitlemeyi kaldır: { $name }
panel-actions-reset = Sıfırla
panel-actions-collect = Koleksiyon
panel-actions-forget = { $name } koleksiyonunu sil
panel-collect-title = Yeni koleksiyon
panel-collect-tip = Açık hileleri koleksiyon olarak kaydet.
panel-collect-name = Ad
panel-collect-cancel = İptal
panel-collect-save = Kaydet
panel-collect-close = Kapat
panel-control-press = Uygula
panel-control-apply = Uygula
panel-control-value = { $name }: değer
panel-control-decrease = { $name } değerini azalt
panel-control-increase = { $name } değerini artır
panel-control-no-options = Seçenek yok
