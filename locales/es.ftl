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

tray-open = Abrir Impulse
tray-stop = Parar el trainer
tray-overlay = Overlay
tray-quit = Salir

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = sin conexión
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = sin iniciar sesión
failure-not-found = no encontrado
failure-unsupported = todavía no es compatible
failure-setup-needed = falta un ajuste: revisa Ajustes > App
failure-game-not-found = no se encontró el juego
failure-launch-failed = el launcher no pudo iniciar el juego: consulta el log para ver los detalles
failure-not-started = el juego no se inició a tiempo: revisa su launcher y vuelve a intentarlo
failure-not-running = el juego no fue iniciado a tiempo: inícialo tú y vuelve a intentarlo
failure-external-launch = este trainer solo funciona con un juego que inicias tú: inícialo y pulsa Jugar + trainer
failure-game-exited = el juego se cerró antes de que entrara el trainer
failure-refused = solicitud rechazada
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = la protección del juego no admite trainers
failure-needs-64 = el trainer necesita la versión de 64 bits del juego: inicia esa
failure-needs-32 = el trainer necesita la versión de 32 bits del juego: inicia esa
failure-load-failed = no se pudo cargar el trainer en el juego: consulta el log para ver los detalles
failure-trainer-failed = el trainer no arrancó en el juego: consulta el log para ver los detalles
failure-restart = el juego ya se está ejecutando: ciérralo y luego inícialo desde aquí
failure-internal = algo salió mal: consulta el log para ver los detalles
failure-place = { $why }: revisa Ajustes > App

## Page

catalog-failed-tag = [ Sin catálogo ]
catalog-failed = El catálogo de juegos no está disponible
catalog-failed-body = No se pudo descargar: { $why }. Impulse volverá a intentarlo la próxima vez que se abra.
library-filter = filtrar
picker-filter = nombre del juego
# Optional selector: $count
page-search = { $count ->
    [one] buscar en { $trainers } trainer
   *[other] buscar entre { $trainers } trainers
}
page-search-none = buscar trainers
page-search-key = Ctrl K
page-add-game = Añadir juego
page-get-on = Conseguir en { $store }
page-add-manually = Añadir juego manualmente...
page-signed-out = Sin sesión
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Overlay
page-star = Favorito
page-folder = Abrir la carpeta del juego
page-launcher = Abrir en { $launcher }
page-source = Opciones del juego
page-overlay-default = Overlay: como en ajustes
page-overlay-in-game = Overlay: en juego
page-overlay-over = Overlay: sobre el juego
# page-overlay-off = Overlay: off
page-custom = Manual
page-live = Activo
page-active = { $active ->
    [one] { $active }/{ $total } activo
   *[other] { $active }/{ $total } activos
}
page-idle = Inactivo
page-log = Log
page-binding = Pulsa teclas · Esc cancelar · Bksp restaurar
page-binding-unbind = Pulsa teclas · Esc cancelar · Bksp restaurar · Del quitar
page-hotkeys-on = Atajos on
page-hotkeys-off = Atajos off
disclaimer-title = Antes de empezar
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
disclaimer-accept = Acepto
disclaimer-exit = Salir
signed-out-title = Error de inicio de sesión
signed-out-body = Impulse no pudo iniciar sesión en { $sources }. Comprueba que la app esté instalada en este PC, que hayas iniciado sesión en ella y que tengas conexión. Después, vuelve a intentarlo. Sin sesión no se pueden cargar los trainers.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Reintentar
signed-out-why = Motivo: { $why }
signed-out-trying = Iniciando sesión…
signed-out-close = Cerrar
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

library-favorites = Favoritos
library-games = Juegos
library-no-match = Sin resultados
library-add = + Añadir
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = Activo
library-scanning-tag = [ Buscando ]
library-scanning = Buscando juegos instalados
library-scanning-body = Consultando el catálogo y tus launchers.
library-empty-tag = [ Sin juegos ]
library-empty = No se encontraron juegos instalados
library-empty-body = Impulse busca en Steam, Epic, GOG, Ubisoft, Xbox, Rockstar y EA los juegos para los que tiene trainers.
library-source-exe = EXE  { $file }
library-source-add = + Añadir .exe
library-source-change = Cambiar .exe
library-source-remove = Quitar .exe
library-source-trainer = Cambiar trainer...
library-source-own-trainer = Su propio trainer
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Añadir un juego
picker-owned = ¿Cuál de estos juegos quieres añadir?
picker-unowned = Sin coincidencias en el catálogo: busca por nombre
picker-in-library = { $store }  En biblioteca
picker-prompt = Selecciona el archivo .exe del juego
picker-trainer-title = Elegir un trainer
picker-trainer = Primero sus otras tiendas, luego por nombre: un trainer de otra versión puede no encajar
picker-in-use = En uso
picker-find-title = Buscar un juego
picker-find = Todos los trainers por nombre · ↑ ↓ para elegir, Enter para abrir

## Cheats

cheats-failed-tag = [ Sin datos ]
cheats-failed = Lista de mods no disponible
cheats-failed-body = No se pudo descargar: { $why }. Impulse volverá a intentarlo cuando abras el juego.
cheats-filter = filtrar mods
cheats-pinned = Fijados
cheats-kept = La lista se guarda en el disco con la primera descarga.
cheats-notes = Leer antes de jugar
cheats-no-trainer-tag = [ Sin trainer ]
cheats-no-trainer = Aún no hay trainer para { $game }
cheats-no-trainer-body = Aún no hay trainer para este juego. Impulse te lo indicará en la biblioteca en cuanto salga uno.
cheats-other-store = Aún no hay ninguno para esta tienda, pero la versión de { $store } sí tiene. Las versiones pueden variar entre tiendas, así que puede que no encaje con la tuya.
cheats-use-trainer = Usar el trainer de { $store }
cheats-other-trainer = Otro trainer...
cheats-not-installed = No instalado · añade el juego para usar sus mods
cheats-loading-tag = [ Cargando ]
cheats-loading = Cargando mods
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } mod
   *[other] { $shown } mods
}
cheats-no-match = Ningún mod coincide con el filtro
cheats-updated = Juego actualizado
cheats-updated-body = El trainer aún no es compatible con esta versión del juego. Puede que algunos mods no funcionen hasta que se actualice el trainer.
cheats-set = Fijar
cheats-set-done = OK
cheats-execute = Activar
cheats-execute-done = Hecho
cheats-save = Guardar
# Optional selector: $count
cheats-saved = { $count ->
    [one] Guardado { $saved }
   *[other] Guardados { $saved }
}
cheats-save-tip = Los mods que dejes activos al cerrar la sesión se reactivan en la siguiente.
cheats-reset = Reset
cheats-no-collections = Sin colecciones
cheats-collect-tip = Guarda los mods activos en una colección.
cheats-edit = Editar
cheats-delete = Eliminar
cheats-name-field = nombre
cheats-cancel = Cancelar
cheats-name = Nombre
cheats-icon = Icono
# Optional selector: $count
cheats-collection-mods = { $count ->
    [one] { $mods } mod
   *[other] { $mods } mods
}
cheats-edit-collection = Editar colección
cheats-new-collection = Nueva colección
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Pulsa teclas
hotkeys-off = Off
hotkeys-in-game = En juego
hotkeys-global = Global
hotkeys-enabled = Atajos
hotkeys-enabled-hint = atajos del trainer durante la sesión
hotkeys-works-in = Alcance
hotkeys-works-in-hint = en juego: solo con el juego en primer plano
hotkeys-bind-hint = Esc cancelar · Bksp restaurar · Del quitar
hotkeys-clash = { $keys } ya está en uso en { $name }
hotkeys-clash-overlay = { $keys } está reservado para el overlay
hotkeys-keep = Mantener ambos
hotkeys-rebind = Reasignar
hotkeys-shared-tip = otro mod tiene también este atajo: se activan los dos

## Trainer

trainer-none = Sin trainer
trainer-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mods
}
trainer-from = Trainer de { $store }
trainer-version = v{ $version }
trainer-version-unknown = Versión desconocida
trainer-not-installed = No instalado
trainer-update-pending = Actualización pendiente
trainer-sessions = { $count ->
    [one] { $count } sesión
   *[other] { $count } sesiones
}
trainer-played-min = { $count } min de juego
# Optional selector: $count
trainer-played-hours = { $hours } h de juego

## Run

run-no-cheats = aún no se ha cargado la lista de mods
run-preparing = Preparando el trainer
run-launching = Iniciando el juego
run-waiting = A la espera del juego
run-attaching = Cargando el trainer
run-stopping = Parando el trainer
run-stop = Parar
run-launch = Jugar + trainer
run-enter = Enter
run-session = Sesión
run-last-session = Última sesión
run-active = Activos
run-hotkeys = Atajos
run-idle = Trainer inactivo · inicia el juego para usar los mods
run-unconfirmed-title = Juego actualizado
run-unconfirmed-body = El trainer aún no es compatible con esta versión del juego. Puede que algunos mods no funcionen hasta que se actualice el trainer. ¿Jugar de todos modos?
run-unconfirmed-skip = Jugar siempre
run-ask-cancel = Cancelar
run-unconfirmed-play = Jugar igualmente
run-unconfirmed-ask = Avisar si el juego se actualiza
run-unconfirmed-ask-hint = preguntar antes de jugar si la versión del juego es más nueva que la que admite el trainer
run-outside-title = Inicia el juego tú
run-outside-body = Este trainer solo se conecta a un juego iniciado fuera de Impulse, y el juego no está abierto. Inícialo, espera a que cargue y pulsa Jugar + trainer.
run-outside-start = Iniciar juego
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Falló el teletransporte: { $why }
map-failed-tag = [ Sin mapa ]
map-failed = El mapa no está disponible
map-failed-body = No se pudo cargar: { $why }.
map-title = Mapa
map-none = No hay mapa interactivo para este juego
map-link = Vincular mapa
map-unlink = Desvincular mapa
map-link-title = Vincular un mapa
map-link-caption = ¿Cuál es el mapa de este juego?
map-link-empty = No hay mapas para ese nombre.
map-refresh = Actualizar
map-loading-tag = [ Cargando ]
map-loading = Cargando el mapa
map-loading-body = La primera vez que abres el mapa, sus marcadores y su fondo se guardan en el disco.
map-search = buscar por lugar, grupo o palabra
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = El mapa aún está en desarrollo: puede que falten marcadores o que cambien de sitio.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Encontrado
map-found-count = Encontrados
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = Ya lo encontré
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = Pendientes
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Teletransportar
# map-teleportable-only = Teleportable only
map-teleport-here = Teletransportar aquí
map-teleport-height = Altura del teletransporte
map-teleport-height-hint = Se suma a la altura del teletransporte a los marcadores y puntos del mapa, en unidades del juego
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Confirmar
map-delete = Eliminar
# outdated, English now: Add my pin here
map-add-pin = Añadir marcador
map-my-pin = Mi marcador
map-my-pins = Mis marcadores
# Optional selector: $count
map-pin-name = Mi marcador { $number }
map-name-field = nombre del marcador
map-note-field = nota
map-no-pins = Haz clic derecho en el mapa para añadir un marcador.
map-regions = Regiones
map-layer-regions = Regiones
# Optional selector: $count
map-places = { $count ->
    [one] { $places } lugar
   *[other] { $places } lugares
}
map-no-matches = Sin resultados. Prueba con un grupo o una palabra más corta.
# map-show-more = Show { $count } more
map-nearby = Cercanos
map-copy = Copiar
map-copied = Copiado
map-hide-group = Ocultar { $group } en el mapa
map-pin-hide = Ocultar este marcador
map-pin-unhide = Mostrar este marcador
map-pin-move = Mover
map-add-media = Añadir multimedia
map-hidden-pins = Marcadores ocultos
map-pin-drag = Alt + arrastrar lo mueve
map-video = Video
map-photo = Foto
map-layer-labels = Nombres de lugares
map-layer-clusters = Agrupar por cercanía
map-layer-mini-clusters = También en el minimapa
map-layer-rises = Alturas cercanas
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
overlay-dock-map = Mapa
overlay-dock-session = Sesión
overlay-dock-minimap = Minimapa
overlay-minimap-tag = [ Minimapa ]
overlay-no-live-map = Sin seguimiento
overlay-no-live-map-hint = El minimapa sigue al jugador si el juego tiene mapa y el trainer activo puede detectar su posición.
overlay-mode = Modo
overlay-mode-hint = en juego, la superposición se dibuja dentro de la imagen del juego si el juego lo permite, y el juego conserva el foco
overlay-mode-over = Sobre el juego
overlay-mode-in-game = En juego
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = Atajo
overlay-hotkey-hint = combina una tecla con uno o más modificadores; elige un atajo que no usen otras apps o mods; solo funciona con el juego en primer plano
overlay-minimap-hotkey = Ver minimapa
overlay-minimap-hotkey-hint = muestra u oculta el minimapa; solo funciona con el juego en primer plano
overlay-zoom-in-hotkey = Acercar minimapa
overlay-zoom-in-hotkey-hint = acerca el minimapa; solo funciona con el juego en primer plano
overlay-zoom-out-hotkey = Alejar minimapa
overlay-zoom-out-hotkey-hint = aleja el minimapa; solo funciona con el juego en primer plano
overlay-exclusive-title = Pantalla completa exclusiva
overlay-exclusive-body = En pantalla completa exclusiva, el overlay puede no aparecer y el juego puede minimizarse. El overlay funciona mejor en modo ventana sin bordes. Puedes activarlo en los ajustes de video del juego.
overlay-exclusive-chip = Pantalla completa exclusiva: usa ventana sin bordes
overlay-exclusive-skip = No volver a mostrar
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = preguntar cuando el overlay se abre sobre un juego en pantalla completa exclusiva.

## Settings

settings = Ajustes
settings-appearance = Apariencia
settings-overlay = Overlay
settings-hotkeys = Atajos
settings-app = App
settings-resources = Recursos
settings-plugins = Plugins
settings-about = Info
accent = Color
accent-hint = se usa solo para indicar que el trainer está activo
sidebar = Barra lateral
sidebar-hint = qué se muestra junto al nombre de cada juego
sidebar-number = Número
sidebar-thumbnail = Miniatura
panels = Paneles
panels-hint = coloca el mapa y la sesión encima de los mods o al lado
panels-top = Arriba
panels-side = Al lado
# banner = Game banner
# banner-hint = The game's art behind its title
language = Idioma
language-hint = el idioma de la interfaz de Impulse
language-system = Sistema
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = Cerrar sin salir
close-to-tray-hint = al cerrar la ventana, Impulse se queda en la bandeja del sistema; usa ese icono para salir
hide-from-capture = Ocultar en capturas
hide-from-capture-hint = las capturas de pantalla, grabaciones y streams no muestran la ventana de Impulse
hide-from-capture-inside = el overlay dentro del juego forma parte de la imagen del juego: solo se oculta la ventana de Impulse, no lo que dibuja dentro del juego
folder-path = ruta de la carpeta
folder-select = Selecciona la carpeta
# folder-choices = Found folders
settings-sounds = Sonidos
sounds-toggle-on = Activado
sounds-toggle-on-hint = un tono ascendente al activar un mod
sounds-toggle-off = Desactivado
sounds-toggle-off-hint = un tono descendente al desactivar un mod
sounds-slider = Deslizadores
sounds-slider-hint = un tic por cada cambio de valor al arrastrar el control
sounds-number = Números
sounds-number-hint = un tic cuando cambia un valor
sounds-button = Botones
sounds-button-hint = un clic al activar un mod con botón
sounds-selection = Opciones
sounds-selection-hint = un tono al elegir otra opción
sounds-listen = Escuchar
sounds-choose = Elegir otro sonido (WAV)
sounds-reset = Restaurar el sonido original
sounds-refused = no es un archivo WAV o pesa más de 1 MB
sounds-prompt = Elegir un archivo WAV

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

remote = Panel remoto
remote-open = Panel remoto: controlar Impulse desde un teléfono
remote-switch = Acceso móvil
remote-hint = controla Impulse desde un teléfono conectado a esta red
remote-address = Dirección
remote-address-hint = escanea el QR con la cámara del teléfono para vincularlo. El código es de un solo uso y cambia cada cinco minutos
remote-failed = no hay una dirección de red disponible para el panel remoto
remote-devices = Dispositivos
remote-devices-hint = teléfonos y navegadores vinculados. Si quitas uno, se desconecta al instante
remote-no-devices = aún no hay dispositivos
remote-device = dispositivo { $number }
remote-unknown-device = Navegador
remote-revoke = Quitar
remote-trust = HTTP sin cifrar: cualquiera en esta red puede ver el tráfico. Usa el panel solo en redes de confianza.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Si el teléfono no se conecta
remote-tip-network = Conecta el teléfono a la misma red que este PC, sin datos móviles, Wi-Fi de invitados ni VPN.
remote-tip-firewall = El Firewall de Windows puede bloquear Impulse sin avisar, sobre todo en redes públicas. Configura la red como privada o permite el acceso a Impulse en Seguridad de Windows > Firewall y protección de red > Permitir una aplicación a través del firewall.
remote-tip-isolation = Algunos routers impiden que los dispositivos de la Wi-Fi se comuniquen (aislamiento de AP o de clientes). Desactiva esa opción o prueba con otra red.
remote-note-changed = La lista cambió: inténtalo de nuevo.
remote-note-not-live = Inicia el juego primero.
remote-note-busy = Hay otra sesión en marcha o el trainer aún no está listo.
remote-note-nothing-on = Activa algún mod primero.
remote-note-name = Ponle un nombre a la colección.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Instalar
plugins-install-hint = elige una carpeta o un .zip que contenga un manifest.json. Revisa los permisos antes de instalar.
plugins-folder = Carpeta
plugins-zip = ZIP
plugins-pick-folder = Selecciona la carpeta del plugin
plugins-pick-zip = Selecciona el .zip del plugin
plugins-none = ningún plugin instalado
plugins-approve-title = ¿Instalar { $name } { $version }?
plugins-replaces = reemplaza la versión { $version }
plugins-hosts = Descarga de
plugins-links = Enlaces a
plugins-no-hosts = ninguno
plugins-new = Nuevo
plugins-sandbox = El sandbox limita el acceso a los sitios de la lista. Instala solo plugins de confianza.
plugins-approve = Aprobar
plugins-cancel = Cancelar
plugins-version = versión { $version } · ocupa { $size }
plugins-remove = Quitar
plugins-value = valor

## Resources

media-pictures = Imágenes
media-pictures-hint = imágenes de juegos y de marcadores
media-tiles = Fondos de mapa
media-tiles-hint = imágenes que forman el fondo de los mapas que has abierto
media-videos = Videos
media-videos-hint = videos de los marcadores
resources-reading = Calculando espacio...
resources-in-use = En uso
resources-in-use-hint = todo lo que Impulse guarda en este PC
resources-clear = Vaciar
resources-on-restart = Al reiniciar
resources-clears-on-restart = Se vacía al reiniciar
resources-clear-caches = Vaciar cachés
resources-clear-caches-hint = no borra los datos de la lista de abajo
resources-clear-all = Vaciar todo
resources-limit = Límite multimedia
resources-limit-hint = al superarlo, se borra lo que lleva más tiempo sin usarse
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-none = Sin límite
resources-kept = Se conserva
resources-progress = Progreso del mapa
resources-progress-hint = tus marcadores y los que has marcado como encontrados
resources-hotkeys = Atajos
resources-hotkeys-hint = las combinaciones de teclas que has asignado
resources-logs = Logs
resources-logs-hint = hasta dos archivos, disponibles en el panel Log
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
log-filter = filtrar el log
log-follow = Seguir
log-copy-all = Copiar todo
log-copy = Copiar { $count }
log-copied = Copiado
log-clear = Vaciar
log-folder = Carpeta
log-detail-empty = Haz clic en una fila para leer y seleccionar el texto completo

## About

about-version = Versión { $version }
about-tagline = Gratis y de código abierto
about-intro = Impulse lo desarrolla una sola persona en su tiempo libre. Es gratis y de código abierto. Una estrella, un reporte de error o un café lo mantienen vivo.
about-github = GitHub
about-github-hint = lee el código, sigue las versiones y deja una estrella para que más gente lo encuentre.
about-star = Estrella
about-discord = Discord
about-discord-hint = haz una pregunta, pide un juego o una función y charla con otros usuarios.
about-join = Unirse
about-bug = ¿Encontraste un error?
about-bug-hint = abre un issue con lo que pasó y lo que esperabas. El Log de la barra de estado ayuda.
about-report = Reportar
about-support = Apoyar Impulse
about-support-hint = es gratis y de código abierto; un café paga el tiempo que lleva cada actualización.
about-coffee = Invitar un café
about-contact = Contacto
about-contact-hint = para cualquier otra cosa o algo privado: { $address }
about-email = Correo
alpha = Alpha
plugins-alpha-hint = los plugins son experimentales. El formato puede cambiar y un plugin puede dejar de funcionar tras una actualización.
remote-copy = copiar la dirección

## Updates

update-title = Actualizaciones
update-state-idle = versión { $version }
update-state-current = tienes la última versión, { $version }
update-state-skipped = la versión { $version } está omitida: Comprobar la ofrece de nuevo
update-state-checking = buscando actualizaciones...
update-state-available = la versión { $version } está disponible
update-state-downloading = descargando la { $version }...
update-state-ready = la { $version } está lista: reinicia Impulse para instalarla
update-check-failed = no se pudo conectar con la lista de versiones
update-install-failed = no se pudo instalar la actualización
update-check = Comprobar
update-changelog = Cambios
update-channel = Canal de actualización
update-channel-hint = las versiones previas llegan antes y pueden ser inestables; volver a estable nunca instala una versión anterior
update-channel-stable = Estable
update-channel-pre = Versión previa
update-auto = Buscar actualizaciones
update-auto-hint = al iniciar y cada pocas horas; solo se pide la lista de versiones, no se envía nada sobre ti
update-title-available = Actualización disponible
update-title-new = Novedades de la { $version }
update-from-to = de la { $current } a la { $latest }
update-later = Más tarde
update-skip = Omitir esta versión
update-restart = Reiniciar ahora
update-close = Cerrar
update-busy = hay un trainer en marcha: la actualización se instala al cerrar Impulse
update-no-notes = sin notas de la versión
update-chip-available = Actualizar { $version }
update-chip-downloading = Descargando...
update-chip-ready = Reiniciar para actualizar
update-changelog-hint = qué cambió en cada versión
update-open = Abrir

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

wand-store-maps = Mapas
wand-store-maps-hint = marcadores, regiones e iconos
wand-store-catalog = Catálogo
wand-store-catalog-hint = los juegos y el nombre de tu cuenta
wand-store-trainers = Trainers
wand-store-trainers-hint = listas de mods
wand-store-trainer-files = Archivos de trainer
wand-store-trainer-files-hint = DLL de los trainers descargadas del CDN
wand-store-browser = Navegador
wand-store-browser-hint = caché de WebView2
wand-folder = Carpeta de Wand
wand-folder-hint = de aquí se cargan los archivos de los trainers
wand-folder-empty = esta carpeta no contiene trainers de Wand
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = falta indicar la carpeta de Wand
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Mods de desafío
wand-category-enemies = Enemigos
wand-category-game = Juego
wand-category-inventory = Inventario
wand-category-physics = Física
wand-category-player = Jugador
wand-category-stats = Stats
wand-category-teleport = Teletransporte
wand-category-vehicles = Vehículos
wand-category-weapons = Armas
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = no hay una sesión abierta en Wand: abre la app e inicia sesión
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand no está configurado en este PC: instálalo, ábrelo e inicia sesión
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = la prueba de conexión con Wand también falló. Revisa tu conexión y la configuración de la VPN o del proxy
wand-probe-ok = la prueba de conexión con Wand funcionó, pero la solicitud a la API falló por un motivo desconocido
wand-proxy-missing = la carpeta de Wand no tiene GameLauncher.exe, actualiza Wand o indica su carpeta actual
wand-proxy-failed = no se pudo preparar el juego para iniciarlo sin su anticheat
wand-proxy-restart = el anticheat del juego está en ejecución: cierra el juego e inícialo con el trainer
wand-service-silent = el servicio de Wand no respondió, actualiza Wand o indica su carpeta actual
wand-activate-unsupported = este trainer necesita la forma de carga propia de Wand, que aún no es compatible
wand-trainer-file-missing = archivo del trainer no encontrado (404): abre el juego de nuevo o ejecuta el trainer una vez en Wand

## Panel

panel-brand = Impulse · Remoto
panel-no-game = Ningún juego abierto
panel-dock-no-run = Sin sesión
panel-drawer-close = Cerrar
panel-search-clear = Borrar la búsqueda
panel-link-open = En línea
panel-link-connecting = Conectando
panel-link-lost = Sin conexión
panel-connection-title = Conexión
panel-connection-close = Cerrar el panel de conexión
panel-connection-pairing = Para vincular otro dispositivo, abre el panel remoto con el botón del teléfono en la barra de título de Impulse y escanea el QR desde ese dispositivo.
panel-connection-follows = Este panel usa el mismo idioma y color que Impulse.
panel-placeholder-refused = No se pudo vincular el dispositivo
panel-placeholder-refused-body = El código ya se usó, caducó o hubo demasiados intentos. Vuelve a escanear el QR en Impulse.
panel-placeholder-outdated = Recarga la página
panel-placeholder-outdated-body = Impulse se actualizó y el panel aún tiene la versión anterior.
panel-placeholder-reload = Recargar
panel-placeholder-offline = Sin conexión
panel-placeholder-offline-body = Abre Impulse en tu PC y pulsa el botón del teléfono en la barra de título. Activa el acceso móvil y escanea el QR. Este dispositivo y el PC deben estar en la misma red.
panel-placeholder-connecting = Conectando con Impulse
panel-placeholder-pick = Elige un juego
panel-placeholder-pick-body = No hay ningún juego abierto. Abre la biblioteca y elige uno.
panel-placeholder-browse = Abrir la biblioteca
panel-library-title = Biblioteca
panel-library-close = Cerrar la biblioteca
panel-library-count = { $count ->
    [one] { $count } juego
   *[other] { $count } juegos
}
panel-library-search = Buscar juegos
panel-library-playing = En juego
panel-library-favorites = Favoritos
panel-library-all = Todos los juegos
panel-library-open = Abierto
panel-library-no-match = Ningún juego coincide con «{ $query }»
panel-library-empty = La biblioteca está vacía.
panel-game-start = Iniciar el juego y el trainer
panel-game-stop = Parar el trainer
panel-game-favorite = Añadir a favoritos
panel-game-unfavorite = Quitar de favoritos
panel-run-idle = Inactivo
panel-run-starting = Iniciando
panel-run-live = Trainer activo
panel-run-stopping = Parando
panel-run-failed = Error al iniciar
panel-sheet-none = Aún no hay trainer
panel-sheet-none-body = Aún no hay trainer para este juego. Impulse te lo indicará en la biblioteca en cuanto salga uno.
panel-sheet-pending = Cargando mods
panel-sheet-failed = Lista de mods no disponible
panel-sheet-search = Buscar mods
panel-sheet-start-first = Inicia el juego para usar los mods.
panel-sheet-no-match = Ningún mod coincide con «{ $query }»
panel-sheet-matches = { $count ->
    [one] { $count } resultado
   *[other] { $count } resultados
}
panel-sheet-end = Fin · { $count ->
    [one] { $count } mod
   *[other] { $count } mods
}
panel-section-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mods
}
panel-section-mods-on = { $count ->
    [one] { $count } mod
   *[other] { $count } mods
} · { $on }/{ $toggles } activos
panel-cheat-pin = Fijar { $name }
panel-cheat-unpin = Desfijar { $name }
panel-actions-reset = Reset
panel-actions-collect = Colección
panel-actions-forget = Eliminar la colección { $name }
panel-collect-title = Nueva colección
panel-collect-tip = Guarda los mods activos en una colección.
panel-collect-name = Nombre
panel-collect-cancel = Cancelar
panel-collect-save = Guardar
panel-collect-close = Cerrar
panel-control-press = Activar
panel-control-apply = Aplicar
panel-control-value = { $name }: valor
panel-control-decrease = Reducir { $name }
panel-control-increase = Aumentar { $name }
panel-control-no-options = Sin opciones
