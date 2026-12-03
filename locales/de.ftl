## Shared

off = Aus
on = An
# decrease = Decrease
# increase = Increase
# reveal = Show password
# close = Close
# A number's marks: between thousands, before decimals.
number-group = .
number-decimal = ,

## Tray: Windows menu words

tray-open = Impulse öffnen
tray-stop = Trainer stoppen
tray-overlay = Overlay
tray-quit = Beenden

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = keine Verbindung
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = nicht angemeldet
failure-not-found = nicht gefunden
failure-unsupported = noch nicht unterstützt
failure-setup-needed = eine Einstellung fehlt (Einstellungen > App)
failure-game-not-found = Spiel nicht gefunden
failure-launch-failed = der Launcher konnte das Spiel nicht starten (Details im Log)
failure-not-started = das Spiel ist nicht rechtzeitig gestartet: prüfe seinen Launcher und versuche es erneut
failure-not-running = das Spiel wurde nicht rechtzeitig gestartet: starte es selbst und versuche es erneut
failure-external-launch = dieser Trainer funktioniert nur mit einem Spiel, das du selbst startest: starte es und drücke dann Start mit Trainer
failure-game-exited = das Spiel wurde geschlossen, bevor der Trainer hineinkam
failure-refused = abgelehnt
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = der Schutz des Spiels lässt keine Trainer zu
failure-needs-64 = der Trainer braucht die 64-Bit-Version des Spiels: starte diese
failure-needs-32 = der Trainer braucht die 32-Bit-Version des Spiels: starte diese
failure-load-failed = der Trainer konnte nicht ins Spiel geladen werden (Details im Log)
failure-trainer-failed = der Trainer ist im Spiel nicht gestartet (Details im Log)
failure-restart = das Spiel läuft bereits: schließe es und starte es dann von hier
failure-internal = etwas ist schiefgelaufen (Details im Log)
failure-place = { $why } (Einstellungen > App)

## Page

catalog-failed-tag = [ Kein Katalog ]
catalog-failed = Spielekatalog nicht verfügbar
catalog-failed-body = Der Download ist fehlgeschlagen: { $why }. Impulse versucht es beim nächsten Start erneut.
library-filter = filtern
picker-filter = Spielname
# Optional selector: $count
page-search = { $trainers } Trainer durchsuchen
page-search-none = Trainer durchsuchen
page-search-key = Ctrl+K
page-add-game = Spiel hinzufügen
page-get-on = Bei { $store } holen
page-add-manually = Spiel manuell hinzufügen...
page-signed-out = Nicht angemeldet
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Overlay
page-star = Favorit
page-folder = Spielordner öffnen
page-launcher = In { $launcher } öffnen
page-source = Spieloptionen
page-overlay-default = Overlay: wie in den Einstellungen
page-overlay-in-game = Overlay: im Spiel
page-overlay-over = Overlay: über dem Spiel
# page-overlay-off = Overlay: off
page-custom = Manuell
page-live = Live
page-active = { $active }/{ $total } aktiv
page-idle = Inaktiv
page-log = Log
page-binding = Tasten drücken · Esc Abbruch · Rücktaste Standard
page-binding-unbind = Tasten drücken · Esc Abbruch · Rücktaste Standard · Entf Löschen
page-hotkeys-on = Hotkeys an
page-hotkeys-off = Hotkeys aus
disclaimer-title = Bevor es losgeht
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
disclaimer-accept = Ich stimme zu
disclaimer-exit = Beenden
signed-out-title = Anmeldung fehlgeschlagen
signed-out-body = Impulse konnte sich nicht bei { $sources } anmelden. Die App muss auf diesem PC installiert sein. Dort anmelden, die Internetverbindung prüfen und es erneut versuchen. Erst dann kann Impulse Trainer laden.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Noch mal
signed-out-why = Grund: { $why }
signed-out-trying = Anmeldung…
signed-out-close = Schließen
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

library-favorites = Favoriten
library-games = Spiele
library-no-match = Keine Treffer
library-add = + Spiel
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = Live
library-scanning-tag = [ Suche ]
library-scanning = Suche nach installierten Spielen
library-scanning-body = Impulse gleicht den Spielekatalog mit den installierten Launchern ab.
library-empty-tag = [ Keine Spiele ]
library-empty = Keine installierten Spiele gefunden
library-empty-body = Impulse sucht in Steam, Epic, GOG, Ubisoft, Xbox, Rockstar und EA nach installierten Spielen mit Trainer.
library-source-exe = EXE  { $file }
library-source-add = + .exe
library-source-change = .exe ändern
library-source-remove = .exe entfernen
library-source-trainer = Trainer wechseln...
library-source-own-trainer = Eigener Trainer
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Spiel hinzufügen
picker-owned = Mehrere Treffer. Welches Spiel ist es?
picker-unowned = Kein Treffer im Katalog. Nach Spielname suchen
picker-in-library = { $store } · In Bibliothek
picker-prompt = .exe des Spiels wählen
picker-trainer-title = Trainer wählen
picker-trainer = Zuerst andere Stores, dann nach Name: ein Trainer für eine andere Version passt möglicherweise nicht
picker-in-use = In Verwendung
picker-find-title = Spiel finden
picker-find = Alle Trainer nach Name · ↑ ↓ zum Wählen, Enter zum Öffnen

## Cheats

cheats-failed-tag = [ Keine Daten ]
cheats-failed = Cheatliste nicht geladen
cheats-failed-body = Der Download ist fehlgeschlagen: { $why }. Impulse versucht es beim nächsten Öffnen des Spiels erneut.
cheats-filter = Mods filtern
cheats-pinned = Angeheftet
cheats-kept = Nach dem ersten Download ist die Liste lokal gespeichert.
cheats-notes = Vor dem Spielen lesen
cheats-no-trainer-tag = [ Kein Trainer ]
cheats-no-trainer = Noch kein Trainer für { $game }
cheats-no-trainer-body = Für dieses Spiel gibt es noch keinen Trainer. Sobald einer verfügbar ist, markiert Impulse das Spiel in der Bibliothek.
cheats-other-store = Für diesen Store gibt es noch keinen, aber die { $store }-Version hat einen. Versionen können sich zwischen Stores unterscheiden, daher passt er eventuell nicht zu deiner.
cheats-use-trainer = Den { $store }-Trainer verwenden
cheats-other-trainer = Anderer Trainer...
cheats-not-installed = Nicht installiert · Spiel hinzufügen, um seine Mods zu nutzen
cheats-loading-tag = [ Laden ]
cheats-loading = Cheatliste wird geladen
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } Mod
   *[other] { $shown } Mods
}
cheats-no-match = Keine passenden Mods
cheats-updated = Spiel-Update
cheats-updated-body = Der Trainer unterstützt die aktuelle Spielversion noch nicht. Manche Mods funktionieren eventuell erst nach einem Trainer-Update.
cheats-set = OK
cheats-set-done = OK
cheats-execute = Ausführen
cheats-execute-done = OK
cheats-save = Speichern
# Optional selector: $count
cheats-saved = Gespeichert { $saved }
cheats-save-tip = Mods, die am Ende einer Sitzung aktiv sind, werden beim nächsten Start wieder aktiviert.
cheats-reset = Reset
cheats-no-collections = Keine Sammlungen
cheats-collect-tip = Speichert die aktuell aktiven Mods als Sammlung.
cheats-edit = Bearbeiten
cheats-delete = Löschen
cheats-name-field = Name
cheats-cancel = Abbrechen
cheats-name = Name
cheats-icon = Symbol
# Optional selector: $count
cheats-collection-mods = { $count ->
    [one] { $mods } Mod
   *[other] { $mods } Mods
}
cheats-edit-collection = Sammlung bearbeiten
cheats-new-collection = Neue Sammlung
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Tasten drücken
hotkeys-off = Aus
hotkeys-in-game = Im Spiel
hotkeys-global = Global
hotkeys-enabled = Hotkeys
hotkeys-enabled-hint = Trainer-Hotkeys während einer Sitzung
hotkeys-works-in = Aktiv in
hotkeys-works-in-hint = „Im Spiel“: Hotkeys nur bei aktivem Spielfenster
hotkeys-bind-hint = Esc Abbruch · Rücktaste Standard · Entf Löschen
hotkeys-clash = { $keys } ist schon belegt durch { $name }
hotkeys-clash-overlay = { $keys } ist für das Overlay reserviert
hotkeys-keep = Beide behalten
hotkeys-rebind = Neu belegen
hotkeys-shared-tip = ein anderer Mod hat diesen Hotkey auch: beide werden ausgelöst

## Trainer

trainer-none = Kein Trainer
trainer-mods = { $count ->
    [one] { $count } Mod
   *[other] { $count } Mods
}
trainer-from = { $store }-Trainer
trainer-version = v{ $version }
trainer-version-unknown = Version unbekannt
trainer-not-installed = Nicht installiert
trainer-update-pending = Update ausstehend
trainer-sessions = { $count ->
    [one] { $count } Sitzung
   *[other] { $count } Sitzungen
}
trainer-played-min = { $count } Min gespielt
# Optional selector: $count
trainer-played-hours = { $hours } h gespielt

## Run

run-no-cheats = Cheatliste nicht geladen
run-preparing = Trainer wird vorbereitet
run-launching = Spiel startet
run-waiting = Warte auf das Spiel
run-attaching = Trainer wird geladen
run-stopping = Trainer stoppt
run-stop = Stopp
run-launch = Start mit Trainer
run-enter = Enter
run-session = Sitzung
run-last-session = Letzte Sitzung
run-active = Aktiv
run-hotkeys = Hotkeys
run-idle = Trainer inaktiv · Mods erst nach dem Start
run-unconfirmed-title = Spiel-Update
run-unconfirmed-body = Der Trainer unterstützt diese Spielversion noch nicht. Manche Mods funktionieren eventuell erst nach einem Trainer-Update. Trotzdem spielen?
run-unconfirmed-skip = Immer spielen
run-ask-cancel = Abbrechen
run-unconfirmed-play = Trotzdem spielen
run-unconfirmed-ask = Bei Spiel-Update fragen
run-unconfirmed-ask-hint = vor dem Start fragen, wenn die Spielversion neuer ist als die vom Trainer unterstützte
run-outside-title = Starte das Spiel selbst
run-outside-body = Dieser Trainer verbindet sich nur mit einem außerhalb von Impulse gestarteten Spiel, und das Spiel läuft nicht. Starte es, warte, bis es geladen ist, und drücke dann Start mit Trainer.
run-outside-start = Spiel starten
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Teleport fehlgeschlagen: { $why }
map-failed-tag = [ Keine Karte ]
map-failed = Karte nicht verfügbar
map-failed-body = Die Karte konnte nicht geladen werden: { $why }.
map-title = Karte
map-none = Keine interaktive Karte für dieses Spiel
map-link = Karte verknüpfen
map-unlink = Verknüpfung lösen
map-link-title = Karte verknüpfen
map-link-caption = Welcher Eintrag passt zum Spiel?
map-link-empty = Unter diesem Namen gibt es bei keinem Kartenanbieter einen Treffer.
map-refresh = Neu laden
map-loading-tag = [ Laden ]
map-loading = Karte wird geladen
map-loading-body = Marker und Kartenkacheln werden beim ersten Laden lokal gespeichert.
map-search = Ort, Gruppe oder Stichwort
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = Die Karte ist noch in Arbeit: Manche Marker fehlen oder können sich noch ändern.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Gefunden
map-found-count = Gefunden
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = Abhaken
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = Offen
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Teleport
# map-teleportable-only = Teleportable only
map-teleport-here = Teleport hierher
map-teleport-height = Teleport-Höhe
map-teleport-height-hint = Wird zur Höhe von Teleports zu Markern und Punkten der Karte addiert, in Spieleinheiten
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Bestätigen
map-delete = Löschen
# outdated, English now: Add my pin here
map-add-pin = Neuer Marker
map-my-pin = Mein Marker
map-my-pins = Meine Marker
# Optional selector: $count
map-pin-name = Mein Marker { $number }
map-name-field = Name des Markers
map-note-field = Notiz
map-no-pins = Per Rechtsklick auf die Karte einen Marker setzen.
map-regions = Regionen
map-layer-regions = Regionen
# Optional selector: $count
map-places = { $count ->
    [one] { $places } Ort
   *[other] { $places } Orte
}
map-no-matches = Keine Treffer. Nach einer Gruppe oder einem kürzeren Begriff suchen.
# map-show-more = Show { $count } more
map-nearby = Umgebung
map-copy = Kopieren
map-copied = Kopiert
map-hide-group = { $group } auf der Karte ausblenden
map-pin-hide = Diesen Marker ausblenden
map-pin-unhide = Diesen Marker zeigen
map-pin-move = Verschieben
map-add-media = Medien hinzufügen
map-hidden-pins = Ausgeblendete Marker
map-pin-drag = Alt + Ziehen verschiebt ihn
map-video = Video
map-photo = Foto
map-layer-labels = Ortsnamen
map-layer-clusters = Nahe Marker bündeln
map-layer-mini-clusters = Auch auf der Minimap
map-layer-rises = Höhen in der Nähe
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

overlay-dock-mods = Mods
overlay-dock-map = Karte
overlay-dock-session = Sitzung
overlay-dock-minimap = Minimap
overlay-minimap-tag = [ Minimap ]
overlay-no-live-map = Keine Live-Karte
overlay-no-live-map-hint = Die Minimap folgt der Spielfigur, wenn das Spiel eine Karte hat und der aktive Trainer die Position erkennen kann.
overlay-mode = Modus
overlay-mode-hint = im Spiel wird das Overlay direkt ins Bild des Spiels gezeichnet, wo das Spiel es zulässt, und das Spiel behält den Fokus
overlay-mode-over = Über dem Spiel
overlay-mode-in-game = Im Spiel
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = Hotkey
overlay-hotkey-hint = Mindestens eine Taste aus Ctrl, Shift, Alt und Win plus eine weitere Taste. Die Kombination darf nicht schon in anderen Apps oder Mods belegt sein. Sie wirkt nur bei aktivem Spielfenster.
overlay-minimap-hotkey = Minimap-Hotkey
overlay-minimap-hotkey-hint = blendet die Minimap ein oder aus, nur bei aktivem Spielfenster
overlay-zoom-in-hotkey = Minimap-Zoom +
overlay-zoom-in-hotkey-hint = zoomt auf der Minimap rein, nur bei aktivem Spielfenster
overlay-zoom-out-hotkey = Minimap-Zoom −
overlay-zoom-out-hotkey-hint = zoomt auf der Minimap raus, nur bei aktivem Spielfenster
overlay-exclusive-title = Exklusives Vollbild
overlay-exclusive-body = Im exklusiven Vollbild kann es sein, dass das Overlay nicht erscheint oder sich das Spiel minimiert. Am besten in den Videoeinstellungen des Spiels auf „Randloses Fenster“ umstellen.
overlay-exclusive-chip = Exklusives Vollbild · auf randlos wechseln
overlay-exclusive-skip = Nicht mehr zeigen
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = nachfragen, wenn das Overlay über einem Spiel im exklusiven Vollbild geöffnet wird.

## Settings

settings = Einstellungen
settings-appearance = Design
settings-overlay = Overlay
settings-hotkeys = Hotkeys
settings-app = App
settings-resources = Speicher
settings-plugins = Plugins
settings-about = Info
accent = Akzent
accent-hint = Farbe nur für Live-Anzeigen
sidebar = Seitenleiste
sidebar-hint = was in der Spieleliste vor dem Titel steht
sidebar-number = Nummer
sidebar-thumbnail = Vorschau
panels = Layout
panels-hint = Karte und Sitzung über den Mods oder daneben
panels-top = Oben
panels-side = Daneben
# banner = Game banner
# banner-hint = The game's art behind its title
language = Sprache
language-hint = Anzeigesprache von Impulse
language-system = System
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = In den Tray
close-to-tray-hint = Beim Schließen läuft Impulse im Tray weiter. Beenden über das Tray-Symbol.
hide-from-capture = In Aufnahmen ausblenden
hide-from-capture-hint = Das Impulse-Fenster bleibt in Screenshots, Aufnahmen und Streams ausgeblendet.
hide-from-capture-inside = Das Overlay im Spiel gehört zum Bild des Spiels: Nur das Impulse-Fenster wird ausgeblendet, nicht das, was Impulse im Spiel zeichnet.
folder-path = Pfad zum Ordner
folder-select = Ordner wählen
# folder-choices = Found folders
settings-sounds = Töne
sounds-toggle-on = Einschalten
sounds-toggle-on-hint = ein ansteigender Ton beim Einschalten eines Mods
sounds-toggle-off = Ausschalten
sounds-toggle-off-hint = ein abfallender Ton beim Ausschalten eines Mods
sounds-slider = Regler
sounds-slider-hint = ein kurzes Ticken bei jeder Reglerstufe, auch beim Ziehen
sounds-number = Zahlen
sounds-number-hint = ein kurzes Ticken, wenn sich ein Wert ändert
sounds-button = Buttons
sounds-button-hint = ein Klick, wenn ein Mod per Button ausgeführt wird
sounds-selection = Auswahl
sounds-selection-hint = ein Ton beim Wechsel zu einer anderen Option
sounds-listen = Anhören
sounds-choose = Stattdessen eine WAV-Datei wählen
sounds-reset = Standardton wiederherstellen
sounds-refused = keine WAV-Datei oder größer als 1 MB
sounds-prompt = WAV-Datei wählen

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

remote = Remote-Panel
remote-open = Remote-Panel: Impulse vom Handy aus steuern
remote-switch = Handyzugriff
remote-hint = Impulse über ein Handy im selben Netzwerk steuern
remote-address = Adresse
remote-address-hint = QR-Code mit der Handykamera scannen. Er ist nur einmal gültig und wird alle fünf Minuten erneuert.
remote-failed = keine nutzbare Netzwerkadresse gefunden
remote-devices = Geräte
remote-devices-hint = gekoppelte Handys und Browser; beim Entkoppeln endet der Zugriff sofort
remote-no-devices = noch kein Gerät
remote-device = Gerät { $number }
remote-unknown-device = Browser
remote-revoke = Entkoppeln
remote-trust = Unverschlüsseltes HTTP: Andere im selben Netzwerk können mitlesen. Nur in vertrauenswürdigen Netzwerken nutzen.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Wenn sich das Handy nicht verbindet
remote-tip-network = Das Handy muss im selben Netzwerk wie der PC sein. Mobilfunk, Gast-WLAN oder VPN funktionieren dafür nicht.
remote-tip-firewall = Die Windows-Firewall kann Impulse ohne Nachfrage blockieren, besonders in öffentlichen Netzwerken. Das Netzwerkprofil auf „Privat“ umstellen oder eine Ausnahme für Impulse hinzufügen: Windows-Sicherheit > Firewall- & Netzwerkschutz > App durch die Firewall zulassen.
remote-tip-isolation = Manche Router trennen Geräte im WLAN voneinander (AP- oder Client-Isolation). Die Einstellung im Router abschalten oder ein anderes Netzwerk nutzen.
remote-note-changed = Die Liste hat sich geändert. Bitte noch mal versuchen.
remote-note-not-live = Zuerst das Spiel starten.
remote-note-busy = Es läuft schon eine andere Sitzung oder der Trainer ist noch nicht verfügbar.
remote-note-nothing-on = Zuerst Mods aktivieren.
remote-note-name = Zuerst die Sammlung benennen.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Installieren
plugins-install-hint = einen Ordner oder eine .zip mit manifest.json wählen und vor der Installation die Zugriffe bestätigen
plugins-folder = Ordner
plugins-zip = ZIP
plugins-pick-folder = Plugin-Ordner wählen
plugins-pick-zip = ZIP-Datei des Plugins wählen
plugins-none = kein Plugin installiert
plugins-approve-title = { $name } { $version } installieren?
plugins-replaces = ersetzt Version { $version }
plugins-hosts = Lädt von
plugins-links = Links zu
plugins-no-hosts = keine
plugins-new = Neu
plugins-sandbox = Das Plugin läuft in einer Sandbox und darf nur auf die aufgeführten Domains zugreifen. Nur vertrauenswürdige Plugins installieren.
plugins-approve = Zulassen
plugins-cancel = Abbrechen
plugins-version = Version { $version }, belegt { $size }
plugins-remove = Entfernen
plugins-value = Wert

## Resources

media-pictures = Bilder
media-pictures-hint = Bilder zu Spielen und Markern
media-tiles = Kartenkacheln
media-tiles-hint = Kartenhintergründe aus bisher geöffneten Karten
media-videos = Videos
media-videos-hint = Videos zu Markern
resources-reading = Speicherbelegung …
resources-in-use = Belegt
resources-in-use-hint = alles, was Impulse auf diesem PC speichert
resources-clear = Leeren
resources-on-restart = Beim Neustart
resources-clears-on-restart = Leerung beim Neustart
resources-clear-caches = Alle Caches leeren
resources-clear-caches-hint = eigene Daten bleiben erhalten
resources-clear-all = Alles leeren
resources-limit = Medienlimit
resources-limit-hint = Wird das Limit überschritten, löscht Impulse zuerst die am längsten nicht genutzten Mediendateien.
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-none = Ohne
resources-kept = Eigene Daten
resources-progress = Kartenfortschritt
resources-progress-hint = gefundene und eigene Marker
resources-hotkeys = Hotkeys
resources-hotkeys-hint = gespeicherte Tastenbelegungen
resources-logs = Logs
resources-logs-hint = bis zu zwei Dateien, einsehbar unter Log
resources-bytes = { $size } B
resources-kilobytes = { $size } KB
resources-megabytes = { $size } MB
resources-gigabytes = { $size } GB

## Log

log-title = Log
log-error = Error
log-warn = Warn
log-info = Info
log-debug = Debug
log-filter = Log filtern
log-follow = Mitscrollen
log-copy-all = Alle kopieren
log-copy = Kopieren ({ $count })
log-copied = Kopiert
log-clear = Leeren
log-folder = Ordner
log-detail-empty = Zeile anklicken: Eintrag lesen und Text markieren

## About

about-version = Version { $version }
about-tagline = Kostenlos und Open Source
about-intro = Impulse wird von einer einzelnen Person in der Freizeit entwickelt. Es ist kostenlos und quelloffen. Ein Stern, ein Fehlerbericht oder ein Kaffee halten das Projekt am Laufen.
about-github = GitHub
about-github-hint = Code lesen, Releases verfolgen und mit einem Stern helfen, dass andere es finden.
about-star = Stern
about-discord = Discord
about-discord-hint = Fragen stellen, ein Spiel oder eine Funktion vorschlagen, mit anderen Nutzern plaudern.
about-join = Beitreten
about-bug = Fehler gefunden?
about-bug-hint = ein Issue eröffnen: was passiert ist und was erwartet wurde. Das Log in der Statusleiste hilft dabei.
about-report = Melden
about-support = Impulse unterstützen
about-support-hint = kostenlos und quelloffen; ein Kaffee bezahlt die Zeit, die in jedes Update fließt.
about-coffee = Kaffee spenden
about-contact = Kontakt
about-contact-hint = für alles andere oder etwas Privates: { $address }
about-email = E-Mail
alpha = Alpha
plugins-alpha-hint = Plugins sind experimentell. Das Format kann sich ändern, und ein Plugin kann nach einem Update nicht mehr funktionieren.
remote-copy = Adresse kopieren

## Updates

update-title = Updates
update-state-idle = Version { $version }
update-state-current = die neueste Version ist installiert: { $version }
update-state-skipped = Version { $version } übersprungen: Jetzt prüfen bietet sie wieder an
update-state-checking = Suche nach Updates...
update-state-available = Version { $version } ist verfügbar
update-state-downloading = { $version } wird heruntergeladen...
update-state-ready = { $version } ist bereit: Impulse neu starten, um sie zu installieren
update-check-failed = der Release-Feed ist nicht erreichbar
update-install-failed = das Update konnte nicht installiert werden
update-check = Jetzt prüfen
update-changelog = Änderungen
update-channel = Update-Kanal
update-channel-hint = Vorabversionen kommen früher und können instabil sein; der Wechsel zurück zu Stabil installiert nie eine ältere Version
update-channel-stable = Stabil
update-channel-pre = Vorabversion
update-auto = Nach Updates suchen
update-auto-hint = beim Start und alle paar Stunden; abgerufen wird nur die Release-Liste, über dich wird nichts gesendet
update-title-available = Update verfügbar
update-title-new = Neu in { $version }
update-from-to = von { $current } auf { $latest }
update-later = Später
update-skip = Diese Version überspringen
update-restart = Jetzt neu starten
update-close = Schließen
update-busy = ein Trainer läuft: das Update wird installiert, sobald Impulse beendet wird
update-no-notes = keine Versionshinweise
update-chip-available = Update { $version }
update-chip-downloading = Lädt...
update-chip-ready = Neustart zum Update
update-changelog-hint = was sich in jeder Version geändert hat
update-open = Öffnen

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

wand-store-maps = Karten
wand-store-maps-hint = Marker, Regionen und Symbole
wand-store-catalog = Katalog
wand-store-catalog-hint = Spiele und Kontoname
wand-store-trainers = Trainer
wand-store-trainers-hint = Cheatlisten
wand-store-trainer-files = Trainerdateien
wand-store-trainer-files-hint = Trainer-DLLs vom CDN
wand-store-browser = Browser
wand-store-browser-hint = WebView2-Cache
wand-folder = Wand-Ordner
wand-folder-hint = aus diesem Ordner lädt Impulse die Trainerdateien
wand-folder-empty = keine Trainerdateien von Wand in diesem Ordner
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = kein Wand-Ordner ausgewählt
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Challenge-Mods
wand-category-enemies = Gegner
wand-category-game = Spiel
wand-category-inventory = Inventar
wand-category-physics = Physik
wand-category-player = Spieler
wand-category-stats = Stats
wand-category-teleport = Teleport
wand-category-vehicles = Fahrzeuge
wand-category-weapons = Waffen
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = keine aktive Anmeldung bei Wand. Wand öffnen und anmelden
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand ist auf diesem PC nicht eingerichtet. Wand installieren, öffnen und anmelden
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = auch der Verbindungstest zu Wand ist fehlgeschlagen. Prüfe deine Verbindung sowie deine VPN- oder Proxy-Einstellungen
wand-probe-ok = der Verbindungstest zu Wand war erfolgreich, aber die API-Anfrage ist aus unbekanntem Grund fehlgeschlagen
wand-proxy-missing = im Wand-Ordner fehlt GameLauncher.exe, Wand aktualisieren oder den aktuellen Ordner festlegen
wand-proxy-failed = das Spiel konnte nicht für den Start ohne seinen Anti-Cheat vorbereitet werden
wand-proxy-restart = der Anti-Cheat des Spiels läuft: Spiel schließen und mit dem Trainer starten
wand-service-silent = der Wand-Dienst hat nicht geantwortet, Wand aktualisieren oder den aktuellen Ordner festlegen
wand-activate-unsupported = dieser Trainer braucht Wands eigene Ladeart, die noch nicht unterstützt wird
wand-trainer-file-missing = Trainer-Datei nicht gefunden (404): Spiel erneut öffnen oder den Trainer einmal in Wand starten

## Panel

panel-brand = Impulse · Remote
panel-no-game = Kein Spiel geöffnet
panel-dock-no-run = Keine Sitzung
panel-drawer-close = Schließen
panel-search-clear = Suchfeld leeren
panel-link-open = Online
panel-link-connecting = Verbinde …
panel-link-lost = Offline
panel-connection-title = Verbindung
panel-connection-close = Verbindungsinfo schließen
panel-connection-pairing = Zum Koppeln in der Titelleiste von Impulse auf das Handy-Symbol klicken und den QR-Code mit dem neuen Gerät scannen.
panel-connection-follows = Das Remote-Panel übernimmt Sprache und Akzentfarbe von Impulse.
panel-placeholder-refused = Kopplung fehlgeschlagen
panel-placeholder-refused-body = Der Code wurde schon benutzt, ist abgelaufen oder es gab zu viele Versuche. Den aktuellen QR-Code in Impulse scannen.
panel-placeholder-outdated = Seite neu laden
panel-placeholder-outdated-body = Impulse wurde aktualisiert. Das Remote-Panel muss neu geladen werden.
panel-placeholder-reload = Neu laden
panel-placeholder-offline = Nicht verbunden
panel-placeholder-offline-body = Impulse auf dem PC öffnen und in der Titelleiste auf das Handy-Symbol klicken. Den Handyzugriff einschalten und den QR-Code scannen. Beide Geräte müssen im selben Netzwerk sein.
panel-placeholder-connecting = Verbindung zu Impulse wird hergestellt
panel-placeholder-pick = Spiel auswählen
panel-placeholder-pick-body = Kein Spiel geöffnet. Ein Spiel aus der Bibliothek auswählen.
panel-placeholder-browse = Bibliothek öffnen
panel-library-title = Bibliothek
panel-library-close = Bibliothek schließen
panel-library-count = { $count ->
    [one] { $count } Spiel
   *[other] { $count } Spiele
}
panel-library-search = Spiele suchen
panel-library-playing = Wird gespielt
panel-library-favorites = Favoriten
panel-library-all = Alle Spiele
panel-library-open = Offen
panel-library-no-match = Keine Treffer für „{ $query }“
panel-library-empty = Die Bibliothek ist leer.
panel-game-start = Spiel und Trainer starten
panel-game-stop = Trainer stoppen
panel-game-favorite = Zu den Favoriten hinzufügen
panel-game-unfavorite = Aus den Favoriten entfernen
panel-run-idle = Trainer inaktiv
panel-run-starting = Startet
panel-run-live = Trainer aktiv
panel-run-stopping = Stoppt
panel-run-failed = Start fehlgeschlagen
panel-sheet-none = Noch kein Trainer
panel-sheet-none-body = Für dieses Spiel gibt es noch keinen Trainer. Sobald einer verfügbar ist, markiert Impulse das Spiel in der Bibliothek.
panel-sheet-pending = Cheatliste wird geladen
panel-sheet-failed = Cheatliste nicht geladen
panel-sheet-search = Mods suchen
panel-sheet-start-first = Das Spiel starten, um die Mods zu nutzen.
panel-sheet-no-match = Keine Treffer für „{ $query }“
panel-sheet-matches = { $count ->
    [one] { $count } Treffer
   *[other] { $count } Treffer
}
panel-sheet-end = Ende · { $count ->
    [one] { $count } Mod
   *[other] { $count } Mods
}
panel-section-mods = { $count ->
    [one] { $count } Mod
   *[other] { $count } Mods
}
panel-section-mods-on = { $count ->
    [one] { $count } Mod
   *[other] { $count } Mods
} · { $on }/{ $toggles } aktiv
panel-cheat-pin = { $name } anheften
panel-cheat-unpin = { $name } lösen
panel-actions-reset = Reset
panel-actions-collect = Sammlung
panel-actions-forget = Sammlung { $name } löschen
panel-collect-title = Neue Sammlung
panel-collect-tip = Speichert die aktuell aktiven Mods als Sammlung.
panel-collect-name = Name
panel-collect-cancel = Abbrechen
panel-collect-save = Speichern
panel-collect-close = Schließen
panel-control-press = Ausführen
panel-control-apply = Übernehmen
panel-control-value = { $name }: Wert
panel-control-decrease = { $name } verringern
panel-control-increase = { $name } erhöhen
panel-control-no-options = Keine Optionen
