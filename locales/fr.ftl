## Shared

off = Off
on = On
decrease = Diminuer
increase = Augmenter
reveal = Afficher le mot de passe
# previous = Previous
# next = Next
close = Fermer
# cancel = Cancel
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
failure-no-browser = Microsoft Edge WebView2 Runtime n'est pas installé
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
failure-elevated = le jeu s'exécute en tant qu'administrateur : relancez Impulse en tant qu'administrateur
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
page-admin = Exécuté en tant qu'administrateur : les jeux lancés en mode administrateur s'attachent aussi
page-overlay = Overlay
page-star = Favori
page-folder = Ouvrir le dossier du jeu
page-launcher = Ouvrir dans { $launcher }
page-source = Options du jeu
page-overlay-default = Overlay : comme dans les paramètres
page-overlay-in-game = Overlay : intégré
page-overlay-over = Overlay : par-dessus
page-overlay-off = Overlay : désactivé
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
disclaimer-lead = Impulse est une appli non officielle pour votre compte { $sources }, ni créée ni approuvée par { $sources }.
disclaimer-does = Ce que fait Impulse
disclaimer-does-sign-in = Se connecte à votre compte.
disclaimer-does-ask = Récupère vos jeux, trainers et cartes depuis { $sources }.
disclaimer-does-download = Télécharge les composants manquants uniquement quand vous cliquez sur Télécharger.
disclaimer-does-local = Conserve votre connexion et vos paramètres sur ce PC.
disclaimer-not = Ce qu'Impulse ne fait pas
disclaimer-not-password = Enregistrer votre mot de passe ou l'envoyer ailleurs qu'à { $sources }.
disclaimer-not-change = Modifier votre compte ou votre appli { $sources }.
disclaimer-not-analytics = Collecter des données d'analyse ou envoyer quoi que ce soit sur vous à ses développeurs.
disclaimer-risk = Les trainers peuvent vous faire bannir dans les jeux en ligne. Utilisez-les à vos risques et périls.
disclaimer-accept = J'accepte
disclaimer-exit = Quitter
signed-out-title = Connexion impossible
signed-out-body = Impulse n'a pas pu se connecter à { $sources }. Vérifiez que l'appli est installée sur ce PC, que vous êtes connecté à votre compte et que vous avez accès à Internet, puis réessayez. Les trainers ne seront disponibles qu'une fois la connexion rétablie.
signed-out-no-browser = Impulse passe par Microsoft Edge WebView2 Runtime pour joindre { $sources }, mais il n'est pas installé sur ce PC. Installez-le, puis réessayez. Les trainers ne pourront pas charger tant qu'il ne fonctionnera pas.
signed-out-get-browser = Obtenir WebView2
signed-out-retry = Réessayer
signed-out-why = Raison : { $why }
signed-out-trying = Connexion…
signed-out-close = Fermer
signed-out-form-title = Connexion
signed-out-unofficial = Connexion non officielle
signed-out-form-body = Impulse n'est pas créé par { $sources }. Votre mot de passe est envoyé uniquement à { $sources } et n'est pas conservé.
signed-out-login = E-mail ou nom d'utilisateur
signed-out-password = Mot de passe
signed-out-sign-in = Se connecter
signed-out-confirm = Confirmez que vous êtes humain dans la petite fenêtre
signed-out-no-account = Pas de compte ?
signed-out-sign-up = Créer un compte
signed-out-reset = Mot de passe oublié ?
setup-title = Composants
setup-title-missing = Manquants
setup-body = Impulse en a besoin pour vous connecter et lancer les trainers.
setup-missing = Absent de ce PC
setup-download = Télécharger
setup-update = Mettre à jour vers { $version }
setup-cancel = Annuler
setup-retry = Réessayer
setup-why = Raison : { $why }
setup-installing = Installation…
setup-progress = { $done } sur { $total } Mo
setup-progress-open = { $done } Mo
setup-check = Rechercher des mises à jour
setup-checking = Recherche…
setup-current = Tout est à jour
setup-open = Ouvrir
page-minimize = Réduire
page-maximize = Agrandir
page-restore = Restaurer

## Library

library-favorites = Favoris
library-games = Jeux
library-no-match = Aucun résultat
library-add = + Jeu
library-add-game = Ajouter un jeu
library-resize = Redimensionner la liste des jeux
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
library-source-version = Version
library-version-row = { $count ->
    [one] { $date } · { $count } mod
   *[other] { $date } · { $count } mods
}
library-version-latest = { $count ->
    [one] { $date } · { $count } mod · dernière
   *[other] { $date } · { $count } mods · dernière
}
library-version-loading = Chargement...
library-version-none = Aucune version listée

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
cheats-pin = Épingler
cheats-unpin = Désépingler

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
run-elevate-title = Le jeu s'exécute en tant qu'administrateur
run-elevate-body = Impulse doit aussi s'exécuter en tant qu'administrateur pour s'y connecter, raccourcis et overlay compris.
run-elevate-restart = Relancer en tant qu'administrateur
run-rival-wait = Attente de la fermeture de { $app }
run-rival-close = Fermer { $app }
run-rival-elevated = { $app } s'exécute en tant qu'administrateur : fermez-le vous-même, puis relancez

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
# map-tour = Map tour
# map-data = Data
# map-import-from = Import from { $source }
map-loading-tag = [ Chargement ]
map-loading = Chargement de la carte
map-loading-body = Au premier chargement, le fond de carte et les repères sont enregistrés sur votre PC.
map-search = rechercher un lieu, un groupe ou un mot-clé
map-search-in = chercher ici
map-search-key = Ctrl F
map-search-clear = Effacer la recherche
map-unfinished = Carte en cours de création : certains repères peuvent manquer ou changer de place.
map-view = Vue
map-view-everything = Tout
map-view-nothing = Rien
map-view-custom = Perso
map-view-count = { $view } ({ $count })
# map-my-views = My views
# map-view-save-current = Save current as view…
# map-view-rename = Rename
# map-view-delete = Delete
# map-view-changed = You changed this view
# map-view-reset = Reset
# map-view-update = Update
# map-view-save-new = Save as new…
# map-view-show-only = Show only this
# map-view-show-all = Show everything
# map-view-save = Save view
# map-view-rename-title = Rename view
# map-view-name = Name
# map-view-cancel = Cancel
# map-view-keeps = What it keeps
# map-view-groups = Groups on the map
# map-view-found = Found filter
# map-view-all = All
# map-view-none = None
# map-view-some = { $names } ({ $shown } of { $all })
# map-view-kept = Kept per map, on this computer.
map-found = Trouvé
map-found-count = Trouvés
map-found-in = Trouvés · { $group }
map-found-percent = · { $percent } %
# outdated, English now: Mark as found
map-mark-found = Je l'ai trouvé
map-mark-all-found = Tout marquer comme trouvé
map-clear-found = Effacer les trouvés
map-unfound = À trouver
map-back = Retour aux groupes
map-on-map = Sur la carte
map-teleport = Téléporter
map-teleportable-only = Téléportables uniquement
map-teleport-here = Téléporter ici
map-teleport-height = Hauteur de téléportation
map-teleport-height-hint = S'ajoute à la hauteur d'une téléportation vers les repères et points de la carte, en unités du jeu
map-pin-here = Repère ici
map-pin-shot = Repère ici (capture)
# map-confirm-teleport = Confirm teleport
# map-delete-pin = Delete pin
# map-delete-pin-hint = Removes it from My pins
# map-confirm-delete = Confirm delete
# map-confirm-delete-hint = Press again to delete it for good
map-add-pin = Ajouter mon repère ici
map-my-pin = Mon repère
map-my-pins = Mes repères
# Optional selector: $count
map-pin-name = Mon repère { $number }
map-name-field = nom du repère
map-note-field = note
map-no-pins = Clic droit sur la carte pour en ajouter.
# map-group = Group
# map-group-none = No group
# map-group-pick = Choose a group
# map-group-search = Find a group
# map-built-in = Built in
# map-my-map = My map
# map-mine = Mine
# map-group-new-in = New group in { $category }…
# map-category-new = New category…
# map-group-new = New group
# map-group-name = Name
# map-group-category = Category
# map-category-name = New category's name
# map-group-color = Color
# map-group-color-follows = The category's
# map-group-cancel = Cancel
# map-group-save = Save group
# map-icon = Icon
# map-icon-pick = Choose an icon
# map-icon-search = Find an icon
# map-icon-default = Default
# map-icon-upload = Upload…
# map-my-icons = My icons
# map-my-icon = My icon
map-regions = Régions
map-layer-regions = Régions
# Optional selector: $count
map-places = { $count ->
    [one] { $places } lieu
   *[other] { $places } lieux
}
map-no-matches = Aucun résultat. Essayez un groupe ou un mot plus court.
map-show-more = Afficher { $count } de plus
map-nearby = À proximité
map-copy = Copier
map-copied = Copié
# outdated, English now: Hide all { $group } on the map
map-hide-group = Masquer { $group } sur la carte
# map-hide-group-hint = Bring it back with On map in its list
# map-this-pin = This pin
map-pin-hide = Masquer ce repère
# map-pin-hide-hint = Off the map and out of the counts
map-pin-unhide = Afficher ce repère
# map-pin-unhide-hint = Back on the map and in the counts
# map-pin-copy = Make my own copy
# map-pin-copy-hint = Hides the original and puts your copy in its group
map-add-media = Ajouter des médias
# map-media-remove = Remove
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
map-open = Ouvrir la carte
map-sidebar = Barre latérale
map-media = Médias
map-follow = Suivre le joueur
map-zoom-in = Zoomer
map-zoom-out = Dézoomer
map-layers = Calques
map-style = Style de carte
map-show-on-map = Afficher sur la carte
map-more = Plus
map-keys-game = Quand le jeu est au premier plan
map-pin-off = Lancez le jeu pour poser un repère sur votre position
map-follow-off = Lancez le jeu pour suivre
map-teleport-off = Lancez le jeu pour téléporter
map-this-spot = Cet endroit
map-pin-name-new = Mon repère { $number }
map-teleported = Téléporté
map-pin-deleted = Repère supprimé
# map-imported = Imported
# map-import-counts = Found { $found } · new pins { $added } · updated { $updated }
# map-import-failed = Not imported: { $why }
# map-pack-export = Export pack…
# map-pack-import = Import pack…
# map-pack-export-title = Export pack
# map-pack-import-title = Import pack
# map-pack-name = Name
# map-pack-author = Author
# map-pack-description = Description
# map-pack-holds = What it holds
# map-pack-counts = Pins { $pins } · groups { $groups } · categories { $categories } · hidden { $hidden }
# map-pack-size = Size about { $size }
# map-pack-with-progress = With my progress
# map-pack-with-views = With my views ({ $count })
# map-pack-views = Views { $count }
# map-pack-take-progress = With its progress (found only adds)
# map-pack-save = Export…
# map-pack-take = Import
# map-pack-restore = Restore
# map-pack-cancel = Cancel
# map-pack-pick = Choose a pack
# map-pack-file = Map pack
# map-pack-saved = Pack exported
# map-pack-not-saved = Not exported: { $why }
# map-pack-taken = Pack imported
# map-pack-restored = My map restored
# map-pack-unreadable = Not a pack, or a damaged one
# map-pack-by = By { $author } · revision { $revision }
# map-pack-revision = Revision { $revision }
# map-pack-elsewhere = This pack is for { $map }: open that map to import it.
# map-pack-own = Your own map: My map goes back to this version.
# map-pack-newer = Updates the one you have (revision { $revision }).
# map-pack-older = Older than the one you have (revision { $revision }).
# map-pack-same = You have this revision already.
# map-pack-remove = Remove pack
# map-pack-remove-again = Press again to remove
# map-pack-not-removed = Not removed: { $why }
# map-pack-pin-copy-hint = Yours to change; this one stays in its pack
# map-pin-show-anyway = Show anyway
# map-pin-show-anyway-hint = Back on the map, though a pack hides it
# map-pin-hidden-by = Hidden by { $who }
# map-hidden-by-you = you
# map-actions = Actions
# map-group-new-here = New group here…
# map-show-all = Show all
# map-hide-all = Hide all
# map-group-show = Show on map
# map-group-hide = Hide on map
# map-mark-unfound = Mark as not found
# map-group-edit = Edit group…
# map-group-edit-title = Edit group
# map-group-delete = Delete group…
# map-group-delete-title = Delete group
# map-group-delete-ask = Delete { $name }? Its pins stay, in My pins.
# map-category-edit = Edit category…
# map-category-new-title = New category
# map-category-edit-title = Edit category
# map-category-save = Save category
# map-category-delete = Delete category…
# map-category-delete-title = Delete category
# map-category-delete-ask = Delete { $name } and its groups? Their pins stay, in My pins.
# map-pin-delete = Delete pin…
# map-pin-delete-ask = Delete { $name } for good?
# map-delete = Delete
# map-pack-turn-on = Turn on
# map-pack-turn-off = Turn off
# map-pack-remove-menu = Remove pack…
# map-pack-remove-ask = Remove { $name }? Your found marks on its pins stay.
# map-pack-remove-yes = Remove
# map-fold-all = Fold all
# map-unfold-all = Unfold all
# map-new = New
# map-list-which = Which pins
# map-list-all = All
# map-list-from-packs = From packs
# map-pack-details = Details…
# map-pack-compare = Compare on map
# map-compare-original = Original
# map-compare-with-packs = With packs
# map-pack-changes = What this pack changes
# map-pack-added = Added
# map-pack-hidden = Hidden
# map-pack-replaced = Replaced by its copies
# map-pack-files = Files
# map-pack-in-group = { $category } / { $group }
# map-pack-groups-pins = { $groups ->
#     [one] 1 group
#    *[other] { $groups } groups
# } · { $pins ->
#     [one] 1 pin
#    *[other] { $pins } pins
# }
# map-pack-pins = { $count ->
#     [one] 1 pin
#    *[other] { $count } pins
# }
# map-pack-files-count = { $icons ->
#     [one] 1 icon
#    *[other] { $icons } icons
# } · { $media ->
#     [one] 1 media file
#    *[other] { $media } media files
# }
map-with-key = { $name } ({ $key })
map-keys-map = Sur la carte
map-find = Rechercher
map-sidebar-key = Ctrl B
map-follow-key = F
map-found-key = M
map-teleport-key = T
# map-media-turn = Switch media
# map-media-turn-key = Shift ← →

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
overlay-unavailable = Overlay intégré indisponible
overlay-unavailable-body = L'overlay intégré ne semble pas disponible pour ce jeu sous Proton. Utilisez plutôt la télécommande sur votre téléphone ou dans le navigateur de l'overlay Steam (Shift+Tab).
overlay-unavailable-off = Désactiver l'overlay pour ce jeu
overlay-unavailable-ok = OK
overlay-hotkey = Raccourci
overlay-hotkey-hint = combinez des touches comme Ctrl ou Maj avec une autre touche. Évitez les raccourcis déjà utilisés par vos applis ou vos mods. Actif uniquement quand le jeu est au premier plan
overlay-minimap-hotkey = Raccourci minicarte
overlay-minimap-hotkey-hint = affiche ou masque la minicarte, uniquement quand le jeu est au premier plan
overlay-zoom-in-hotkey = Zoom + minicarte
overlay-zoom-in-hotkey-hint = zoome sur la minicarte, uniquement quand le jeu est au premier plan
overlay-zoom-out-hotkey = Zoom − minicarte
overlay-zoom-out-hotkey-hint = élargit la vue sur la minicarte, uniquement quand le jeu est au premier plan
# overlay-settings = Overlay settings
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
banner = Bannière du jeu
banner-hint = l'image du jeu derrière son titre
language = Langue
language-hint = la langue des textes d'Impulse
language-system = Système
language-option = { $name } ({ $percent } %)
language-override = Personnalisée
language-folder = Ouvrir le dossier
language-folder-tip = Ouvre le dossier des fichiers de traduction
language-export = Exporter
language-export-tip = Écrit le fichier de cette langue pour compléter les traductions manquantes, sans rien écraser
language-reload = Recharger
language-reload-tip = Recharge les fichiers de traduction depuis le disque
close-to-tray = Masquer en fermant
close-to-tray-hint = fermer la fenêtre masque Impulse. Pour quitter, passez par son icône dans la zone de notification
hide-from-capture = Exclure des captures
hide-from-capture-hint = Impulse n'apparaît ni dans les captures d'écran, ni dans les enregistrements, ni sur les streams
hide-from-capture-inside = l'overlay dans le jeu fait partie de l'image du jeu : seule la fenêtre d'Impulse est masquée, pas ce qu'Impulse dessine dans le jeu
folder-path = chemin du dossier
folder-select = Choisir le dossier
folder-choices = Dossiers trouvés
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

look-preset = Préréglages
look-preset-hint = charge ou enregistre une apparence
look-preset-default = Par défaut
look-preset-web = Web
look-name = Nom
look-save = Enregistrer
look-rename = Renommer
look-delete = Supprimer
look-refused-name = Donnez-lui un nom
look-refused-full = Trop d'apparences enregistrées : supprimez-en une
look-refused-big = Trop volumineux pour être enregistré
look-accent-auto = Auto
look-mode = Mode
look-mode-hint = sombre ou clair
look-mode-dark = Sombre
look-mode-light = Clair
look-style = Style
look-style-hint = doux, ou majuscules et cadres façon HUD
look-style-soft = Doux
look-style-hud = HUD
look-surface = Surface
look-surface-hint = aspect des panneaux sur la page
look-surface-flat = Plat
look-surface-subtle = Subtil
look-surface-glass = Verre
look-stage = Arrière-plan
look-stage-hint = ce qui s'affiche derrière tout le reste
look-stage-plain = Uni
look-stage-clean = Épuré
look-stage-noisy = Grain
look-stage-grid = Grille
look-stage-image = Image
look-stage-video = Vidéo
look-media = Fichier
look-media-none = Aucun fichier
look-media-choose = Choisir un fichier
look-blur = Flou
look-blur-hint = sur l'image, en px
look-fps = FPS max
look-fps-hint = images par seconde de la vidéo
look-dim = Assombrissement
look-dim-hint = opacité de la couleur de page par-dessus
look-density = Densité
look-density-hint = espace occupé par chaque contrôle
look-density-compact = Compacte
look-density-comfortable = Confortable
look-density-spacious = Spacieuse
look-motion = Animations
look-motion-hint = quantité d'animations dans l'interface
look-motion-none = Aucune
look-motion-reduced = Réduites
look-motion-full = Complètes
look-theme = Thème
look-layout = Disposition
look-color = Couleur
look-details = Détails
look-advanced = Avancé
look-lightness = Luminosité de l'accent
look-lightness-hint = clarté de la couleur choisie
look-chroma = Saturation de l'accent
look-chroma-hint = vivacité de la couleur
look-hue = Teinte de l'accent
look-hue-hint = position sur le cercle chromatique
look-contrast = Contraste
look-contrast-hint = netteté du texte et des bordures
look-ground = Fond
look-ground-hint = luminosité de la page
look-lift = Élévation
look-lift-hint = relief des panneaux par rapport à la page
look-pop-lift = Élévation des menus
look-pop-lift-hint = idem pour les menus et dialogues
look-tint = Teinte des gris
look-tint-hint = nuance de la couleur d'accent dans les gris
look-veil = Voile
look-veil-hint = opacité de sa couleur sur l'arrière-plan
look-frost = Givre
look-frost-hint = flou à travers le panneau, en px
look-pop-veil = Voile des menus
look-pop-veil-hint = idem pour les menus et dialogues
look-pop-frost = Givre des menus
look-pop-frost-hint = et leur flou
look-lens = Réfraction
look-lens-hint = déformation des bords sur l'arrière-plan
look-radius = Arrondi
look-radius-hint = arrondi des angles, en px
look-text = Taille du texte
look-text-hint = texte courant, en px
look-nose = Pointe
look-nose-hint = indique la cible des menus contextuels
look-font = Police de l'interface
look-mono = Police monospace
look-font-default = Par défaut
look-font-list = Polices installées
look-colors = Couleurs
look-colors-hint = #RRGGBB, vide pour auto
look-color-page = Page
look-color-text = Texte
look-color-success = Succès
look-color-warning = Avertissement
look-color-danger = Danger
look-color-info = Info
look-color-unset = Dérivée
look-file = Fichier de thème
look-file-hint = l'apparence au format JSON
look-copy = Copier JSON
look-paste = Coller JSON
look-reset = Réinitialiser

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
remote-blocked = Le pare-feu Windows bloque les téléphones
remote-blocked-body = Autorisez Impulse sur les réseaux privés : Windows demandera les droits administrateur.
remote-allow = Autoriser dans le pare-feu
remote-allowing = En attente de Windows
remote-allow-failed = La règle de pare-feu n'a pas été ajoutée : voir le log.
remote-public = Ce réseau est Public
remote-public-body = Windows bloque les téléphones sur un réseau public : passez-le en Privé si vous lui faites confiance.
remote-network-settings = Paramètres réseau
remote-tips = Si le téléphone ne se connecte pas
remote-tip-network = Connectez votre téléphone au même réseau que ce PC, sans passer par les données mobiles, un Wi-Fi invité ni un VPN.
remote-tip-firewall = Le pare-feu Windows peut bloquer Impulse sans vous prévenir, surtout sur un réseau public. Passez le réseau en mode privé ou autorisez Impulse dans Sécurité Windows > Pare-feu et protection du réseau > Autoriser une application via le pare-feu.
remote-tip-isolation = Certains routeurs empêchent les appareils Wi-Fi de communiquer entre eux (isolation AP ou client). Désactivez cette option ou essayez un autre réseau.
remote-note-changed = La liste a changé. Réessayez.
remote-note-not-live = Lancez d'abord le jeu.
remote-note-busy = Une autre session est en cours ou le trainer n'est pas encore prêt.
remote-note-nothing-on = Activez d'abord des mods.
remote-note-name = Nommez d'abord la collection.
remote-note-full = Trop de collections pour ce trainer.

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

help = Aide
help-filter = chercher dans l'aide
help-tour = Visite guidée
help-start = Démarrer
help-no-match = Aucun résultat : posez votre question sur Discord
tour-next = Suivant
tour-done = Terminé
tour-back = Retour
tour-skip = Passer cette étape
tour-exit = Quitter la visite
tour-missing = Cet élément n'est pas à l'écran : passez cette étape ou quittez la visite.
tour-onboarding-title = Premiers pas
tour-onboarding-keywords = démarrer début bases aperçu où visite bienvenue premier
tour-onboarding-search = Trouvez ici n'importe quel jeu avec un trainer, ou appuyez sur Ctrl K n'importe où.
tour-onboarding-add = Un jeu manque dans la liste ? Ajoutez-le ici via son exécutable.
tour-onboarding-links = Rejoignez notre Discord pour suivre les actus, signaler des bugs sur GitHub ou soutenir Impulse en devenant sponsor.
tour-onboarding-log = Un problème ? Le log ici indique pourquoi. Joignez-le quand vous signalez un bug.
tour-onboarding-hotkey = Vous préférez une autre touche ? Cliquez sur le raccourci d'un mod, puis appuyez sur les touches voulues.
tour-onboarding-hotkeys = Les raccourcis fonctionnent quand un jeu tourne. Pour en changer un, ouvrez un jeu et cliquez sur le raccourci d'un mod.
tour-onboarding-settings = Ouvrez Paramètres pour régler l'overlay, les raccourcis, les sons, la langue et l'apparence d'Impulse.
tour-onboarding-remote = Pilotez vos mods depuis votre téléphone ou depuis le navigateur web de l'overlay Steam.
tour-onboarding-help = Bloqué ? Les visites guidées et réponses sont ici, et F1 les ouvre aussi.
# tour-map-title = The map
# tour-map-view = Choose what the map shows here, or save the filters you set as a view and come back to them in one click. Packs can bring views of their own.
# tour-map-menus = Right-click a row to show only that group, mark all its pins found, or edit a group you made. Right-click the map to add your own pin there, or to teleport there where the trainer can.
# tour-map-layers = Change the map's style and choose what it shows.
# tour-map-more = This menu holds pins at your position, packs and the map's keys. Open it to go on.
# tour-map-pin-here = While the game runs, drop a pin where you stand, with a screenshot if you like. Both have hotkeys that work in the game too.
# tour-map-packs = Is the map out of date, or missing the small things? A pack from another player adds their pins, hides the ones gone from the game and moves the ones that drifted. Import one here, or export yours to share it. You can turn a pack off at any time, and your own pins stay as they are.
# tour-map-again = You can take this tour again from here at any time.
answer-missing-game-title = Mon jeu n'est pas dans la liste
answer-missing-game-body = Impulse liste les jeux détectés via vos lanceurs. La recherche (Ctrl K) trouve tout jeu ayant un trainer ; Ajouter un jeu permet d'en ajouter un autre via son exécutable.
answer-missing-game-keywords = introuvable manquant liste ajouter exe exécutable détecter installé
answer-hotkeys-title = Les raccourcis ne font rien
answer-hotkeys-body = Les raccourcis fonctionnent quand un trainer est actif. Dans Paramètres > Raccourcis, vérifiez qu'ils sont activés ; En jeu ne les écoute que quand le jeu est au premier plan.
answer-hotkeys-keywords = raccourcis touches clavier marche pas fonctionne
answer-overlay-title = L'overlay ne s'affiche pas
answer-overlay-body = En plein écran exclusif, l'overlay peut ne pas s'afficher : passez le jeu en fenêtré sans bordure. Les options du jeu (⋯) permettent de basculer entre overlay intégré et par-dessus.
answer-overlay-keywords = overlay hud invisible caché plein écran exclusif fenêtré bordure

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
wand-folder-unset = les fichiers de trainer de Wand sont manquants
wand-part-files = Fichiers des trainers
wand-part-files-site = Installez Wand depuis son site et connectez-vous-y (recommandé)
wand-part-files-about = les fichiers de Wand qui lancent les trainers, environ 70 Mo
wand-part-browser = WebView2 Runtime
wand-part-browser-about = le navigateur de Microsoft pour la connexion, environ 300 Mo
wand-files-unsigned = un fichier téléchargé n'est pas signé par WeMod
wand-browser-unfinished = l'installateur de WebView2 ne s'est pas terminé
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
wand-signed-out = votre session Wand a expiré : reconnectez-vous
wand-not-installed = vous n'êtes pas connecté à Wand
wand-login-refused = e-mail, nom d'utilisateur ou mot de passe incorrect
wand-login-unchecked = la vérification de sécurité n'a pas été acceptée, réessayez
wand-login-unfinished = la vérification de sécurité ne s'est pas terminée, réessayez
wand-form-google = Un compte créé avec Google n'a pas encore de mot de passe : réinitialisez-le pour en définir un.
wand-form-wine = Ou copiez %APPDATA%\wemod depuis un PC Windows connecté à Wand vers ~/.local/share/impulse/Roaming/wemod et relancez.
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
