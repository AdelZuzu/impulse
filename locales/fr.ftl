## Shared

off = Off
on = On
# decrease = Decrease
# increase = Increase
# reveal = Show password
# close = Close
# A number's marks: between thousands, before decimals.
number-group = { " " }
number-decimal = ,

## Tray: Windows menu words

tray-open = Ouvrir Impulse
tray-stop = Arrêter le trainer
tray-overlay = Overlay
tray-quit = Quitter

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = pas de connexion
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = déconnecté
failure-not-found = introuvable
failure-unsupported = pas encore pris en charge
failure-setup-needed = il manque un réglage : voir Paramètres > App
failure-game-not-found = le jeu est introuvable
failure-launch-failed = le launcher n'a pas pu lancer le jeu : voir le log
failure-not-started = le jeu ne s'est pas lancé à temps : vérifiez son launcher, puis réessayez
failure-not-running = le jeu n'a pas été lancé à temps : lancez-le vous-même, puis réessayez
failure-external-launch = ce trainer ne fonctionne qu'avec un jeu que vous lancez vous-même : lancez-le, puis appuyez sur Jouer + trainer
failure-game-exited = le jeu s'est fermé avant que le trainer n'y entre
failure-refused = refusé
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = la protection du jeu bloque les trainers
failure-needs-64 = le trainer demande la version 64 bits du jeu : lancez celle-ci
failure-needs-32 = le trainer demande la version 32 bits du jeu : lancez celle-ci
failure-load-failed = le trainer n'a pas pu être chargé dans le jeu : voir le log
failure-trainer-failed = le trainer n'a pas démarré dans le jeu : voir le log
failure-restart = le jeu est déjà lancé : fermez-le, puis lancez-le d'ici
failure-internal = erreur inattendue : voir le log
failure-place = { $why } : voir Paramètres > App

## Page

catalog-failed-tag = [ Indispo ]
catalog-failed = Catalogue indisponible
catalog-failed-body = Téléchargement impossible : { $why }. Impulse réessaiera au prochain démarrage.
library-filter = filtrer
picker-filter = nom du jeu
# Optional selector: $count
page-search = { $count ->
    [one] rechercher parmi { $trainers } trainer
   *[other] rechercher parmi { $trainers } trainers
}
page-search-none = rechercher un trainer
page-search-key = Ctrl K
page-add-game = Ajouter un jeu
page-get-on = Obtenir sur { $store }
page-add-manually = Ajouter le jeu manuellement...
page-signed-out = Non connecté
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Overlay
page-star = Favori
page-folder = Ouvrir le dossier du jeu
page-launcher = Ouvrir dans { $launcher }
page-source = Options du jeu
page-overlay-default = Overlay : comme dans les paramètres
page-overlay-in-game = Overlay : intégré
page-overlay-over = Overlay : par-dessus
# page-overlay-off = Overlay: off
page-custom = Perso
page-live = Actif
page-active = { $active ->
    [one] { $active }/{ $total } actif
   *[other] { $active }/{ $total } actifs
}
page-idle = Inactif
page-log = Log
page-binding = Tapez le raccourci · Esc annuler · Bksp rétablir
page-binding-unbind = Tapez le raccourci · Esc annuler · Bksp rétablir · Del effacer
page-hotkeys-on = Raccourcis on
page-hotkeys-off = Raccourcis off
disclaimer-title = Avant de commencer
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
disclaimer-accept = J'accepte
disclaimer-exit = Quitter
signed-out-title = Connexion impossible
signed-out-body = Impulse n'a pas pu se connecter à { $sources }. Vérifiez que l'appli est installée sur ce PC, que vous êtes connecté à votre compte et que vous avez accès à Internet, puis réessayez. Les trainers ne seront disponibles qu'une fois la connexion rétablie.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Réessayer
signed-out-why = Raison : { $why }
signed-out-trying = Connexion…
signed-out-close = Fermer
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

library-favorites = Favoris
library-games = Jeux
library-no-match = Aucun résultat
library-add = + Jeu
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = Actif
library-scanning-tag = [ Analyse ]
library-scanning = Recherche des jeux installés
library-scanning-body = Impulse compare le catalogue aux jeux installés via vos lanceurs.
library-empty-tag = [ Aucun jeu ]
library-empty = Aucun jeu installé détecté
library-empty-body = Impulse cherche les jeux pour lesquels un trainer est disponible parmi ceux installés via Steam, Epic, GOG, Ubisoft, Xbox, Rockstar ou EA.
library-source-exe = EXE  { $file }
library-source-add = + .exe
library-source-change = Changer .exe
library-source-remove = Retirer .exe
library-source-trainer = Changer de trainer...
library-source-own-trainer = Son propre trainer
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Ajouter un jeu
picker-owned = Plusieurs jeux correspondent : lequel ?
picker-unowned = Jeu non identifié : recherchez-le par nom
picker-in-library = { $store }  En bibliothèque
picker-prompt = Choisir le fichier .exe du jeu
picker-trainer-title = Choisir un trainer
picker-trainer = Ses autres boutiques d'abord, puis par nom : un trainer d'une autre version peut ne pas convenir
picker-in-use = Utilisé
picker-find-title = Trouver un jeu
picker-find = Tous les trainers par nom · ↑ ↓ pour choisir, Entrée pour ouvrir

## Cheats

cheats-failed-tag = [ Sans données ]
cheats-failed = Liste des mods indisponible
cheats-failed-body = Téléchargement impossible : { $why }. Impulse réessaiera la prochaine fois que vous ouvrirez ce jeu.
cheats-filter = filtrer les mods
cheats-pinned = Épinglés
cheats-kept = Une fois téléchargée, la liste reste sur votre PC.
cheats-notes = À lire avant de jouer
cheats-no-trainer-tag = [ Aucun trainer ]
cheats-no-trainer = Pas encore de trainer pour { $game }
cheats-no-trainer-body = Dès qu'un trainer sortira pour ce jeu, Impulse l'indiquera dans votre bibliothèque.
cheats-other-store = Il n'y en a pas encore pour cette boutique, mais la version { $store } du jeu en a un. Les versions peuvent différer d'une boutique à l'autre, il se peut donc qu'il ne convienne pas à la vôtre.
cheats-use-trainer = Utiliser le trainer { $store }
cheats-other-trainer = Autre trainer...
cheats-not-installed = Non installé · ajoutez le jeu pour utiliser ses mods
cheats-loading-tag = [ Chargement ]
cheats-loading = Chargement des mods
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } mod
   *[other] { $shown } mods
}
cheats-no-match = Aucun mod trouvé
cheats-updated = Jeu mis à jour
cheats-updated-body = Le jeu est plus récent que le trainer. Certains mods risquent de ne pas fonctionner tant que le trainer n'aura pas été mis à jour.
cheats-set = OK
cheats-set-done = OK
cheats-execute = Lancer
cheats-execute-done = Fait
cheats-save = Garder
# Optional selector: $count
cheats-saved = { $count ->
    [one] { $saved } gardé
   *[other] { $saved } gardés
}
cheats-save-tip = Les mods encore actifs en fin de session se réactivent à la suivante.
cheats-reset = Reset
cheats-no-collections = Aucune collection
cheats-collect-tip = Enregistre les mods actifs dans une collection.
cheats-edit = Modifier
cheats-delete = Supprimer
cheats-name-field = nom
cheats-cancel = Annuler
cheats-name = Nom
cheats-icon = Icône
# Optional selector: $count
cheats-collection-mods = { $count ->
    [one] { $mods } mod
   *[other] { $mods } mods
}
cheats-edit-collection = Modifier la collection
cheats-new-collection = Nouvelle collection
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Appuyez
hotkeys-off = Off
hotkeys-in-game = En jeu
hotkeys-global = Global
hotkeys-enabled = Raccourcis
hotkeys-enabled-hint = active les raccourcis du trainer pendant la session
hotkeys-works-in = Contexte
hotkeys-works-in-hint = en jeu : uniquement quand le jeu est au premier plan
hotkeys-bind-hint = Esc annuler · Bksp rétablir · Del effacer
hotkeys-clash = { $keys } est déjà utilisé par { $name }
hotkeys-clash-overlay = { $keys } est réservé à l'overlay
hotkeys-keep = Garder les deux
hotkeys-rebind = Réassigner
hotkeys-shared-tip = un autre mod a aussi ce raccourci : les deux se déclenchent

## Trainer

trainer-none = Aucun trainer
trainer-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mods
}
trainer-from = Trainer { $store }
trainer-version = v{ $version }
trainer-version-unknown = Version inconnue
trainer-not-installed = Non installé
trainer-update-pending = MAJ en attente
trainer-sessions = { $count ->
    [one] { $count } session
   *[other] { $count } sessions
}
trainer-played-min = { $count } min de jeu
# Optional selector: $count
trainer-played-hours = { $hours } h de jeu

## Run

run-no-cheats = la liste des mods n'est pas chargée
run-preparing = Préparation du trainer
run-launching = Lancement du jeu
run-waiting = Attente du jeu
run-attaching = Chargement du trainer
run-stopping = Arrêt du trainer
run-stop = Stop
run-launch = Jouer + trainer
run-enter = Entrée
run-session = Session
run-last-session = Dernière session
run-active = Actifs
run-hotkeys = Raccourcis
run-idle = Lancez le jeu pour utiliser les mods
run-unconfirmed-title = Jeu mis à jour
run-unconfirmed-body = Le jeu est plus récent que le trainer. Certains mods risquent de ne pas fonctionner tant que le trainer n'aura pas été mis à jour. Jouer quand même ?
run-unconfirmed-skip = Toujours jouer
run-ask-cancel = Annuler
run-unconfirmed-play = Jouer quand même
run-unconfirmed-ask = Demander après une mise à jour
run-unconfirmed-ask-hint = demander avant de lancer quand le jeu est plus récent que la version prise en charge par le trainer
run-outside-title = Lancez le jeu vous-même
run-outside-body = Ce trainer ne s'attache qu'à un jeu lancé en dehors d'Impulse, et le jeu n'est pas lancé. Lancez-le, attendez qu'il charge, puis appuyez sur Jouer + trainer.
run-outside-start = Lancer le jeu
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Téléportation impossible : { $why }
map-failed-tag = [ Pas de carte ]
map-failed = Carte indisponible
map-failed-body = Chargement impossible : { $why }.
map-title = Carte
map-none = Pas de carte interactive pour ce jeu
map-link = Lier une carte
map-unlink = Dissocier la carte
map-link-title = Lier une carte
map-link-caption = Quel titre correspond à ce jeu ?
map-link-empty = Aucune carte trouvée pour ce titre.
map-refresh = Actualiser
map-loading-tag = [ Chargement ]
map-loading = Chargement de la carte
map-loading-body = Au premier chargement, le fond de carte et les repères sont enregistrés sur votre PC.
map-search = rechercher un lieu, un groupe ou un mot-clé
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = Carte en cours de création : certains repères peuvent manquer ou changer de place.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Trouvé
map-found-count = Trouvés
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = Je l'ai trouvé
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = À trouver
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Téléporter
# map-teleportable-only = Teleportable only
map-teleport-here = Téléporter ici
map-teleport-height = Hauteur de téléportation
map-teleport-height-hint = S'ajoute à la hauteur d'une téléportation vers les repères et points de la carte, en unités du jeu
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Confirmer
map-delete = Supprimer
# outdated, English now: Add my pin here
map-add-pin = Nouveau repère
map-my-pin = Mon repère
map-my-pins = Mes repères
# Optional selector: $count
map-pin-name = Mon repère { $number }
map-name-field = nom du repère
map-note-field = note
map-no-pins = Clic droit sur la carte pour en ajouter.
map-regions = Régions
map-layer-regions = Régions
# Optional selector: $count
map-places = { $count ->
    [one] { $places } lieu
   *[other] { $places } lieux
}
map-no-matches = Aucun résultat. Essayez un groupe ou un mot plus court.
# map-show-more = Show { $count } more
map-nearby = À proximité
map-copy = Copier
map-copied = Copié
map-hide-group = Masquer { $group } sur la carte
map-pin-hide = Masquer ce repère
map-pin-unhide = Afficher ce repère
map-pin-move = Déplacer
map-add-media = Ajouter des médias
map-hidden-pins = Repères masqués
map-pin-drag = Alt + glisser le déplace
map-video = Vidéo
map-photo = Photo
map-layer-labels = Noms des lieux
map-layer-clusters = Regrouper les repères
map-layer-mini-clusters = Aussi sur la minicarte
map-layer-rises = Hauteurs à proximité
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
overlay-dock-map = Carte
overlay-dock-session = Session
overlay-dock-minimap = Minicarte
overlay-minimap-tag = [ Minicarte ]
overlay-no-live-map = Suivi inactif
overlay-no-live-map-hint = Pour que la minicarte suive votre position, le jeu doit avoir une carte et le trainer actif doit pouvoir vous localiser.
overlay-mode = Mode
overlay-mode-hint = intégré, l'overlay est dessiné dans l'image du jeu si le jeu le permet, et le jeu garde le focus
overlay-mode-over = Par-dessus
overlay-mode-in-game = Intégré
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = Raccourci
overlay-hotkey-hint = combinez des touches comme Ctrl ou Maj avec une autre touche. Évitez les raccourcis déjà utilisés par vos applis ou vos mods. Actif uniquement quand le jeu est au premier plan
overlay-minimap-hotkey = Raccourci minicarte
overlay-minimap-hotkey-hint = affiche ou masque la minicarte, uniquement quand le jeu est au premier plan
overlay-zoom-in-hotkey = Zoom + minicarte
overlay-zoom-in-hotkey-hint = zoome sur la minicarte, uniquement quand le jeu est au premier plan
overlay-zoom-out-hotkey = Zoom − minicarte
overlay-zoom-out-hotkey-hint = élargit la vue sur la minicarte, uniquement quand le jeu est au premier plan
overlay-exclusive-title = Plein écran exclusif
overlay-exclusive-body = En plein écran exclusif, l'overlay risque de ne pas s'afficher et la fenêtre du jeu peut se réduire. Pour éviter ça, choisissez le mode « Fenêtré sans bordure » dans les réglages vidéo du jeu.
overlay-exclusive-chip = Plein écran exclusif : passez en fenêtré sans bordure
overlay-exclusive-skip = Ne plus afficher
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = demander quand l'overlay s'ouvre sur un jeu en plein écran exclusif

## Settings

settings = Paramètres
settings-appearance = Apparence
settings-overlay = Overlay
settings-hotkeys = Raccourcis
settings-app = App
settings-resources = Ressources
settings-plugins = Plugins
settings-about = À propos
accent = Couleur
accent-hint = met uniquement en évidence les éléments actifs
sidebar = Barre latérale
sidebar-hint = ce qui s'affiche devant le nom du jeu
sidebar-number = Numéro
sidebar-thumbnail = Vignette
panels = Panneaux
panels-hint = place la carte et la session au-dessus ou à côté des mods
panels-top = Haut
panels-side = Côté
# banner = Game banner
# banner-hint = The game's art behind its title
language = Langue
language-hint = la langue des textes d'Impulse
language-system = Système
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = Masquer en fermant
close-to-tray-hint = fermer la fenêtre masque Impulse. Pour quitter, passez par son icône dans la zone de notification
hide-from-capture = Exclure des captures
hide-from-capture-hint = Impulse n'apparaît ni dans les captures d'écran, ni dans les enregistrements, ni sur les streams
hide-from-capture-inside = l'overlay dans le jeu fait partie de l'image du jeu : seule la fenêtre d'Impulse est masquée, pas ce qu'Impulse dessine dans le jeu
folder-path = chemin du dossier
folder-select = Choisir le dossier
# folder-choices = Found folders
settings-sounds = Sons
sounds-toggle-on = Activation
sounds-toggle-on-hint = une note montante quand un mod s'active
sounds-toggle-off = Désactivation
sounds-toggle-off-hint = une note descendante quand un mod se désactive
sounds-slider = Curseurs
sounds-slider-hint = un clic à chaque cran quand vous déplacez le curseur
sounds-number = Valeurs
sounds-number-hint = un clic quand une valeur change
sounds-button = Boutons
sounds-button-hint = un clic quand vous lancez un mod à l'aide d'un bouton
sounds-selection = Choix
sounds-selection-hint = une note à chaque changement d'option
sounds-listen = Écouter
sounds-choose = Remplacer par un fichier WAV
sounds-reset = Rétablir le son par défaut
sounds-refused = fichier non WAV ou de plus de 1 Mo
sounds-prompt = Choisir un fichier WAV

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

remote = Télécommande
remote-open = Télécommande : pilotez Impulse depuis votre téléphone
remote-switch = Accès mobile
remote-hint = pilotez Impulse depuis un téléphone connecté à ce réseau
remote-address = Adresse
remote-address-hint = scannez le code QR avec votre téléphone. Ce code est à usage unique et change toutes les cinq minutes
remote-failed = aucune adresse réseau disponible
remote-devices = Appareils
remote-devices-hint = téléphones et navigateurs associés. Revocare l'accès -> Si vous retirez un accès, l'appareil se déconnecte aussitôt
remote-no-devices = aucun appareil pour l'instant
remote-device = appareil { $number }
remote-unknown-device = Navigateur
remote-revoke = Retirer l'accès
remote-trust = Connexion HTTP non chiffrée : n'importe qui sur ce réseau peut voir les échanges. N'utilisez cette option que sur un réseau de confiance.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Si le téléphone ne se connecte pas
remote-tip-network = Connectez votre téléphone au même réseau que ce PC, sans passer par les données mobiles, un Wi-Fi invité ni un VPN.
remote-tip-firewall = Le pare-feu Windows peut bloquer Impulse sans vous prévenir, surtout sur un réseau public. Passez le réseau en mode privé ou autorisez Impulse dans Sécurité Windows > Pare-feu et protection du réseau > Autoriser une application via le pare-feu.
remote-tip-isolation = Certains routeurs empêchent les appareils Wi-Fi de communiquer entre eux (isolation AP ou client). Désactivez cette option ou essayez un autre réseau.
remote-note-changed = La liste a changé. Réessayez.
remote-note-not-live = Lancez d'abord le jeu.
remote-note-busy = Une autre session est en cours ou le trainer n'est pas encore prêt.
remote-note-nothing-on = Activez d'abord des mods.
remote-note-name = Nommez d'abord la collection.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Installer
plugins-install-hint = choisissez un dossier ou un fichier .zip contenant manifest.json, puis validez les accès demandés
plugins-folder = Dossier
plugins-zip = ZIP
plugins-pick-folder = Choisir le dossier du plugin
plugins-pick-zip = Choisir le fichier .zip du plugin
plugins-none = aucun plugin installé
plugins-approve-title = Installer { $name } { $version } ?
plugins-replaces = remplace la version { $version }
plugins-hosts = Accès réseau
plugins-links = Liens externes
plugins-no-hosts = aucun
plugins-new = Nouveau
plugins-sandbox = Le plugin s'exécute dans un environnement isolé et ne peut se connecter qu'aux adresses indiquées. N'installez que des plugins de confiance.
plugins-approve = Approuver
plugins-cancel = Annuler
plugins-version = version { $version } · { $size } sur le disque
plugins-remove = Désinstaller
plugins-value = valeur

## Resources

media-pictures = Images
media-pictures-hint = visuels des jeux et photos des repères
media-tiles = Fonds de carte
media-tiles-hint = fonds des cartes consultées
media-videos = Vidéos
media-videos-hint = vidéos associées aux repères
resources-reading = Calcul en cours...
resources-in-use = Espace utilisé
resources-in-use-hint = tout ce qu'Impulse stocke sur ce PC
resources-clear = Vider
resources-on-restart = Au redémarrage
resources-clears-on-restart = Vidé au redémarrage
resources-clear-caches = Vider les caches
resources-clear-caches-hint = les données ci-dessous sont conservées
resources-clear-all = Tout vider
resources-limit = Limite des médias
resources-limit-hint = au-delà de cette limite, Impulse supprime d'abord les médias qui n'ont pas servi depuis le plus longtemps
resources-limit-500m = 500 Mo
resources-limit-1g = 1 Go
resources-limit-2g = 2 Go
resources-limit-5g = 5 Go
resources-limit-none = Aucune
resources-kept = Hors cache
resources-progress = Progression sur les cartes
resources-progress-hint = repères trouvés et repères ajoutés
resources-hotkeys = Raccourcis
resources-hotkeys-hint = les touches que vous avez attribuées
resources-logs = Logs
resources-logs-hint = deux fichiers maximum, consultables dans le log
resources-bytes = { $size } o
resources-kilobytes = { $size } Ko
resources-megabytes = { $size } Mo
resources-gigabytes = { $size } Go

## Log

log-title = Log
log-error = Erreur
log-warn = Avert.
log-info = Info
log-debug = Debug
log-filter = filtrer le log
log-follow = Suivre
log-copy-all = Tout copier
log-copy = Copier { $count }
log-copied = Copié
log-clear = Vider
log-folder = Dossier
log-detail-empty = Cliquez sur une ligne pour lire et sélectionner le texte complet

## About

about-version = Version { $version }
about-tagline = Gratuit et open source
about-intro = Impulse est développé par une seule personne sur son temps libre. Il est gratuit et open source. Une étoile, un rapport de bug ou un café suffisent à le faire vivre.
about-github = GitHub
about-github-hint = lisez le code, suivez les versions et laissez une étoile pour qu'on le trouve plus facilement
about-star = Étoile
about-discord = Discord
about-discord-hint = posez une question, demandez un jeu ou une fonction, discutez avec les autres utilisateurs
about-join = Rejoindre
about-bug = Un bug ?
about-bug-hint = ouvrez un ticket avec ce qui s'est passé et ce que vous attendiez. Le Log de la barre d'état aide
about-report = Signaler
about-support = Soutenir Impulse
about-support-hint = gratuit et open source : un café paie le temps passé sur chaque mise à jour
about-coffee = Un café
about-contact = Contact
about-contact-hint = pour tout le reste, ou pour un sujet privé : { $address }
about-email = E-mail
alpha = Alpha
plugins-alpha-hint = les plugins sont expérimentaux. Le format peut changer et un plugin peut cesser de fonctionner après une mise à jour.
remote-copy = copier l'adresse

## Updates

update-title = Mises à jour
update-state-idle = version { $version }
update-state-current = vous avez la dernière version, { $version }
update-state-skipped = la version { $version } est ignorée : Vérifier la propose de nouveau
update-state-checking = recherche de mises à jour...
update-state-available = la version { $version } est disponible
update-state-downloading = téléchargement de la { $version }...
update-state-ready = la { $version } est prête : redémarrez Impulse pour l'installer
update-check-failed = impossible de joindre la liste des versions
update-install-failed = la mise à jour n'a pas pu être installée
update-check = Vérifier
update-changelog = Historique
update-channel = Canal de mise à jour
update-channel-hint = les préversions arrivent plus tôt et peuvent être instables ; revenir au canal stable ne rétrograde jamais
update-channel-stable = Stable
update-channel-pre = Préversion
update-auto = Rechercher les mises à jour
update-auto-hint = au démarrage et toutes les quelques heures ; seule la liste des versions est demandée, rien sur vous n'est envoyé
update-title-available = Mise à jour disponible
update-title-new = Nouveautés de la { $version }
update-from-to = de la { $current } à la { $latest }
update-later = Plus tard
update-skip = Ignorer cette version
update-restart = Redémarrer
update-close = Fermer
update-busy = un trainer est en cours : la mise à jour s'installera quand vous quitterez Impulse
update-no-notes = pas de notes de version
update-chip-available = Mise à jour { $version }
update-chip-downloading = Téléchargement...
update-chip-ready = Redémarrer pour mettre à jour
update-changelog-hint = ce qui a changé dans chaque version
update-open = Ouvrir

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

wand-store-maps = Cartes
wand-store-maps-hint = repères, régions et icônes
wand-store-catalog = Catalogue
wand-store-catalog-hint = les jeux et le nom de votre compte
wand-store-trainers = Trainers
wand-store-trainers-hint = listes de mods
wand-store-trainer-files = DLL des trainers
wand-store-trainer-files-hint = DLL des trainers téléchargées depuis le CDN
wand-store-browser = Navigateur
wand-store-browser-hint = cache WebView2
wand-folder = Dossier Wand
wand-folder-hint = dossier qui contient les fichiers des trainers
wand-folder-empty = aucun fichier de trainer Wand dans ce dossier
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = aucun dossier Wand sélectionné
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Défis
wand-category-enemies = Ennemis
wand-category-game = Jeu
wand-category-inventory = Inventaire
wand-category-physics = Physique
wand-category-player = Joueur
wand-category-stats = Stats
wand-category-teleport = Téléportation
wand-category-vehicles = Véhicules
wand-category-weapons = Armes
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = vous n'êtes pas connecté à Wand. Ouvrez l'appli et connectez-vous
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand n'est pas configuré sur ce PC. Installez-le, ouvrez-le et connectez-vous
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = le test de connexion à Wand a également échoué. Vérifiez votre connexion et les réglages de votre VPN ou proxy
wand-probe-ok = le test de connexion à Wand a réussi, mais la requête à l’API a échoué pour une raison inconnue
wand-proxy-missing = le dossier de Wand ne contient pas GameLauncher.exe, mettez Wand à jour ou indiquez son dossier actuel
wand-proxy-failed = impossible de préparer le jeu pour qu'il démarre sans son anti-triche
wand-proxy-restart = l'anti-triche du jeu est actif : fermez le jeu et lancez-le avec le trainer
wand-service-silent = le service de Wand n'a pas répondu, mettez Wand à jour ou indiquez son dossier actuel
wand-activate-unsupported = ce trainer a besoin du mode de chargement propre à Wand, qui n'est pas encore pris en charge
wand-trainer-file-missing = fichier du trainer introuvable (404) : rouvrez le jeu ou lancez le trainer une fois dans Wand

## Panel

panel-brand = Impulse · Télécommande
panel-no-game = Aucun jeu ouvert
panel-dock-no-run = Aucune session
panel-drawer-close = Fermer
panel-search-clear = Effacer la recherche
panel-link-open = En ligne
panel-link-connecting = Connexion
panel-link-lost = Hors ligne
panel-connection-title = Connexion
panel-connection-close = Fermer le panneau de connexion
panel-connection-pairing = Pour associer un autre appareil, cliquez sur l'icône du téléphone dans la barre de titre d'Impulse, puis scannez le code QR avec cet appareil.
panel-connection-follows = La langue et la couleur sont les mêmes que dans Impulse.
panel-placeholder-refused = Échec de l'association
panel-placeholder-refused-body = Le code a déjà servi, a expiré ou a été bloqué après trop de tentatives. Scannez à nouveau le code QR dans Impulse.
panel-placeholder-outdated = Page à recharger
panel-placeholder-outdated-body = Impulse a été mis à jour. Rechargez cette page pour continuer.
panel-placeholder-reload = Recharger
panel-placeholder-offline = Hors ligne
panel-placeholder-offline-body = Ouvrez Impulse sur votre PC et cliquez sur l'icône du téléphone dans la barre de titre. Activez l'accès mobile, puis scannez le code QR. Les deux appareils doivent être sur le même réseau.
panel-placeholder-connecting = Connexion à Impulse
panel-placeholder-pick = Choisissez un jeu
panel-placeholder-pick-body = Choisissez un jeu dans la bibliothèque pour l'ouvrir ici.
panel-placeholder-browse = Ouvrir la bibliothèque
panel-library-title = Bibliothèque
panel-library-close = Fermer la bibliothèque
panel-library-count = { $count ->
    [one] { $count } jeu
   *[other] { $count } jeux
}
panel-library-search = Rechercher un jeu
panel-library-playing = Jeu en cours
panel-library-favorites = Favoris
panel-library-all = Tous les jeux
panel-library-open = Ouvert
panel-library-no-match = Aucun jeu ne correspond à « { $query } »
panel-library-empty = La bibliothèque est vide.
panel-game-start = Lancer le jeu et le trainer
panel-game-stop = Arrêter le trainer
panel-game-favorite = Ajouter aux favoris
panel-game-unfavorite = Retirer des favoris
panel-run-idle = Inactif
panel-run-starting = Lancement
panel-run-live = Trainer actif
panel-run-stopping = Arrêt
panel-run-failed = Échec du lancement
panel-sheet-none = Pas encore de trainer
panel-sheet-none-body = Dès qu'un trainer sortira pour ce jeu, Impulse l'indiquera dans votre bibliothèque.
panel-sheet-pending = Chargement des mods
panel-sheet-failed = Liste des mods indisponible
panel-sheet-search = Rechercher un mod
panel-sheet-start-first = Lancez le jeu pour utiliser les mods.
panel-sheet-no-match = Aucun mod ne correspond à « { $query } »
panel-sheet-matches = { $count ->
    [one] { $count } résultat
   *[other] { $count } résultats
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
} · { $on }/{ $toggles } actifs
panel-cheat-pin = Épingler { $name }
panel-cheat-unpin = Désépingler { $name }
panel-actions-reset = Reset
panel-actions-collect = Collection
panel-actions-forget = Supprimer la collection { $name }
panel-collect-title = Nouvelle collection
panel-collect-tip = Enregistre les mods actifs dans une collection.
panel-collect-name = Nom
panel-collect-cancel = Annuler
panel-collect-save = Enregistrer
panel-collect-close = Fermer
panel-control-press = Lancer
panel-control-apply = Appliquer
panel-control-value = { $name } : valeur
panel-control-decrease = Diminuer { $name }
panel-control-increase = Augmenter { $name }
panel-control-no-options = Aucune option
