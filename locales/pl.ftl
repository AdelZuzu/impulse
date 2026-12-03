## Shared

off = Wył.
on = Wł.
# decrease = Decrease
# increase = Increase
# reveal = Show password
# close = Close
# A number's marks: between thousands, before decimals.
number-group = { " " }
number-decimal = ,

## Tray: Windows menu words

tray-open = Otwórz Impulse
tray-stop = Zatrzymaj trainer
tray-overlay = Nakładka
tray-quit = Zakończ

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = brak połączenia
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = wylogowano
failure-not-found = nie znaleziono
failure-unsupported = na razie brak obsługi
failure-setup-needed = wymagana konfiguracja (Ustawienia → Ogólne)
failure-game-not-found = nie znaleziono gry
failure-launch-failed = launcher nie mógł uruchomić gry: szczegóły w logu
failure-not-started = gra nie uruchomiła się na czas: sprawdź jej launcher i spróbuj ponownie
failure-not-running = gra nie została uruchomiona na czas: uruchom ją i spróbuj ponownie
failure-external-launch = ten trainer działa tylko z grą uruchomioną przez ciebie: uruchom ją, potem naciśnij Gra + trainer
failure-game-exited = gra została zamknięta, zanim trainer się do niej dostał
failure-refused = odrzucono
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = zabezpieczenia gry blokują trainery
failure-needs-64 = trainer wymaga 64-bitowej wersji gry: uruchom ją
failure-needs-32 = trainer wymaga 32-bitowej wersji gry: uruchom ją
failure-load-failed = nie udało się załadować trainera do gry: szczegóły w logu
failure-trainer-failed = trainer nie uruchomił się w grze: szczegóły w logu
failure-restart = gra jest już uruchomiona: zamknij ją, a potem uruchom stąd
failure-internal = coś poszło nie tak: szczegóły w logu
failure-place = { $why } (Ustawienia → Ogólne)

## Page

catalog-failed-tag = [ Brak katalogu ]
catalog-failed = Katalog gier niedostępny
catalog-failed-body = Nie udało się pobrać katalogu: { $why }. Impulse spróbuje ponownie przy następnym uruchomieniu.
library-filter = filtruj gry
picker-filter = nazwa gry
# Optional selector: $count
page-search = { $count ->
    [one] szukaj · { $trainers } trainer
    [few] szukaj · { $trainers } trainery
    [many] szukaj · { $trainers } trainerów
   *[other] szukaj · { $trainers } trainera
}
page-search-none = szukaj trainerów
page-search-key = Ctrl K
page-add-game = Dodaj grę
page-get-on = Zdobądź na { $store }
page-add-manually = Dodaj grę ręcznie...
page-signed-out = Wylogowano
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Nakładka
page-star = Ulubione
page-folder = Otwórz folder gry
page-launcher = Otwórz w { $launcher }
page-source = Opcje gry
page-overlay-default = Nakładka: jak w ustawieniach
page-overlay-in-game = Nakładka: w grze
page-overlay-over = Nakładka: na wierzchu
# page-overlay-off = Overlay: off
page-custom = .exe
page-live = W grze
page-active = { $active }/{ $total } wł.
page-idle = Wył.
page-log = Log
page-binding = Naciśnij klawisze · Esc anuluj · Bksp przywróć
page-binding-unbind = Naciśnij klawisze · Esc anuluj · Bksp przywróć · Del usuń
page-hotkeys-on = Skróty wł.
page-hotkeys-off = Skróty wył.
disclaimer-title = Zanim zaczniesz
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
disclaimer-accept = Zgadzam się
disclaimer-exit = Wyjdź
signed-out-title = Błąd logowania
signed-out-body = Nie udało się zalogować do { $sources }. Przed ponowną próbą sprawdź połączenie z internetem i upewnij się, że aplikacja jest zainstalowana na tym komputerze i ma aktywną sesję. Bez logowania Impulse nie może wczytać trainerów.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Ponów próbę
signed-out-why = Powód: { $why }
signed-out-trying = Logowanie…
signed-out-close = Zamknij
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

library-favorites = Ulubione
library-games = Gry
library-no-match = Brak wyników
library-add = + Dodaj
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = W grze
library-scanning-tag = [ Szukanie ]
library-scanning = Szukanie zainstalowanych gier
library-scanning-body = Impulse sprawdza katalog gier i zainstalowane launchery.
library-empty-tag = [ Brak gier ]
library-empty = Nie znaleziono zainstalowanych gier
library-empty-body = Impulse szuka w Steam, Epic, GOG, Ubisoft, Xbox, Rockstar i EA gier, do których ma trainery.
library-source-exe = EXE  { $file }
library-source-add = + Dodaj .exe
library-source-change = Zmień .exe
library-source-remove = Usuń .exe
library-source-trainer = Zmień trainer...
library-source-own-trainer = Własny trainer
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Dodaj grę
picker-owned = Pasuje kilka gier: która to?
picker-unowned = Nie rozpoznano gry. Szukaj w katalogu po nazwie.
picker-in-library = { $store }  W bibliotece
picker-prompt = Wybierz plik .exe gry
picker-trainer-title = Wybierz trainer
picker-trainer = Najpierw inne sklepy, potem wg nazwy: trainer do innej wersji może nie pasować
picker-in-use = W użyciu
picker-find-title = Znajdź grę
picker-find = Każdy trainer wg nazwy · ↑ ↓ aby wybrać, Enter aby otworzyć

## Cheats

cheats-failed-tag = [ Brak danych ]
cheats-failed = Nie pobrano listy modów
cheats-failed-body = Nie udało się pobrać listy modów: { $why }. Impulse spróbuje ponownie przy kolejnym otwarciu gry.
cheats-filter = filtruj mody
cheats-pinned = Przypięte
cheats-kept = Pobrana lista modów zostaje na dysku.
cheats-notes = Przeczytaj przed grą
cheats-no-trainer-tag = [ Brak trainera ]
cheats-no-trainer = Brak trainera: { $game }
cheats-no-trainer-body = Do tej gry nie ma jeszcze trainera. Gdy się pojawi, Impulse oznaczy grę w bibliotece.
cheats-other-store = Dla tego sklepu jeszcze go nie ma, ale wersja z { $store } ma trainer. Wersje mogą się różnić między sklepami, więc może nie pasować do twojej.
cheats-use-trainer = Użyj trainera z { $store }
cheats-other-trainer = Inny trainer...
cheats-not-installed = Niezainstalowana · dodaj grę, aby używać jej modów
cheats-loading-tag = [ Ładowanie ]
cheats-loading = Ładowanie listy modów
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } mod
    [few] { $shown } mody
    [many] { $shown } modów
   *[other] { $shown } moda
}
cheats-no-match = Brak wyników
cheats-updated = Nowa wersja gry
cheats-updated-body = Trainer nie obsługuje jeszcze tej wersji gry. Do czasu aktualizacji trainera mody mogą nie działać.
cheats-set = Ustaw
cheats-set-done = OK
cheats-execute = Wykonaj
cheats-execute-done = OK
cheats-save = Zapisz
# Optional selector: $count
cheats-saved = Zapisano { $saved }
cheats-save-tip = Mody aktywne pod koniec sesji włączą się ponownie na początku następnej.
cheats-reset = Reset
cheats-no-collections = Brak kolekcji
cheats-collect-tip = Do kolekcji trafią tylko włączone mody.
cheats-edit = Edytuj
cheats-delete = Usuń
cheats-name-field = nazwa
cheats-cancel = Anuluj
cheats-name = Nazwa
cheats-icon = Ikona
# Optional selector: $count
cheats-collection-mods = { $count ->
    [one] { $mods } mod
    [few] { $mods } mody
    [many] { $mods } modów
   *[other] { $mods } moda
}
cheats-edit-collection = Edytuj kolekcję
cheats-new-collection = Nowa kolekcja
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Ustaw skrót
hotkeys-off = Wył.
hotkeys-in-game = W grze
hotkeys-global = Wszędzie
hotkeys-enabled = Skróty
hotkeys-enabled-hint = skróty klawiszowe trainera w trakcie sesji
hotkeys-works-in = Gdzie działają
hotkeys-works-in-hint = „W grze” oznacza, że skróty działają tylko w aktywnym oknie gry
hotkeys-bind-hint = Esc anuluj · Bksp przywróć · Del usuń
hotkeys-clash = { $keys } jest już przypisany do: { $name }
hotkeys-clash-overlay = { $keys } jest zarezerwowany dla nakładki
hotkeys-keep = Zostaw oba
hotkeys-rebind = Przypisz ponownie
hotkeys-shared-tip = inny mod ma ten sam skrót: zadziałają oba

## Trainer

trainer-none = Brak trainera
trainer-mods = { $count ->
    [one] { $count } mod
    [few] { $count } mody
    [many] { $count } modów
   *[other] { $count } moda
}
trainer-from = Trainer { $store }
trainer-version = v{ $version }
trainer-version-unknown = Nieznana wersja
trainer-not-installed = Niezainstalowana
trainer-update-pending = Do aktualizacji
trainer-sessions = { $count ->
    [one] { $count } sesja
    [few] { $count } sesje
    [many] { $count } sesji
   *[other] { $count } sesji
}
trainer-played-min = { $count } min gry
# Optional selector: $count
trainer-played-hours = { $hours } h gry

## Run

run-no-cheats = nie wczytano listy modów
run-preparing = Przygotowanie trainera
run-launching = Uruchamianie gry
run-waiting = Czekanie na grę
run-attaching = Ładowanie trainera
run-stopping = Zatrzymywanie trainera
run-stop = Stop
run-launch = Gra + trainer
run-enter = Enter
run-session = Sesja
run-last-session = Ostatnia sesja
run-active = Aktywne
run-hotkeys = Skróty
run-idle = Trainer wył. · mody dostępne po starcie
run-unconfirmed-title = Nowa wersja gry
run-unconfirmed-body = Trainer nie obsługuje jeszcze tej wersji gry. Do czasu aktualizacji trainera mody mogą nie działać. Uruchomić mimo to?
run-unconfirmed-skip = Zawsze uruchamiaj
run-ask-cancel = Anuluj
run-unconfirmed-play = Uruchom mimo to
run-unconfirmed-ask = Pytaj po aktualizacji gry
run-unconfirmed-ask-hint = pytaj przed uruchomieniem, gdy wersja gry jest nowsza niż obsługiwana przez trainer
run-outside-title = Uruchom grę sam
run-outside-body = Ten trainer łączy się tylko z grą uruchomioną poza Impulse, a gra nie jest uruchomiona. Uruchom ją, poczekaj, aż się wczyta, potem naciśnij Gra + trainer.
run-outside-start = Uruchom grę
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Błąd teleportu: { $why }
map-failed-tag = [ Brak mapy ]
map-failed = Mapa niedostępna
map-failed-body = Nie udało się jej wczytać: { $why }.
map-title = Mapa
map-none = Brak interaktywnej mapy tej gry
map-link = Powiąż mapę
map-unlink = Odłącz mapę
map-link-title = Powiąż mapę
map-link-caption = Który tytuł pasuje do tej gry?
map-link-empty = Nie znaleziono gry o tej nazwie w katalogach map.
map-refresh = Odśwież
map-loading-tag = [ Ładowanie ]
map-loading = Ładowanie mapy
map-loading-body = Po pierwszym wczytaniu pinezki i kafelki mapy zostają na dysku.
map-search = szukaj miejsca, grupy lub słowa
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = Mapa wciąż powstaje. Niektórych pinezek może brakować, a ich położenie może się zmienić.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Znaleziona
map-found-count = Znalezione
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = Odhacz
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = Nieznalezione
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Teleportuj
# map-teleportable-only = Teleportable only
map-teleport-here = Teleportuj tutaj
map-teleport-height = Wysokość teleportu
map-teleport-height-hint = Dodawana do wysokości teleportu do pinezek i punktów mapy, w jednostkach gry
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Potwierdź
map-delete = Usuń
# outdated, English now: Add my pin here
map-add-pin = Dodaj pinezkę
map-my-pin = Moja pinezka
map-my-pins = Moje pinezki
# Optional selector: $count
map-pin-name = Moja pinezka { $number }
map-name-field = nazwij pinezkę
map-note-field = notatka
map-no-pins = Aby dodać pinezkę, kliknij mapę prawym przyciskiem myszy.
map-regions = Regiony
map-layer-regions = Regiony
# Optional selector: $count
map-places = { $count ->
    [one] { $places } miejsce
    [few] { $places } miejsca
    [many] { $places } miejsc
   *[other] { $places } miejsca
}
map-no-matches = Brak wyników. Spróbuj wpisać nazwę grupy lub krótsze słowo.
# map-show-more = Show { $count } more
map-nearby = W pobliżu
map-copy = Kopiuj
map-copied = Skopiowano
map-hide-group = Ukryj { $group } na mapie
map-pin-hide = Ukryj tę pinezkę
map-pin-unhide = Pokaż tę pinezkę
map-pin-move = Przenieś
map-add-media = Dodaj media
map-hidden-pins = Ukryte pinezki
map-pin-drag = Alt + przeciągnij, by przenieść
map-video = Wideo
map-photo = Zdjęcie
map-layer-labels = Nazwy miejsc
map-layer-clusters = Łącz sąsiednie pinezki
map-layer-mini-clusters = Także na minimapie
map-layer-rises = Wysokości w pobliżu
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

overlay-dock-mods = Mody
overlay-dock-map = Mapa
overlay-dock-session = Sesja
overlay-dock-minimap = Minimapa
overlay-minimap-tag = [ Minimapa ]
overlay-no-live-map = Brak pozycji
overlay-no-live-map-hint = Minimapa śledzi pozycję gracza w grach z mapą, jeśli uruchomiony trainer potrafi odczytać tę pozycję.
overlay-mode = Tryb
overlay-mode-hint = w grze nakładka jest rysowana w obrazie gry, jeśli gra na to pozwala, a gra zachowuje fokus
overlay-mode-over = Na wierzchu
overlay-mode-in-game = W grze
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = Skrót
overlay-hotkey-hint = połączenie klawiszy takich jak Ctrl, Shift lub Alt z jednym innym klawiszem, nieużywane przez inne aplikacje ani mody; skrót jest zajęty tylko w aktywnym oknie gry
overlay-minimap-hotkey = Skrót minimapy
overlay-minimap-hotkey-hint = pokazuje lub ukrywa minimapę; skrót jest zajęty tylko w aktywnym oknie gry
overlay-zoom-in-hotkey = Przybliż minimapę
overlay-zoom-in-hotkey-hint = przybliża minimapę; skrót jest zajęty tylko w aktywnym oknie gry
overlay-zoom-out-hotkey = Oddal minimapę
overlay-zoom-out-hotkey-hint = oddala minimapę; skrót jest zajęty tylko w aktywnym oknie gry
overlay-exclusive-title = Wyłączny pełny ekran
overlay-exclusive-body = W trybie wyłącznego pełnego ekranu nakładka może się nie pojawić, a gra może się zminimalizować. Nakładka działa najlepiej w trybie okna bez ramek. Można go włączyć w ustawieniach obrazu w grze.
overlay-exclusive-chip = Wyłączny pełny ekran: wybierz okno bez ramek
overlay-exclusive-skip = Nie pokazuj więcej
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = pytaj, gdy nakładka otwiera się nad grą w trybie wyłącznego pełnego ekranu

## Settings

settings = Ustawienia
settings-appearance = Wygląd
settings-overlay = Nakładka
settings-hotkeys = Skróty
settings-app = Ogólne
settings-resources = Zasoby
settings-plugins = Wtyczki
settings-about = Info
accent = Akcent
accent-hint = kolor oznaczeń aktywnej sesji
sidebar = Pasek boczny
sidebar-hint = co wyświetlać obok nazwy gry
sidebar-number = Numer
sidebar-thumbnail = Miniatura
panels = Panele
panels-hint = mapa i sesja nad modami lub obok nich
panels-top = Góra
panels-side = Bok
# banner = Game banner
# banner-hint = The game's art behind its title
language = Język
language-hint = język interfejsu Impulse
language-system = Systemowy
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = Do zasobnika
close-to-tray-hint = zamknięcie okna nie wyłącza Impulse; opcja „Zakończ” jest w menu ikony obok zegara
hide-from-capture = Ukryj w nagraniach
hide-from-capture-hint = okna Impulse nie widać na zrzutach ekranu, nagraniach ani streamach
hide-from-capture-inside = nakładka w grze jest częścią obrazu gry: ukryte jest tylko okno Impulse, a nie to, co rysuje w grze
folder-path = ścieżka folderu
folder-select = Wybierz folder
# folder-choices = Found folders
settings-sounds = Dźwięki
sounds-toggle-on = Włączenie
sounds-toggle-on-hint = dźwięk o rosnącej wysokości po włączeniu moda
sounds-toggle-off = Wyłączenie
sounds-toggle-off-hint = dźwięk o opadającej wysokości po wyłączeniu moda
sounds-slider = Suwaki
sounds-slider-hint = krótki klik przy każdym kroku suwaka, także podczas przeciągania
sounds-number = Liczby
sounds-number-hint = krótki klik przy zmianie wartości
sounds-button = Przyciski
sounds-button-hint = klik po użyciu moda uruchamianego przyciskiem
sounds-selection = Wybór
sounds-selection-hint = dźwięk po wybraniu innej opcji
sounds-listen = Odsłuchaj
sounds-choose = Ustaw własny dźwięk z pliku WAV
sounds-reset = Przywróć domyślny dźwięk
sounds-refused = to nie jest plik WAV albo jest większy niż 1 MB
sounds-prompt = Wybierz plik WAV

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

remote = Panel zdalny
remote-open = Panel zdalny: sterowanie Impulse z telefonu
remote-switch = Dostęp z telefonu
remote-hint = sterowanie Impulse z telefonu w tej samej sieci
remote-address = Adres
remote-address-hint = wystarczy zeskanować kod aparatem telefonu; kod jest jednorazowy i zmienia się co pięć minut
remote-failed = brak adresu sieciowego dla panelu
remote-devices = Urządzenia
remote-devices-hint = sparowane telefony i przeglądarki; po cofnięciu dostępu urządzenie od razu się rozłącza
remote-no-devices = brak sparowanych urządzeń
remote-device = urządzenie { $number }
remote-unknown-device = Przeglądarka
remote-revoke = Cofnij
remote-trust = Panel działa przez nieszyfrowane HTTP. Każdy w tej sieci może podejrzeć przesyłane dane, dlatego z panelu należy korzystać tylko w zaufanej sieci.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Gdy telefon się nie łączy
remote-tip-network = Telefon i komputer muszą być w tej samej sieci. Połączenie nie zadziała przez dane komórkowe, sieć Wi-Fi dla gości ani VPN.
remote-tip-firewall = Zapora Windows może zablokować Impulse bez ostrzeżenia, zwłaszcza w sieci publicznej. Zmień profil sieci na prywatny albo dodaj Impulse do wyjątków: Zabezpieczenia Windows → Zapora i ochrona sieci → Zezwalaj aplikacji na dostęp przez zaporę.
remote-tip-isolation = Niektóre routery blokują połączenia między urządzeniami Wi-Fi (izolacja AP lub klientów). Wyłącz tę opcję albo użyj innej sieci.
remote-note-changed = Lista się zmieniła. Spróbuj ponownie.
remote-note-not-live = Najpierw uruchom grę.
remote-note-busy = Trwa inna sesja albo trainer jeszcze nie działa.
remote-note-nothing-on = Najpierw włącz co najmniej jeden mod.
remote-note-name = Najpierw nazwij kolekcję.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Instaluj
plugins-install-hint = folder lub archiwum .zip z plikiem manifest.json; przed instalacją trzeba zatwierdzić listę dozwolonych adresów
plugins-folder = Folder
plugins-zip = ZIP
plugins-pick-folder = Wybierz folder wtyczki
plugins-pick-zip = Wybierz .zip wtyczki
plugins-none = brak zainstalowanych wtyczek
plugins-approve-title = Zainstalować { $name } { $version }?
plugins-replaces = zastępuje wersję { $version }
plugins-hosts = Pobiera z
plugins-links = Otwiera linki do
plugins-no-hosts = brak
plugins-new = Nowy
plugins-sandbox = Wtyczka działa w izolacji i ma dostęp tylko do wymienionych adresów. Warto instalować wyłącznie zaufane wtyczki.
plugins-approve = Zatwierdź
plugins-cancel = Anuluj
plugins-version = wersja { $version }, zajmuje { $size }
plugins-remove = Usuń
plugins-value = wartość

## Resources

media-pictures = Obrazy
media-pictures-hint = grafiki gier i zdjęcia przypisane do pinezek
media-tiles = Kafelki map
media-tiles-hint = podkłady wczytanych map
media-videos = Wideo
media-videos-hint = nagrania przypisane do pinezek
resources-reading = Sprawdzanie rozmiaru…
resources-in-use = Zajęte miejsce
resources-in-use-hint = wszystkie dane zapisane przez Impulse na tym komputerze
resources-clear = Wyczyść
resources-on-restart = Po restarcie
resources-clears-on-restart = Do usunięcia po restarcie
resources-clear-caches = Wyczyść cache
resources-clear-caches-hint = dane z sekcji poniżej nie zostaną usunięte
resources-clear-all = Wyczyść wszystko
resources-limit = Limit mediów
resources-limit-hint = po przekroczeniu limitu najpierw znikają pliki, których najdłużej nie używano
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-none = Brak
resources-kept = Bez zmian
resources-progress = Postęp na mapach
resources-progress-hint = znalezione i własne pinezki
resources-hotkeys = Skróty
resources-hotkeys-hint = przypisane skróty klawiszowe
resources-logs = Logi
resources-logs-hint = do dwóch plików; ich zawartość widać w panelu „Log”
resources-bytes = { $size } B
resources-kilobytes = { $size } KB
resources-megabytes = { $size } MB
resources-gigabytes = { $size } GB

## Log

log-title = Log
log-error = Błąd
log-warn = Uwaga
log-info = Info
log-debug = Debug
log-filter = filtruj log
log-follow = Śledź
log-copy-all = Kopiuj wszystko
log-copy = Kopiuj { $count }
log-copied = Skopiowano
log-clear = Wyczyść
log-folder = Folder
log-detail-empty = Kliknij wpis, aby zobaczyć i zaznaczyć całą treść

## About

about-version = Wersja { $version }
about-tagline = Darmowy i open source
about-intro = Impulse tworzy jedna osoba w wolnym czasie. Jest darmowy i ma otwarty kod. Gwiazdka, zgłoszenie błędu albo kawa pomagają go rozwijać.
about-github = GitHub
about-github-hint = czytaj kod, śledź wydania i zostaw gwiazdkę, żeby inni łatwiej go znaleźli
about-star = Gwiazdka
about-discord = Discord
about-discord-hint = zadaj pytanie, poproś o grę lub funkcję, porozmawiaj z innymi użytkownikami
about-join = Dołącz
about-bug = Znaleziono błąd?
about-bug-hint = otwórz zgłoszenie i opisz, co się stało i co miało się stać; pomaga Log z paska stanu
about-report = Zgłoś
about-support = Wesprzyj Impulse
about-support-hint = darmowy i z otwartym kodem; kawa płaci za czas poświęcony każdej aktualizacji
about-coffee = Postaw kawę
about-contact = Kontakt
about-contact-hint = w każdej innej sprawie lub w prywatnej: { $address }
about-email = E-mail
alpha = Alpha
plugins-alpha-hint = wtyczki są eksperymentalne; format może się zmienić, a wtyczka może przestać działać po aktualizacji
remote-copy = kopiuj adres

## Updates

update-title = Aktualizacje
update-state-idle = wersja { $version }
update-state-current = masz najnowszą wersję, { $version }
update-state-skipped = wersja { $version } jest pominięta: Sprawdź pokaże ją ponownie
update-state-checking = sprawdzanie aktualizacji...
update-state-available = dostępna jest wersja { $version }
update-state-downloading = pobieranie wersji { $version }...
update-state-ready = wersja { $version } jest gotowa: uruchom Impulse ponownie, aby ją zainstalować
update-check-failed = nie udało się połączyć z listą wydań
update-install-failed = nie udało się zainstalować aktualizacji
update-check = Sprawdź
update-changelog = Zmiany
update-channel = Kanał aktualizacji
update-channel-hint = wersje wstępne pojawiają się wcześniej i bywają niestabilne; powrót do stabilnych nigdy nie cofa wersji
update-channel-stable = Stabilny
update-channel-pre = Wstępny
update-auto = Sprawdzaj aktualizacje
update-auto-hint = przy starcie i co kilka godzin; pobierana jest tylko lista wydań, nic o tobie nie jest wysyłane
update-title-available = Dostępna aktualizacja
update-title-new = Co nowego w { $version }
update-from-to = z { $current } na { $latest }
update-later = Później
update-skip = Pomiń tę wersję
update-restart = Uruchom ponownie
update-close = Zamknij
update-busy = trainer jest uruchomiony: aktualizacja zainstaluje się po zamknięciu Impulse
update-no-notes = brak opisu wydania
update-chip-available = Aktualizacja { $version }
update-chip-downloading = Pobieranie...
update-chip-ready = Uruchom ponownie
update-changelog-hint = co zmieniło się w każdej wersji
update-open = Otwórz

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

wand-store-maps = Mapy
wand-store-maps-hint = pinezki, regiony i ikony
wand-store-catalog = Katalog
wand-store-catalog-hint = lista gier i nazwa konta
wand-store-trainers = Trainery
wand-store-trainers-hint = listy modów
wand-store-trainer-files = Pliki trainerów
wand-store-trainer-files-hint = pliki DLL trainerów z CDN
wand-store-browser = Przeglądarka
wand-store-browser-hint = cache WebView2
wand-folder = Folder Wand
wand-folder-hint = stąd Impulse wczytuje pliki trainerów
wand-folder-empty = w tym folderze nie ma plików trainerów Wand
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = Nie wybrano folderu Wand
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Wyzwania
wand-category-enemies = Wrogowie
wand-category-game = Gra
wand-category-inventory = Ekwipunek
wand-category-physics = Fizyka
wand-category-player = Gracz
wand-category-stats = Statystyki
wand-category-teleport = Teleport
wand-category-vehicles = Pojazdy
wand-category-weapons = Broń
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = brak aktywnej sesji w Wand — otwórz aplikację i zaloguj się
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand nie jest skonfigurowany na tym komputerze: zainstaluj aplikację, otwórz ją i zaloguj się
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = test połączenia z Wand też się nie powiódł. Sprawdź połączenie i ustawienia VPN lub proxy
wand-probe-ok = test połączenia z Wand się powiódł, ale żądanie do API nie powiodło się z nieznanej przyczyny
wand-proxy-missing = w folderze Wand nie ma pliku GameLauncher.exe, zaktualizuj Wand lub ustaw jego bieżący folder
wand-proxy-failed = nie udało się przygotować gry do uruchomienia bez jej systemu anti-cheat
wand-proxy-restart = system anti-cheat gry jest uruchomiony: zamknij grę i uruchom ją z trainerem
wand-service-silent = usługa Wand nie odpowiedziała, zaktualizuj Wand lub ustaw jego bieżący folder
wand-activate-unsupported = ten trainer wymaga własnego sposobu ładowania Wand, który nie jest jeszcze obsługiwany
wand-trainer-file-missing = nie znaleziono pliku trainera (404): otwórz grę ponownie lub uruchom trainer raz w Wand

## Panel

panel-brand = Impulse · Panel
panel-no-game = Brak otwartej gry
panel-dock-no-run = Brak sesji
panel-drawer-close = Zamknij
panel-search-clear = Wyczyść wyszukiwanie
panel-link-open = Online
panel-link-connecting = Łączenie
panel-link-lost = Offline
panel-connection-title = Połączenie
panel-connection-close = Zamknij panel połączenia
panel-connection-pairing = Aby sparować kolejne urządzenie, kliknij ikonę telefonu na pasku tytułu Impulse i zeskanuj kod QR tym urządzeniem.
panel-connection-follows = Panel używa tego samego języka i koloru akcentu co Impulse.
panel-placeholder-refused = Nie udało się sparować urządzenia
panel-placeholder-refused-body = Kod został już użyty, stracił ważność albo przekroczono limit prób. Zeskanuj ponownie kod QR z Impulse.
panel-placeholder-outdated = Odśwież stronę
panel-placeholder-outdated-body = Impulse jest już w nowszej wersji. Odśwież stronę, by wczytać aktualny panel.
panel-placeholder-reload = Odśwież
panel-placeholder-offline = Brak połączenia
panel-placeholder-offline-body = Otwórz Impulse na komputerze, kliknij ikonę telefonu na pasku tytułu, włącz dostęp z telefonu i zeskanuj kod QR. Oba urządzenia muszą być w tej samej sieci.
panel-placeholder-connecting = Łączenie z Impulse
panel-placeholder-pick = Wybierz grę
panel-placeholder-pick-body = Nie otwarto żadnej gry. Grę można wybrać z biblioteki.
panel-placeholder-browse = Otwórz bibliotekę
panel-library-title = Biblioteka
panel-library-close = Zamknij bibliotekę
panel-library-count = { $count ->
    [one] { $count } gra
    [few] { $count } gry
    [many] { $count } gier
   *[other] { $count } gry
}
panel-library-search = Szukaj gier
panel-library-playing = W grze
panel-library-favorites = Ulubione
panel-library-all = Wszystkie gry
panel-library-open = Otwarta
panel-library-no-match = Brak gier dla „{ $query }”
panel-library-empty = Biblioteka jest pusta.
panel-game-start = Uruchom grę i trainer
panel-game-stop = Zatrzymaj trainer
panel-game-favorite = Dodaj do ulubionych
panel-game-unfavorite = Usuń z ulubionych
panel-run-idle = Trainer wył.
panel-run-starting = Uruchamianie
panel-run-live = Trainer wł.
panel-run-stopping = Zatrzymywanie
panel-run-failed = Błąd startu
panel-sheet-none = Brak trainera
panel-sheet-none-body = Do tej gry nie ma jeszcze trainera. Gdy się pojawi, Impulse oznaczy grę w bibliotece.
panel-sheet-pending = Ładowanie listy modów
panel-sheet-failed = Nie pobrano listy modów
panel-sheet-search = Szukaj modów
panel-sheet-start-first = Mody będą dostępne po uruchomieniu gry.
panel-sheet-no-match = Brak modów dla „{ $query }”
panel-sheet-matches = { $count ->
    [one] { $count } wynik
    [few] { $count } wyniki
    [many] { $count } wyników
   *[other] { $count } wyniku
}
panel-sheet-end = Koniec · { $count ->
    [one] { $count } mod
    [few] { $count } mody
    [many] { $count } modów
   *[other] { $count } moda
}
panel-section-mods = { $count ->
    [one] { $count } mod
    [few] { $count } mody
    [many] { $count } modów
   *[other] { $count } moda
}
panel-section-mods-on = { $count ->
    [one] { $count } mod
    [few] { $count } mody
    [many] { $count } modów
   *[other] { $count } moda
} · { $on }/{ $toggles } wł.
panel-cheat-pin = Przypnij { $name }
panel-cheat-unpin = Odepnij { $name }
panel-actions-reset = Reset
panel-actions-collect = Kolekcja
panel-actions-forget = Usuń kolekcję { $name }
panel-collect-title = Nowa kolekcja
panel-collect-tip = Do kolekcji trafią tylko włączone mody.
panel-collect-name = Nazwa
panel-collect-cancel = Anuluj
panel-collect-save = Zapisz
panel-collect-close = Zamknij
panel-control-press = Wykonaj
panel-control-apply = Ustaw
panel-control-value = { $name }: wartość
panel-control-decrease = Zmniejsz { $name }
panel-control-increase = Zwiększ { $name }
panel-control-no-options = Brak opcji
