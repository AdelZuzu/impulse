## Shared

off = Off
on = On
# decrease = Decrease
# increase = Increase
# reveal = Show password
# close = Close
# A number's marks: between thousands, before decimals.
number-group = .
number-decimal = ,

## Tray: Windows menu words

tray-open = Apri Impulse
tray-stop = Ferma il trainer
tray-overlay = Overlay
tray-quit = Esci

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = nessuna connessione
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = accesso non effettuato
failure-not-found = non trovato
failure-unsupported = non ancora supportato
failure-setup-needed = configurazione incompleta: vedi Impostazioni > App
failure-game-not-found = gioco non trovato
failure-launch-failed = il launcher non è riuscito ad avviare il gioco: i dettagli sono nel log
failure-not-started = il gioco non si è avviato in tempo: controlla il suo launcher e riprova
failure-not-running = il gioco non è stato avviato in tempo: avvialo tu e riprova
failure-external-launch = questo trainer funziona solo con un gioco avviato da te: avvialo, poi premi Gioca con trainer
failure-game-exited = il gioco si è chiuso prima che il trainer entrasse
failure-refused = richiesta respinta
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = la protezione del gioco blocca i trainer
failure-needs-64 = il trainer richiede la versione a 64 bit del gioco: avvia quella
failure-needs-32 = il trainer richiede la versione a 32 bit del gioco: avvia quella
failure-load-failed = non è stato possibile caricare il trainer nel gioco: i dettagli sono nel log
failure-trainer-failed = il trainer non si è avviato nel gioco: i dettagli sono nel log
failure-restart = il gioco è già in esecuzione: chiudilo, poi avvialo da qui
failure-internal = qualcosa è andato storto: i dettagli sono nel log
failure-place = { $why }: vedi Impostazioni > App

## Page

catalog-failed-tag = [ Nessun catalogo ]
catalog-failed = Il catalogo dei giochi non è disponibile
catalog-failed-body = Impossibile scaricare il catalogo: { $why }. Impulse riprova al prossimo avvio.
library-filter = filtra
picker-filter = nome del gioco
# Optional selector: $count
page-search = cerca in { $trainers } trainer
page-search-none = cerca trainer
page-search-key = Ctrl K
page-add-game = Aggiungi gioco
page-get-on = Ottieni su { $store }
page-add-manually = Aggiungi gioco manualmente...
page-signed-out = Senza accesso
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Overlay
page-star = Preferito
page-folder = Apri la cartella del gioco
page-launcher = Apri in { $launcher }
page-source = Opzioni del gioco
page-overlay-default = Overlay: come nelle impostazioni
page-overlay-in-game = Overlay: in gioco
page-overlay-over = Overlay: sopra il gioco
# page-overlay-off = Overlay: off
page-custom = Manuale
page-live = Live
page-active = { $active ->
    [one] { $active }/{ $total } attiva
   *[other] { $active }/{ $total } attive
}
page-idle = Fermo
page-log = Log
page-binding = Premi i tasti · Esc annulla · Bksp ripristina
page-binding-unbind = Premi i tasti · Esc annulla · Bksp ripristina · Del rimuovi
page-hotkeys-on = Hotkey on
page-hotkeys-off = Hotkey off
disclaimer-title = Prima di iniziare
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
disclaimer-accept = Accetto
disclaimer-exit = Esci
signed-out-title = Accesso non riuscito
signed-out-body = Impulse non è riuscito ad accedere a { $sources }. Assicurati che l'app sia installata su questo PC. Aprila, accedi al tuo account e verifica di essere online. Poi riprova: senza accesso, Impulse non può caricare i trainer.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Riprova
signed-out-why = Motivo: { $why }
signed-out-trying = Accesso in corso…
signed-out-close = Chiudi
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

library-favorites = Preferiti
library-games = Giochi
library-no-match = Nessun risultato
library-add = + Gioco
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = Live
library-scanning-tag = [ Ricerca ]
library-scanning = Ricerca dei giochi installati
library-scanning-body = Impulse controlla il catalogo dei giochi e i tuoi launcher.
library-empty-tag = [ Nessun gioco ]
library-empty = Nessun gioco rilevato
library-empty-body = Impulse cerca i giochi con un trainer tra quelli installati da Steam, Epic, GOG, Ubisoft, Xbox, Rockstar ed EA.
library-source-exe = EXE  { $file }
library-source-add = + File .exe
library-source-change = Cambia .exe
library-source-remove = Rimuovi .exe
library-source-trainer = Cambia trainer...
library-source-own-trainer = Il suo trainer
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Aggiungi un gioco
picker-owned = Più risultati: qual è il gioco?
picker-unowned = Gioco non riconosciuto: cercalo per nome
picker-in-library = { $store }  In libreria
picker-prompt = Seleziona il file .exe del gioco
picker-trainer-title = Scegli un trainer
picker-trainer = Prima gli altri store, poi per nome: un trainer per un'altra versione potrebbe non adattarsi
picker-in-use = In uso
picker-find-title = Cerca un gioco
picker-find = Tutti i trainer per nome · ↑ ↓ per scegliere, Invio per aprire

## Cheats

cheats-failed-tag = [ Nessun dato ]
cheats-failed = Elenco mod non disponibile
cheats-failed-body = Impossibile scaricare l'elenco: { $why }. Impulse riprova quando riapri il gioco.
cheats-filter = filtra mod
cheats-pinned = Fissate
cheats-kept = Dopo il primo download, l'elenco resta sul disco.
cheats-notes = Da leggere prima di giocare
cheats-no-trainer-tag = [ Nessun trainer ]
cheats-no-trainer = Nessun trainer per { $game }
cheats-no-trainer-body = Non c'è ancora un trainer per questo gioco. Appena ne esce uno, Impulse te lo segnala in libreria.
cheats-other-store = Per questo store non ce n'è ancora uno, ma la versione { $store } ne ha uno. Le versioni possono differire da uno store all'altro, quindi potrebbe non adattarsi alla tua.
cheats-use-trainer = Usa il trainer { $store }
cheats-other-trainer = Altro trainer...
cheats-not-installed = Non installato · aggiungi il gioco per usare le sue mod
cheats-loading-tag = [ Caricamento ]
cheats-loading = Caricamento elenco mod
# Optional selector: $count
cheats-shown = { $shown } mod
cheats-no-match = Nessuna mod corrisponde al filtro
cheats-updated = Gioco aggiornato
cheats-updated-body = Il gioco è più recente della versione supportata dal trainer. Le mod potrebbero non funzionare fino al prossimo aggiornamento del trainer.
cheats-set = Usa
cheats-set-done = OK
cheats-execute = Esegui
cheats-execute-done = Fatto
cheats-save = Salva
# Optional selector: $count
cheats-saved = { $count ->
    [one] { $saved } salvata
   *[other] { $saved } salvate
}
cheats-save-tip = Le mod che lasci attive si riattivano alla prossima sessione.
cheats-reset = Reset
cheats-no-collections = Nessuna collezione
cheats-collect-tip = Salva le mod attive in una collezione.
cheats-edit = Modifica
cheats-delete = Elimina
cheats-name-field = nome
cheats-cancel = Annulla
cheats-name = Nome
cheats-icon = Icona
# Optional selector: $count
cheats-collection-mods = { $mods } mod
cheats-edit-collection = Modifica collezione
cheats-new-collection = Nuova collezione
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Premi i tasti
hotkeys-off = Off
hotkeys-in-game = In gioco
hotkeys-global = Globale
hotkeys-enabled = Hotkey
hotkeys-enabled-hint = hotkey del trainer durante una sessione
hotkeys-works-in = Dove
hotkeys-works-in-hint = in gioco: solo con il gioco in primo piano
hotkeys-bind-hint = Esc annulla · Bksp ripristina · Del rimuovi
hotkeys-clash = { $keys } è già usato da { $name }
hotkeys-clash-overlay = { $keys } è riservato all'overlay
hotkeys-keep = Tieni entrambi
hotkeys-rebind = Riassegna
hotkeys-shared-tip = anche un altro mod ha questa hotkey: scattano entrambi

## Trainer

trainer-none = Nessun trainer
trainer-mods = { $count } mod
trainer-from = Trainer { $store }
trainer-version = v{ $version }
trainer-version-unknown = Versione sconosciuta
trainer-not-installed = Non installato
trainer-update-pending = In attesa di patch
trainer-sessions = { $count ->
    [one] { $count } sessione
   *[other] { $count } sessioni
}
trainer-played-min = { $count } min di gioco
# Optional selector: $count
trainer-played-hours = { $hours } h di gioco

## Run

run-no-cheats = elenco mod non caricato
run-preparing = Preparazione trainer
run-launching = Avvio del gioco
run-waiting = In attesa del gioco
run-attaching = Caricamento trainer
run-stopping = Chiusura trainer
run-stop = Stop
run-launch = Gioca con trainer
run-enter = Invio
run-session = Sessione
run-last-session = Ultima sessione
run-active = Attive
run-hotkeys = Hotkey
run-idle = Trainer fermo · comandi disponibili dopo l'avvio
run-unconfirmed-title = Gioco aggiornato
run-unconfirmed-body = Il gioco è più recente della versione supportata dal trainer. Le mod potrebbero non funzionare fino al prossimo aggiornamento del trainer. Giocare comunque?
run-unconfirmed-skip = Gioca sempre
run-ask-cancel = Annulla
run-unconfirmed-play = Gioca comunque
run-unconfirmed-ask = Chiedi se il gioco si aggiorna
run-unconfirmed-ask-hint = chiedi prima di avviare quando il gioco è più recente della versione supportata dal trainer
run-outside-title = Avvia tu il gioco
run-outside-body = Questo trainer si collega solo a un gioco avviato fuori da Impulse, e il gioco non è in esecuzione. Avvialo, attendi che si carichi, poi premi Gioca con trainer.
run-outside-start = Avvia gioco
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Teletrasporto non riuscito: { $why }
map-failed-tag = [ Nessuna mappa ]
map-failed = La mappa non è disponibile
map-failed-body = Impossibile caricare la mappa: { $why }.
map-title = Mappa
map-none = Nessuna mappa interattiva per questo gioco
map-link = Collega mappa
map-unlink = Scollega mappa
map-link-title = Collega mappa
map-link-caption = A quale titolo corrisponde il gioco?
map-link-empty = Nessuna mappa trovata con questo titolo.
map-refresh = Aggiorna
map-loading-tag = [ Caricamento ]
map-loading = Caricamento della mappa
map-loading-body = Al primo caricamento, i pin e i riquadri della mappa vengono salvati sul disco.
map-search = cerca per luogo, gruppo o parola
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = Mappatura ancora in corso: alcuni pin potrebbero mancare o spostarsi.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Trovato
map-found-count = Trovati
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = L'ho trovato
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = Da trovare
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Teletrasporto
# map-teleportable-only = Teleportable only
map-teleport-here = Teletrasporta qui
map-teleport-height = Altezza del teletrasporto
map-teleport-height-hint = Si aggiunge all'altezza del teletrasporto verso i pin e i punti della mappa, in unità di gioco
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Conferma
map-delete = Elimina
# outdated, English now: Add my pin here
map-add-pin = Aggiungi pin
map-my-pin = Il mio pin
map-my-pins = I miei pin
# Optional selector: $count
map-pin-name = Pin { $number }
map-name-field = nome del pin
map-note-field = nota
map-no-pins = Clic destro sulla mappa per aggiungerne uno.
map-regions = Regioni
map-layer-regions = Regioni
# Optional selector: $count
map-places = { $count ->
    [one] { $places } luogo
   *[other] { $places } luoghi
}
map-no-matches = Nessun risultato. Prova con un gruppo o una parola più breve.
# map-show-more = Show { $count } more
map-nearby = Vicini
map-copy = Copia
map-copied = Copiato
map-hide-group = Nascondi { $group } sulla mappa
map-pin-hide = Nascondi questo pin
map-pin-unhide = Mostra questo pin
map-pin-move = Sposta
map-add-media = Aggiungi media
map-hidden-pins = Pin nascosti
map-pin-drag = Alt + trascina per spostarlo
map-video = Video
map-photo = Foto
map-layer-labels = Nomi dei luoghi
map-layer-clusters = Raggruppa pin vicini
map-layer-mini-clusters = Anche sulla minimappa
map-layer-rises = Altezze vicine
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

overlay-dock-mods = Mod
overlay-dock-map = Mappa
overlay-dock-session = Sessione
overlay-dock-minimap = Minimappa
overlay-minimap-tag = [ Minimappa ]
overlay-no-live-map = Senza mappa live
overlay-no-live-map-hint = La minimappa segue i tuoi movimenti se il gioco ha una mappa e il trainer attivo può rilevare la tua posizione.
overlay-mode = Modalità
overlay-mode-hint = in gioco, l'overlay viene disegnato dentro l'immagine del gioco se il gioco lo consente, e il gioco mantiene il focus
overlay-mode-over = Sopra il gioco
overlay-mode-in-game = In gioco
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = Hotkey
overlay-hotkey-hint = scegli una combinazione non usata da altre app o mod: modificatori come Ctrl e un solo altro tasto; attiva solo con il gioco in primo piano
overlay-minimap-hotkey = Hotkey minimappa
overlay-minimap-hotkey-hint = mostra o nasconde la minimappa solo con il gioco in primo piano
overlay-zoom-in-hotkey = Zoom + minimappa
overlay-zoom-in-hotkey-hint = aumenta lo zoom della minimappa solo con il gioco in primo piano
overlay-zoom-out-hotkey = Zoom - minimappa
overlay-zoom-out-hotkey-hint = riduce lo zoom della minimappa solo con il gioco in primo piano
overlay-exclusive-title = Schermo intero esclusivo
overlay-exclusive-body = In modalità schermo intero esclusivo, l'overlay potrebbe non comparire e il gioco potrebbe ridursi a icona. Meglio usare la modalità Finestra senza bordi nelle impostazioni video del gioco.
overlay-exclusive-chip = Schermo intero esclusivo: usa finestra senza bordi
overlay-exclusive-skip = Non mostrare più
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = chiedi quando l'overlay si apre su un gioco a schermo intero esclusivo

## Settings

settings = Impostazioni
settings-appearance = Aspetto
settings-overlay = Overlay
settings-hotkeys = Hotkey
settings-app = App
settings-resources = Risorse
settings-plugins = Plugin
settings-about = Info
accent = Colore
accent-hint = evidenzia solo lo stato live
sidebar = Barra laterale
sidebar-hint = cosa mostrare all'inizio di ogni riga della libreria
sidebar-number = Numero
sidebar-thumbnail = Miniatura
panels = Pannelli
panels-hint = mostra la mappa e la sessione sopra o accanto alle mod
panels-top = Sopra
panels-side = A lato
# banner = Game banner
# banner-hint = The game's art behind its title
language = Lingua
language-hint = la lingua dei testi di Impulse
language-system = Sistema
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = Chiudi e nascondi
close-to-tray-hint = il pulsante di chiusura nasconde Impulse; per uscire, usa l'icona nell'area di notifica
hide-from-capture = Escludi da catture
hide-from-capture-hint = nasconde le finestre di Impulse da screenshot, registrazioni e stream
hide-from-capture-inside = l'overlay nel gioco fa parte dell'immagine del gioco: viene nascosta solo la finestra di Impulse, non ciò che disegna dentro il gioco
folder-path = percorso della cartella
folder-select = Seleziona la cartella
# folder-choices = Found folders
settings-sounds = Suoni
sounds-toggle-on = Attivazione
sounds-toggle-on-hint = un suono che sale quando attivi una mod
sounds-toggle-off = Disattivazione
sounds-toggle-off-hint = un suono che scende quando disattivi una mod
sounds-slider = Cursori
sounds-slider-hint = un tic a ogni scatto, anche mentre trascini il cursore
sounds-number = Numeri
sounds-number-hint = un tic quando un valore cambia
sounds-button = Pulsanti
sounds-button-hint = un clic quando esegui una mod tramite il suo pulsante
sounds-selection = Opzioni
sounds-selection-hint = un suono quando cambi opzione
sounds-listen = Ascolta
sounds-choose = Scegli un file WAV come suono personalizzato
sounds-reset = Ripristina il suono predefinito
sounds-refused = il file non è in formato WAV o supera 1 MB
sounds-prompt = Scegli un file WAV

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

remote = Pannello remoto
remote-open = Pannello remoto: controlla Impulse dal telefono
remote-switch = Accesso dal telefono
remote-hint = controlla Impulse dal telefono sulla stessa rete
remote-address = Indirizzo
remote-address-hint = inquadra il QR con la fotocamera del telefono. Il codice è monouso e cambia ogni cinque minuti
remote-failed = nessun indirizzo di rete disponibile
remote-devices = Dispositivi
remote-devices-hint = telefoni e browser associati. Revocare l'accesso disconnette subito il dispositivo
remote-no-devices = ancora nessun dispositivo
remote-device = dispositivo { $number }
remote-unknown-device = Browser
remote-revoke = Revoca
remote-trust = La connessione HTTP non è protetta: chiunque sulla rete può vedere i dati. Usa solo reti fidate.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Se il telefono non si connette
remote-tip-network = Collega il telefono alla stessa rete del PC, senza usare i dati mobili, il Wi-Fi per ospiti o una VPN.
remote-tip-firewall = Il firewall di Windows può bloccare Impulse senza avvisarti, soprattutto sulle reti pubbliche. Imposta la rete come privata oppure autorizza Impulse da Sicurezza di Windows > Firewall e protezione della rete > Consenti app tramite firewall.
remote-tip-isolation = Alcuni router impediscono ai dispositivi Wi-Fi di comunicare tra loro (isolamento AP o client). Disattiva questa opzione o prova un'altra rete.
remote-note-changed = L'elenco è cambiato. Riprova.
remote-note-not-live = Avvia prima il gioco.
remote-note-busy = C'è un'altra sessione in corso o il trainer non è ancora pronto.
remote-note-nothing-on = Attiva almeno una mod.
remote-note-name = Dai prima un nome alla collezione.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Installa
plugins-install-hint = scegli una cartella o un file .zip con il manifest.json: prima di installarlo puoi verificare e approvare gli accessi del plugin
plugins-folder = Cartella
plugins-zip = ZIP
plugins-pick-folder = Seleziona la cartella del plugin
plugins-pick-zip = Seleziona il file .zip del plugin
plugins-none = nessun plugin installato
plugins-approve-title = Installare { $name } { $version }?
plugins-replaces = sostituisce la versione { $version }
plugins-hosts = Scarica da
plugins-links = Apre link verso
plugins-no-hosts = nessuno
plugins-new = Nuovo
plugins-sandbox = Il plugin gira in una sandbox e può contattare solo gli host elencati. Installa solo plugin di cui ti fidi.
plugins-approve = Approva
plugins-cancel = Annulla
plugins-version = versione { $version } · { $size } su disco
plugins-remove = Rimuovi
plugins-value = valore

## Resources

media-pictures = Immagini
media-pictures-hint = copertine dei giochi e immagini dei pin
media-tiles = Riquadri mappa
media-tiles-hint = riquadri delle mappe già aperte
media-videos = Video
media-videos-hint = clip dei pin
resources-reading = Calcolo spazio...
resources-in-use = In uso
resources-in-use-hint = tutto ciò che Impulse conserva su questo PC
resources-clear = Svuota
resources-on-restart = Al riavvio
resources-clears-on-restart = Si svuota al riavvio
resources-clear-caches = Svuota tutte le cache
resources-clear-caches-hint = i dati elencati qui sotto non vengono cancellati
resources-clear-all = Svuota tutto
resources-limit = Limite media
resources-limit-hint = oltre il limite, Impulse elimina per primi i file multimediali usati meno di recente
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-none = Nessuno
resources-kept = Conservato
resources-progress = Progresso mappe
resources-progress-hint = pin trovati e pin personali
resources-hotkeys = Hotkey
resources-hotkeys-hint = i tasti che hai assegnato
resources-logs = Log
resources-logs-hint = fino a due file, consultabili dal pannello Log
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
log-filter = filtra il log
log-follow = Segui
log-copy-all = Copia tutto
log-copy = Copia { $count }
log-copied = Copiato
log-clear = Svuota
log-folder = Cartella
log-detail-empty = Clicca su una riga per leggere e selezionare il messaggio completo

## About

about-version = Versione { $version }
about-tagline = Gratuito e open source
about-intro = Impulse è sviluppato da una sola persona nel tempo libero. È gratuito e open source. Una stella, una segnalazione di bug o un caffè lo tengono in vita.
about-github = GitHub
about-github-hint = leggi il codice, segui le versioni e lascia una stella perché altri lo trovino
about-star = Stella
about-discord = Discord
about-discord-hint = fai una domanda, chiedi un gioco o una funzione, chiacchiera con gli altri utenti
about-join = Entra
about-bug = Hai trovato un bug?
about-bug-hint = apri una issue con cosa è successo e cosa ti aspettavi. Il Log nella barra di stato aiuta
about-report = Segnala
about-support = Sostieni Impulse
about-support-hint = gratuito e open source: un caffè paga il tempo dedicato a ogni aggiornamento
about-coffee = Offri un caffè
about-contact = Contatti
about-contact-hint = per tutto il resto o per qualcosa di privato: { $address }
about-email = E-mail
alpha = Alpha
plugins-alpha-hint = i plugin sono sperimentali. Il formato può cambiare e un plugin può smettere di funzionare dopo un aggiornamento
remote-copy = copia l'indirizzo

## Updates

update-title = Aggiornamenti
update-state-idle = versione { $version }
update-state-current = hai l'ultima versione, { $version }
update-state-skipped = la versione { $version } è saltata: Controlla la propone di nuovo
update-state-checking = ricerca di aggiornamenti...
update-state-available = la versione { $version } è disponibile
update-state-downloading = download della { $version }...
update-state-ready = la { $version } è pronta: riavvia Impulse per installarla
update-check-failed = impossibile raggiungere l'elenco delle versioni
update-install-failed = non è stato possibile installare l'aggiornamento
update-check = Controlla
update-changelog = Novità
update-channel = Canale di aggiornamento
update-channel-hint = le versioni preliminari arrivano prima e possono essere instabili; tornare a stabile non installa mai una versione precedente
update-channel-stable = Stabile
update-channel-pre = Preliminare
update-auto = Cerca aggiornamenti
update-auto-hint = all'avvio e ogni poche ore; viene richiesto solo l'elenco delle versioni, non viene inviato nulla su di te
update-title-available = Aggiornamento disponibile
update-title-new = Novità della { $version }
update-from-to = dalla { $current } alla { $latest }
update-later = Dopo
update-skip = Salta questa versione
update-restart = Riavvia ora
update-close = Chiudi
update-busy = un trainer è in esecuzione: l'aggiornamento si installa quando chiudi Impulse
update-no-notes = nessuna nota di rilascio
update-chip-available = Aggiorna { $version }
update-chip-downloading = Download...
update-chip-ready = Riavvia per aggiornare
update-changelog-hint = cosa è cambiato in ogni versione
update-open = Apri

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

wand-store-maps = Mappe
wand-store-maps-hint = pin, regioni e icone
wand-store-catalog = Catalogo
wand-store-catalog-hint = i giochi e il nome del tuo account
wand-store-trainers = Trainer
wand-store-trainers-hint = elenchi delle mod
wand-store-trainer-files = File trainer
wand-store-trainer-files-hint = DLL dei trainer scaricate dalla CDN
wand-store-browser = Browser
wand-store-browser-hint = cache di WebView2
wand-folder = Cartella Wand
wand-folder-hint = cartella da cui Impulse carica i file dei trainer
wand-folder-empty = nessun file dei trainer di Wand in questa cartella
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = cartella di Wand non selezionata
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Sfide
wand-category-enemies = Nemici
wand-category-game = Gioco
wand-category-inventory = Inventario
wand-category-physics = Fisica
wand-category-player = Giocatore
wand-category-stats = Stats
wand-category-teleport = Teletrasporto
wand-category-vehicles = Veicoli
wand-category-weapons = Armi
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = accesso a Wand non effettuato: apri Wand e accedi
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand non è configurato su questo PC: installalo, aprilo e accedi
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = anche il test di connessione a Wand non è riuscito. Controlla la connessione e le impostazioni della VPN o del proxy
wand-probe-ok = il test di connessione a Wand è riuscito, ma la richiesta all’API è fallita per un motivo sconosciuto
wand-proxy-missing = la cartella di Wand non contiene GameLauncher.exe, aggiorna Wand o imposta la sua cartella attuale
wand-proxy-failed = impossibile preparare il gioco per avviarlo senza il suo anti-cheat
wand-proxy-restart = l'anti-cheat del gioco è in esecuzione: chiudi il gioco e avvialo con il trainer
wand-service-silent = il servizio di Wand non ha risposto, aggiorna Wand o imposta la sua cartella attuale
wand-activate-unsupported = questo trainer richiede il metodo di caricamento di Wand, non ancora supportato
wand-trainer-file-missing = file del trainer non trovato (404): riapri il gioco oppure avvia il trainer una volta in Wand

## Panel

panel-brand = Impulse · Da remoto
panel-no-game = Nessun gioco aperto
panel-dock-no-run = Nessuna sessione
panel-drawer-close = Chiudi
panel-search-clear = Cancella la ricerca
panel-link-open = Online
panel-link-connecting = Connessione
panel-link-lost = Offline
panel-connection-title = Connessione
panel-connection-close = Chiudi il pannello di connessione
panel-connection-pairing = Per associare un altro dispositivo, clicca sull'icona del telefono nella barra del titolo di Impulse sul PC. Poi inquadra il QR con il nuovo dispositivo.
panel-connection-follows = Il pannello usa la lingua e il colore impostati in Impulse.
panel-placeholder-refused = Associazione non riuscita
panel-placeholder-refused-body = Il codice è scaduto, è già stato usato o ci sono stati troppi tentativi. Inquadra di nuovo il QR in Impulse.
panel-placeholder-outdated = Ricarica la pagina
panel-placeholder-outdated-body = Impulse è stato aggiornato: questa pagina non è più compatibile.
panel-placeholder-reload = Ricarica
panel-placeholder-offline = Non connesso
panel-placeholder-offline-body = Apri Impulse sul PC e clicca sull'icona del telefono nella barra del titolo. Attiva l'accesso dal telefono e inquadra il QR. Il dispositivo e il PC devono essere sulla stessa rete.
panel-placeholder-connecting = Connessione a Impulse
panel-placeholder-pick = Scegli un gioco
panel-placeholder-pick-body = Non c'è nessun gioco aperto. Scegline uno dalla libreria.
panel-placeholder-browse = Apri la libreria
panel-library-title = Libreria
panel-library-close = Chiudi la libreria
panel-library-count = { $count ->
    [one] { $count } gioco
   *[other] { $count } giochi
}
panel-library-search = Cerca giochi
panel-library-playing = In gioco
panel-library-favorites = Preferiti
panel-library-all = Tutti i giochi
panel-library-open = Aperto
panel-library-no-match = Nessun gioco corrisponde a “{ $query }”
panel-library-empty = La libreria è vuota.
panel-game-start = Avvia il gioco e il trainer
panel-game-stop = Ferma il trainer
panel-game-favorite = Aggiungi ai preferiti
panel-game-unfavorite = Rimuovi dai preferiti
panel-run-idle = Trainer fermo
panel-run-starting = Avvio
panel-run-live = Trainer attivo
panel-run-stopping = Chiusura
panel-run-failed = Avvio non riuscito
panel-sheet-none = Nessun trainer per ora
panel-sheet-none-body = Non c'è ancora un trainer per questo gioco. Appena ne esce uno, Impulse te lo segnala in libreria.
panel-sheet-pending = Caricamento elenco mod
panel-sheet-failed = Elenco mod non disponibile
panel-sheet-search = Cerca mod
panel-sheet-start-first = Avvia il gioco per usare le mod.
panel-sheet-no-match = Nessuna mod corrisponde a “{ $query }”
panel-sheet-matches = { $count ->
    [one] { $count } risultato
   *[other] { $count } risultati
}
panel-sheet-end = Fine · { $count ->
    [one] { $count } mod
   *[other] { $count } mod
}
panel-section-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mod
}
panel-section-mods-on = { $count ->
    [one] { $count } mod
   *[other] { $count } mod
} · { $on }/{ $toggles } attive
panel-cheat-pin = Fissa { $name } in alto
panel-cheat-unpin = Non fissare più { $name } in alto
panel-actions-reset = Reset
panel-actions-collect = Collezione
panel-actions-forget = Elimina la collezione { $name }
panel-collect-title = Nuova collezione
panel-collect-tip = Salva le mod attive in una collezione.
panel-collect-name = Nome
panel-collect-cancel = Annulla
panel-collect-save = Salva
panel-collect-close = Chiudi
panel-control-press = Esegui
panel-control-apply = Usa
panel-control-value = { $name }: valore
panel-control-decrease = Diminuisci { $name }
panel-control-increase = Aumenta { $name }
panel-control-no-options = Nessuna opzione
