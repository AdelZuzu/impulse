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
tray-stop = Parar o trainer
tray-overlay = Overlay
tray-quit = Sair

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = sem conexão
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = sem login
failure-not-found = não encontrado
failure-unsupported = ainda sem suporte
failure-setup-needed = falta configurar o app (Configurações > App)
failure-game-not-found = jogo não encontrado
failure-launch-failed = o launcher não conseguiu iniciar o jogo: o log tem os detalhes
failure-not-started = o jogo não iniciou a tempo: verifique o launcher dele e tente de novo
failure-not-running = o jogo não foi iniciado a tempo: inicie o jogo e tente de novo
failure-external-launch = este trainer só funciona com um jogo que você inicia: inicie o jogo e depois pressione Jogar + trainer
failure-game-exited = o jogo fechou antes de o trainer entrar
failure-refused = recusado
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = a proteção do jogo bloqueia trainers
failure-needs-64 = o trainer precisa da versão de 64 bits do jogo: inicie essa
failure-needs-32 = o trainer precisa da versão de 32 bits do jogo: inicie essa
failure-load-failed = não foi possível carregar o trainer no jogo: o log tem os detalhes
failure-trainer-failed = o trainer não iniciou no jogo: o log tem os detalhes
failure-restart = o jogo já está em execução: feche-o e depois inicie-o por aqui
failure-internal = algo deu errado: o log tem os detalhes
failure-place = { $why } (Configurações > App)

## Page

catalog-failed-tag = [ Sem catálogo ]
catalog-failed = Catálogo de jogos indisponível
catalog-failed-body = Não deu para baixar o catálogo: { $why }. O Impulse tenta de novo na próxima vez que iniciar.
library-filter = filtrar
picker-filter = nome do jogo
# Optional selector: $count
page-search = { $count ->
    [0] buscar { $trainers } trainers
    [one] buscar { $trainers } trainer
   *[other] buscar { $trainers } trainers
}
page-search-none = buscar trainers
page-search-key = Ctrl K
page-add-game = Adicionar jogo
page-get-on = Obter em { $store }
page-add-manually = Adicionar jogo manualmente...
page-signed-out = Sem login
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Overlay
page-star = Favoritar
page-folder = Abrir a pasta do jogo
page-launcher = Abrir em { $launcher }
page-source = Opções do jogo
page-overlay-default = Overlay: como nas configurações
page-overlay-in-game = Overlay: no jogo
page-overlay-over = Overlay: sobre o jogo
# page-overlay-off = Overlay: off
page-custom = Manual
page-live = Ativo
page-active = { $active ->
    [0] { $active }/{ $total } ativos
    [one] { $active }/{ $total } ativo
   *[other] { $active }/{ $total } ativos
}
page-idle = Off
page-log = Log
page-binding = Tecle · Esc cancela · Bksp padrão
page-binding-unbind = Tecle · Esc cancela · Bksp padrão · Del remove
page-hotkeys-on = Atalhos on
page-hotkeys-off = Atalhos off
disclaimer-title = Antes de começar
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
disclaimer-accept = Concordo
disclaimer-exit = Sair
signed-out-title = Falha no login
signed-out-body = O Impulse não conseguiu fazer login em { $sources }. Confira se o app está instalado, se a conta está conectada neste PC e se há conexão com a internet. Depois, tente de novo. Sem login, os trainers não carregam.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Tentar de novo
signed-out-why = Motivo: { $why }
signed-out-trying = Entrando…
signed-out-close = Fechar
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
library-games = Jogos
library-no-match = Sem resultados
library-add = + Jogo
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = Ativo
library-scanning-tag = [ Buscando ]
library-scanning = Buscando jogos instalados
library-scanning-body = Conferindo o catálogo e as instalações dos launchers.
library-empty-tag = [ Sem jogos ]
library-empty = Nenhum jogo instalado detectado
library-empty-body = O Impulse procura jogos que tenham trainer nas instalações da Steam, Epic, GOG, Ubisoft, Xbox, Rockstar e EA.
library-source-exe = EXE  { $file }
library-source-add = + .exe
library-source-change = Trocar .exe
library-source-remove = Remover .exe
library-source-trainer = Trocar trainer...
library-source-own-trainer = Trainer próprio
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Adicionar jogo
picker-owned = Encontramos mais de um jogo. Qual deles é o certo?
picker-unowned = Sem resultados no catálogo. Busque pelo nome.
picker-in-library = { $store }  Na biblioteca
picker-prompt = Selecione o .exe do jogo
picker-trainer-title = Escolher um trainer
picker-trainer = Primeiro as outras lojas, depois por nome: um trainer de outra versão pode não servir
picker-in-use = Em uso
picker-find-title = Buscar um jogo
picker-find = Todos os trainers por nome · ↑ ↓ para escolher, Enter para abrir

## Cheats

cheats-failed-tag = [ Sem dados ]
cheats-failed = Lista de mods não baixada
cheats-failed-body = Não foi possível baixar: { $why }. O Impulse tenta de novo ao abrir o jogo.
cheats-filter = filtrar mods
cheats-pinned = Fixados
cheats-kept = Depois do primeiro download, a lista fica salva neste PC.
cheats-notes = Leia antes de jogar
cheats-no-trainer-tag = [ Sem trainer ]
cheats-no-trainer = Ainda sem trainer para { $game }
cheats-no-trainer-body = Este jogo ainda não tem trainer. Quando sair um, o Impulse avisa na biblioteca.
cheats-other-store = Ainda não há um para esta loja, mas a versão de { $store } tem. As versões podem variar entre lojas, então pode não servir na sua.
cheats-use-trainer = Usar o trainer de { $store }
cheats-other-trainer = Outro trainer...
cheats-not-installed = Não instalado · adicione o jogo para usar os mods
cheats-loading-tag = [ Carregando ]
cheats-loading = Carregando a lista de mods
# Optional selector: $count
cheats-shown = { $count ->
    [0] { $shown } mods
    [one] { $shown } mod
   *[other] { $shown } mods
}
cheats-no-match = Nenhum mod encontrado
cheats-updated = Jogo atualizado
cheats-updated-body = O trainer ainda não é compatível com esta versão do jogo. Alguns mods podem não funcionar até sair uma atualização do trainer.
cheats-set = Usar
cheats-set-done = OK
cheats-execute = Ativar
cheats-execute-done = Feito
cheats-save = Salvar
# Optional selector: $count
cheats-saved = { $count ->
    [one] { $saved } salvo
   *[other] { $saved } salvos
}
cheats-save-tip = Os mods ativos no fim da sessão são reativados na próxima.
cheats-reset = Resetar
cheats-no-collections = Sem coleções
cheats-collect-tip = Salva os mods ativos em uma coleção.
cheats-edit = Editar
cheats-delete = Excluir
cheats-name-field = nome
cheats-cancel = Cancelar
cheats-name = Nome
cheats-icon = Ícone
# Optional selector: $count
cheats-collection-mods = { $count ->
    [0] { $mods } mods
    [one] { $mods } mod
   *[other] { $mods } mods
}
cheats-edit-collection = Editar coleção
cheats-new-collection = Nova coleção
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Tecle
hotkeys-off = Off
hotkeys-in-game = No jogo
hotkeys-global = Global
hotkeys-enabled = Atalhos
hotkeys-enabled-hint = ativa os atalhos do trainer durante a sessão
hotkeys-works-in = Onde usar
hotkeys-works-in-hint = no jogo: só quando o jogo está em primeiro plano
hotkeys-bind-hint = Esc cancela · Bksp padrão · Del remove
hotkeys-clash = { $keys } já é usado por { $name }
hotkeys-clash-overlay = { $keys } é reservado para o overlay
hotkeys-keep = Manter ambos
hotkeys-rebind = Reatribuir
hotkeys-shared-tip = outro mod também tem este atalho: os dois são ativados

## Trainer

trainer-none = Sem trainer
trainer-mods = { $count ->
    [0] { $count } mods
    [one] { $count } mod
   *[other] { $count } mods
}
trainer-from = Trainer de { $store }
trainer-version = v{ $version }
trainer-version-unknown = Versão desconhecida
trainer-not-installed = Não instalado
trainer-update-pending = Aguardando update
trainer-sessions = { $count ->
    [one] { $count } sessão
   *[other] { $count } sessões
}
trainer-played-min = { $count } min de jogo
# Optional selector: $count
trainer-played-hours = { $hours } h de jogo

## Run

run-no-cheats = a lista de mods ainda não carregou
run-preparing = Preparando o trainer
run-launching = Iniciando o jogo
run-waiting = Aguardando o jogo
run-attaching = Carregando o trainer
run-stopping = Parando o trainer
run-stop = Parar
run-launch = Jogar + trainer
run-enter = Enter
run-session = Sessão
run-last-session = Última sessão
run-active = Ativos
run-hotkeys = Atalhos
run-idle = Trainer parado · inicie o jogo para usar os mods
run-unconfirmed-title = Jogo atualizado
run-unconfirmed-body = O trainer ainda não é compatível com esta versão do jogo. Alguns mods podem não funcionar até sair uma atualização do trainer. Jogar mesmo assim?
run-unconfirmed-skip = Sempre jogar
run-ask-cancel = Cancelar
run-unconfirmed-play = Jogar mesmo assim
run-unconfirmed-ask = Avisar quando o jogo atualizar
run-unconfirmed-ask-hint = perguntar antes de jogar quando a versão do jogo for mais nova que a suportada pelo trainer
run-outside-title = Inicie o jogo você mesmo
run-outside-body = Este trainer só se conecta a um jogo iniciado fora do Impulse, e o jogo não está aberto. Inicie o jogo, espere carregar e depois pressione Jogar + trainer.
run-outside-start = Iniciar jogo
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Falha no teleporte: { $why }
map-failed-tag = [ Sem mapa ]
map-failed = Mapa indisponível
map-failed-body = Não foi possível carregar: { $why }.
map-title = Mapa
map-none = Sem mapa interativo para este jogo
map-link = Vincular mapa
map-unlink = Desvincular mapa
map-link-title = Vincular mapa
map-link-caption = Qual destes mapas é do seu jogo?
map-link-empty = Nenhum mapa encontrado com esse nome.
map-refresh = Atualizar
map-loading-tag = [ Carregando ]
map-loading = Carregando o mapa
map-loading-body = Os marcadores e as imagens do mapa ficam salvos neste PC depois do primeiro carregamento.
map-search = buscar local, grupo ou palavra
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = O mapa ainda está em construção. Alguns marcadores podem mudar de lugar ou ainda não aparecer.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Achado
map-found-count = Achados
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = Já achei
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = Pendentes
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Teleportar
# map-teleportable-only = Teleportable only
map-teleport-here = Teleportar aqui
map-teleport-height = Altura do teleporte
map-teleport-height-hint = Somada à altura do teleporte até os marcadores e pontos do mapa, em unidades do jogo
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Confirmar
map-delete = Excluir
# outdated, English now: Add my pin here
map-add-pin = + Marcador
map-my-pin = Meu marcador
map-my-pins = Meus marcadores
# Optional selector: $count
map-pin-name = Meu marcador { $number }
map-name-field = nome deste marcador
map-note-field = anotação
map-no-pins = Clique com o botão direito no mapa para adicionar um.
map-regions = Regiões
map-layer-regions = Regiões
# Optional selector: $count
map-places = { $count ->
    [0] { $places } locais
    [one] { $places } local
   *[other] { $places } locais
}
map-no-matches = Nada encontrado. Tente o nome de um grupo ou um termo mais curto.
# map-show-more = Show { $count } more
map-nearby = Próximos
map-copy = Copiar
map-copied = Copiado
map-hide-group = Ocultar { $group } no mapa
map-pin-hide = Ocultar este marcador
map-pin-unhide = Mostrar este marcador
map-pin-move = Mover
map-add-media = Adicionar mídia
map-hidden-pins = Marcadores ocultos
map-pin-drag = Alt + arrastar move
map-video = Vídeo
map-photo = Foto
map-layer-labels = Nomes no mapa
map-layer-clusters = Agrupar marcadores
map-layer-mini-clusters = Também no minimapa
map-layer-rises = Alturas próximas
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
overlay-dock-session = Sessão
overlay-dock-minimap = Minimapa
overlay-minimap-tag = [ Minimapa ]
overlay-no-live-map = Sem rastreio
overlay-no-live-map-hint = O minimapa só acompanha a posição do jogador se houver um mapa para o jogo e um trainer ativo que leia essa posição.
overlay-mode = Modo
overlay-mode-hint = no jogo, a sobreposição é desenhada dentro da imagem do jogo quando o jogo permite, e o jogo mantém o foco
overlay-mode-over = Sobre o jogo
overlay-mode-in-game = No jogo
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = Atalho
overlay-hotkey-hint = combine uma tecla com Ctrl, Shift, Alt ou Win; use um atalho que não esteja em uso em outros apps ou mods; só funciona com o jogo em primeiro plano
overlay-minimap-hotkey = Atalho do minimapa
overlay-minimap-hotkey-hint = mostra ou oculta o minimapa; só funciona com o jogo em primeiro plano
overlay-zoom-in-hotkey = Aproximar minimapa
overlay-zoom-in-hotkey-hint = aproxima o minimapa; só funciona com o jogo em primeiro plano
overlay-zoom-out-hotkey = Afastar minimapa
overlay-zoom-out-hotkey-hint = afasta o minimapa; só funciona com o jogo em primeiro plano
overlay-exclusive-title = Tela cheia exclusiva
overlay-exclusive-body = Em tela cheia exclusiva, o overlay pode não aparecer e o jogo pode acabar minimizado. Para evitar isso, escolha Janela sem bordas nas configurações de vídeo do jogo.
overlay-exclusive-chip = Tela cheia exclusiva: use janela sem bordas
overlay-exclusive-skip = Não mostrar mais
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = perguntar quando o overlay abre sobre um jogo em tela cheia exclusiva

## Settings

settings = Configurações
settings-appearance = Aparência
settings-overlay = Overlay
settings-hotkeys = Atalhos
settings-app = App
settings-resources = Recursos
settings-plugins = Plugins
settings-about = Sobre
accent = Destaque
accent-hint = cor usada só nos indicadores de atividade
sidebar = Barra lateral
sidebar-hint = o que aparece antes do nome do jogo
sidebar-number = Número
sidebar-thumbnail = Miniatura
panels = Painéis
panels-hint = posição do mapa e da sessão em relação aos mods
panels-top = Acima
panels-side = Ao lado
# banner = Game banner
# banner-hint = The game's art behind its title
language = Idioma
language-hint = idioma da interface do Impulse
language-system = Sistema
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = Ocultar ao fechar
close-to-tray-hint = fechar a janela só oculta o Impulse; para sair, use o ícone perto do relógio
hide-from-capture = Ocultar na captura
hide-from-capture-hint = capturas de tela, gravações e transmissões não mostram a janela do Impulse
hide-from-capture-inside = o overlay dentro do jogo faz parte da imagem do jogo: só a janela do Impulse fica oculta, não o que ele desenha dentro do jogo
folder-path = caminho da pasta
folder-select = Selecione a pasta
# folder-choices = Found folders
settings-sounds = Sons
sounds-toggle-on = Ligado
sounds-toggle-on-hint = um som que fica mais agudo ao ativar um mod
sounds-toggle-off = Desligado
sounds-toggle-off-hint = um som que fica mais grave ao desativar um mod
sounds-slider = Sliders
sounds-slider-hint = um clique a cada passo, que se repete ao arrastar
sounds-number = Números
sounds-number-hint = um clique quando o valor muda
sounds-button = Botões
sounds-button-hint = um clique ao acionar um mod pelo botão
sounds-selection = Opções
sounds-selection-hint = um som ao trocar de opção
sounds-listen = Ouvir
sounds-choose = Usar outro som (.wav)
sounds-reset = Voltar ao som padrão
sounds-refused = o arquivo não é WAV ou passa de 1 MB
sounds-prompt = Selecione um arquivo WAV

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

remote = Painel remoto
remote-open = Painel remoto: controlar o Impulse pelo celular
remote-switch = Acesso pelo celular
remote-hint = permite controlar o Impulse pelo celular na mesma rede
remote-address = Endereço
remote-address-hint = escaneie o QR Code com a câmera do celular; vale para um pareamento e muda a cada cinco minutos
remote-failed = nenhum endereço de rede disponível para o painel
remote-devices = Dispositivos
remote-devices-hint = celulares e navegadores pareados; remover o acesso desconecta o dispositivo na hora
remote-no-devices = nenhum dispositivo pareado
remote-device = dispositivo { $number }
remote-unknown-device = Navegador
remote-revoke = Remover
remote-trust = A conexão usa HTTP sem criptografia. Quem está na mesma rede pode ver o tráfego. Use só em redes confiáveis.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Se o celular não conectar
remote-tip-network = Conecte o celular à mesma rede do PC, sem usar dados móveis, Wi-Fi de convidados ou VPN.
remote-tip-firewall = O Firewall do Windows pode bloquear o Impulse sem avisar, principalmente em redes públicas. Mude o perfil para uma rede privada ou libere o Impulse em Segurança do Windows > Firewall e proteção de rede > Permitir um aplicativo pelo firewall.
remote-tip-isolation = Alguns roteadores impedem que os dispositivos do Wi-Fi se comuniquem. Desative o isolamento de AP ou de cliente no roteador, ou tente outra rede.
remote-note-changed = A lista mudou. Tente de novo.
remote-note-not-live = Inicie o jogo primeiro.
remote-note-busy = Já tem uma sessão em andamento ou a lista de mods ainda não carregou.
remote-note-nothing-on = Ative alguns mods primeiro.
remote-note-name = Dê um nome à coleção primeiro.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Instalar
plugins-install-hint = selecione uma pasta ou um .zip com um manifest.json e confirme as permissões
plugins-folder = Pasta
plugins-zip = ZIP
plugins-pick-folder = Selecione a pasta do plugin
plugins-pick-zip = Selecione o .zip do plugin
plugins-none = nenhum plugin instalado
plugins-approve-title = Instalar { $name } { $version }?
plugins-replaces = substitui a versão { $version }
plugins-hosts = Acessa
plugins-links = Abre links em
plugins-no-hosts = nenhum
plugins-new = Novo
plugins-sandbox = O plugin roda isolado e só pode acessar os endereços da lista. Instale apenas plugins confiáveis.
plugins-approve = Aprovar
plugins-cancel = Cancelar
plugins-version = versão { $version } · { $size } em disco
plugins-remove = Remover
plugins-value = valor

## Resources

media-pictures = Imagens
media-pictures-hint = artes dos jogos e imagens dos marcadores
media-tiles = Imagens do mapa
media-tiles-hint = imagens de fundo dos mapas já abertos
media-videos = Vídeos
media-videos-hint = vídeos dos marcadores
resources-reading = Calculando uso...
resources-in-use = Em uso
resources-in-use-hint = tudo o que o Impulse guarda neste PC
resources-clear = Limpar
resources-on-restart = Ao reiniciar
resources-clears-on-restart = Limpeza ao reiniciar
resources-clear-caches = Limpar todos os caches
resources-clear-caches-hint = mantém os dados listados abaixo
resources-clear-all = Limpar tudo
resources-limit = Limite de mídia
resources-limit-hint = ao passar do limite, o Impulse apaga as mídias que estão há mais tempo sem uso
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-none = Nenhum
resources-kept = Preservados
resources-progress = Progresso nos mapas
resources-progress-hint = marcadores já encontrados e marcadores pessoais
resources-hotkeys = Atalhos
resources-hotkeys-hint = combinações de teclas configuradas
resources-logs = Logs
resources-logs-hint = até dois arquivos, disponíveis na tela de log
resources-bytes = { $size } B
resources-kilobytes = { $size } KB
resources-megabytes = { $size } MB
resources-gigabytes = { $size } GB

## Log

log-title = Log
log-error = Erro
log-warn = Aviso
log-info = Info
log-debug = Debug
log-filter = filtrar log
log-follow = Seguir
log-copy-all = Copiar tudo
log-copy = Copiar { $count }
log-copied = Copiado
log-clear = Limpar
log-folder = Pasta
log-detail-empty = Clique em uma linha para ler e selecionar o log completo

## About

about-version = Versão { $version }
about-tagline = Gratuito e de código aberto
about-intro = O Impulse é feito por uma pessoa só, no tempo livre. É gratuito e de código aberto. Uma estrela, um relato de bug ou um café ajudam a manter o projeto vivo.
about-github = GitHub
about-github-hint = leia o código, acompanhe as versões e deixe uma estrela para mais gente encontrar
about-star = Estrela
about-discord = Discord
about-discord-hint = tire dúvidas, peça um jogo ou um recurso e converse com outros usuários
about-join = Entrar
about-bug = Achou um bug?
about-bug-hint = abra uma issue com o que aconteceu e o que você esperava; o Log da barra de status ajuda
about-report = Reportar
about-support = Apoiar o Impulse
about-support-hint = gratuito e de código aberto; um café paga o tempo de cada atualização
about-coffee = Pagar um café
about-contact = Contato
about-contact-hint = para qualquer outro assunto ou algo privado: { $address }
about-email = E-mail
alpha = Alpha
plugins-alpha-hint = os plugins são experimentais; o formato pode mudar e um plugin pode parar de funcionar após uma atualização
remote-copy = copiar o endereço

## Updates

update-title = Atualizações
update-state-idle = versão { $version }
update-state-current = você está na versão mais recente, { $version }
update-state-skipped = a versão { $version } foi ignorada: Verificar a oferece de novo
update-state-checking = procurando atualizações...
update-state-available = a versão { $version } está disponível
update-state-downloading = baixando a { $version }...
update-state-ready = a { $version } está pronta: reinicie o Impulse para instalá-la
update-check-failed = não foi possível acessar a lista de versões
update-install-failed = não foi possível instalar a atualização
update-check = Verificar
update-changelog = Novidades
update-channel = Canal de atualização
update-channel-hint = as pré-versões chegam antes e podem ser instáveis; voltar para o estável nunca instala uma versão anterior
update-channel-stable = Estável
update-channel-pre = Pré-versão
update-auto = Procurar atualizações
update-auto-hint = ao iniciar e a cada poucas horas; só a lista de versões é pedida, nada sobre você é enviado
update-title-available = Atualização disponível
update-title-new = Novidades da { $version }
update-from-to = da { $current } para a { $latest }
update-later = Depois
update-skip = Pular esta versão
update-restart = Reiniciar agora
update-close = Fechar
update-busy = um trainer está em execução: a atualização é instalada quando você fechar o Impulse
update-no-notes = sem notas da versão
update-chip-available = Atualizar { $version }
update-chip-downloading = Baixando...
update-chip-ready = Reiniciar para atualizar
update-changelog-hint = o que mudou em cada versão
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
wand-store-maps-hint = marcadores, regiões e ícones
wand-store-catalog = Catálogo
wand-store-catalog-hint = jogos e nome da conta
wand-store-trainers = Trainers
wand-store-trainers-hint = listas de mods
wand-store-trainer-files = DLLs dos trainers
wand-store-trainer-files-hint = DLLs dos trainers baixadas da CDN
wand-store-browser = Navegador
wand-store-browser-hint = cache do WebView2
wand-folder = Pasta do Wand
wand-folder-hint = onde ficam os arquivos dos trainers
wand-folder-empty = esta pasta não tem arquivos de trainer do Wand
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = Falta selecionar a pasta do Wand
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Mods de desafio
wand-category-enemies = Inimigos
wand-category-game = Jogo
wand-category-inventory = Inventário
wand-category-physics = Física
wand-category-player = Jogador
wand-category-stats = Atributos
wand-category-teleport = Teleporte
wand-category-vehicles = Veículos
wand-category-weapons = Armas
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = sem login no Wand. Abra o app e faça login
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand não está configurado neste PC. Instale, abra o app e faça login
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = o teste de conexão com o Wand também falhou. Verifique sua conexão e as configurações de VPN ou proxy
wand-probe-ok = o teste de conexão com o Wand funcionou, mas a solicitação à API falhou por um motivo desconhecido
wand-proxy-missing = a pasta do Wand não tem o GameLauncher.exe, atualize o Wand ou defina a pasta atual dele
wand-proxy-failed = não foi possível preparar o jogo para iniciar sem o anti-cheat
wand-proxy-restart = o anti-cheat do jogo está em execução: feche o jogo e inicie-o com o trainer
wand-service-silent = o serviço do Wand não respondeu, atualize o Wand ou defina a pasta atual dele
wand-activate-unsupported = este trainer precisa do modo de carregamento próprio do Wand, que ainda não é suportado
wand-trainer-file-missing = arquivo do trainer não encontrado (404): abra o jogo de novo ou execute o trainer uma vez no Wand

## Panel

panel-brand = Impulse · Remoto
panel-no-game = Nenhum jogo aberto
panel-dock-no-run = Sem sessão
panel-drawer-close = Fechar
panel-search-clear = Limpar a busca
panel-link-open = Online
panel-link-connecting = Conectando
panel-link-lost = Offline
panel-connection-title = Conexão
panel-connection-close = Fechar o painel de conexão
panel-connection-pairing = Para parear outro dispositivo, clique no ícone de celular no topo do Impulse e escaneie o QR Code com o dispositivo que quer conectar.
panel-connection-follows = O painel usa o mesmo idioma e a mesma cor de destaque do Impulse.
panel-placeholder-refused = Falha no pareamento
panel-placeholder-refused-body = O código já foi usado, expirou ou atingiu o limite de tentativas. Escaneie o QR Code do Impulse de novo.
panel-placeholder-outdated = Recarregue a página
panel-placeholder-outdated-body = O Impulse foi atualizado. Recarregue a página para continuar.
panel-placeholder-reload = Recarregar
panel-placeholder-offline = Sem conexão
panel-placeholder-offline-body = No PC, abra o Impulse e clique no ícone de celular no topo. Ative o acesso pelo celular e escaneie o QR Code. O PC e este dispositivo precisam estar na mesma rede.
panel-placeholder-connecting = Conectando ao Impulse
panel-placeholder-pick = Escolha um jogo
panel-placeholder-pick-body = Abra a biblioteca e escolha um jogo.
panel-placeholder-browse = Abrir a biblioteca
panel-library-title = Biblioteca
panel-library-close = Fechar a biblioteca
panel-library-count = { $count ->
    [0] { $count } jogos
    [one] { $count } jogo
   *[other] { $count } jogos
}
panel-library-search = Buscar jogos
panel-library-playing = Em jogo
panel-library-favorites = Favoritos
panel-library-all = Todos os jogos
panel-library-open = Aberto
panel-library-no-match = Nenhum jogo encontrado para “{ $query }”
panel-library-empty = A biblioteca está vazia.
panel-game-start = Iniciar o jogo e o trainer
panel-game-stop = Parar o trainer
panel-game-favorite = Adicionar aos favoritos
panel-game-unfavorite = Remover dos favoritos
panel-run-idle = Trainer parado
panel-run-starting = Iniciando
panel-run-live = Trainer ativo
panel-run-stopping = Parando
panel-run-failed = Falha ao iniciar
panel-sheet-none = Ainda sem trainer
panel-sheet-none-body = Este jogo ainda não tem trainer. Quando sair um, o Impulse avisa na biblioteca.
panel-sheet-pending = Carregando a lista de mods
panel-sheet-failed = Lista de mods não baixada
panel-sheet-search = Buscar mods
panel-sheet-start-first = Inicie o jogo para usar os mods.
panel-sheet-no-match = Nenhum mod encontrado para “{ $query }”
panel-sheet-matches = { $count ->
    [0] { $count } resultados
    [one] { $count } resultado
   *[other] { $count } resultados
}
panel-sheet-end = Fim · { $count ->
    [0] { $count } mods
    [one] { $count } mod
   *[other] { $count } mods
}
panel-section-mods = { $count ->
    [0] { $count } mods
    [one] { $count } mod
   *[other] { $count } mods
}
panel-section-mods-on = { $count ->
    [0] { $count } mods
    [one] { $count } mod
   *[other] { $count } mods
} · { $on }/{ $toggles } ativos
panel-cheat-pin = Fixar { $name }
panel-cheat-unpin = Tirar { $name } dos fixados
panel-actions-reset = Resetar
panel-actions-collect = Coleção
panel-actions-forget = Excluir a coleção { $name }
panel-collect-title = Nova coleção
panel-collect-tip = Salva os mods ativos em uma coleção.
panel-collect-name = Nome
panel-collect-cancel = Cancelar
panel-collect-save = Salvar
panel-collect-close = Fechar
panel-control-press = Ativar
panel-control-apply = Aplicar
panel-control-value = { $name }: valor
panel-control-decrease = Diminuir { $name }
panel-control-increase = Aumentar { $name }
panel-control-no-options = Sem opções
