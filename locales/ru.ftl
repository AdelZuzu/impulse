## Shared

off = Выкл
on = Вкл
# decrease = Decrease
# increase = Increase
# reveal = Show password
# close = Close
# A number's marks: between thousands, before decimals.
number-group = { " " }
number-decimal = ,

## Tray: Windows menu words

tray-open = Открыть Impulse
tray-stop = Остановить трейнер
tray-overlay = Оверлей
tray-quit = Выйти

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = нет соединения
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = вы не вошли в аккаунт
failure-not-found = не найдено
failure-unsupported = пока не поддерживается
failure-setup-needed = не всё настроено. Откройте раздел «Общие» в настройках
failure-game-not-found = игра не найдена
failure-launch-failed = лаунчер не смог запустить игру: подробности в логе
failure-not-started = игра не запустилась вовремя: проверьте её лаунчер и попробуйте снова
failure-not-running = игру не запустили вовремя: запустите её сами и попробуйте снова
failure-external-launch = этот трейнер работает только с игрой, запущенной вами: запустите её, затем нажмите Игра + трейнер
failure-game-exited = игра закрылась раньше, чем трейнер подключился
failure-refused = запрос отклонён
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = защита игры не пускает трейнеры
failure-needs-64 = трейнеру нужна 64-битная сборка игры: запустите её
failure-needs-32 = трейнеру нужна 32-битная сборка игры: запустите её
failure-load-failed = не удалось загрузить трейнер в игру: подробности в логе
failure-trainer-failed = трейнер не запустился в игре: подробности в логе
failure-restart = игра уже запущена: закройте её, затем запустите отсюда
failure-internal = что-то пошло не так: подробности в логе
failure-place = { $why }. Проверьте раздел «Общие» в настройках

## Page

catalog-failed-tag = [ Нет каталога ]
catalog-failed = Каталог игр недоступен
catalog-failed-body = Не удалось скачать: { $why }. Impulse повторит попытку при следующем запуске.
library-filter = поиск игр
picker-filter = название игры
# Optional selector: $count
page-search = { $count ->
    [one] поиск по { $trainers } трейнеру
    [few] поиск по { $trainers } трейнерам
    [many] поиск по { $trainers } трейнерам
   *[other] поиск по { $trainers } трейнера
}
page-search-none = поиск трейнеров
page-search-key = Ctrl K
page-add-game = Добавить игру
page-get-on = Получить в { $store }
page-add-manually = Добавить игру вручную...
page-signed-out = Вы не вошли
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Оверлей
page-star = Избранное
page-folder = Открыть папку игры
page-launcher = Открыть в { $launcher }
page-source = Параметры игры
page-overlay-default = Оверлей: как в настройках
page-overlay-in-game = Оверлей: в игре
page-overlay-over = Оверлей: поверх игры
page-overlay-off = Оверлей: выключен
page-custom = .exe
page-live = В игре
page-active = { $active }/{ $total } активно
page-idle = Выкл
page-log = Лог
page-binding = Нажмите клавиши · Esc отмена · Bksp сброс
page-binding-unbind = Нажмите клавиши · Esc отмена · Bksp сброс · Del снять
page-hotkeys-on = Хоткеи вкл
page-hotkeys-off = Хоткеи выкл
disclaimer-title = Перед началом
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
disclaimer-accept = Согласен
disclaimer-exit = Выйти
signed-out-title = Не удалось войти
signed-out-body = Impulse не смог войти в { $sources }. Проверьте, что на этом ПК есть интернет, приложение установлено и вы вошли в аккаунт. Затем попробуйте снова: без входа трейнеры не загрузятся.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Повторить
signed-out-why = Причина: { $why }
signed-out-trying = Вход…
signed-out-close = Закрыть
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

library-favorites = Избранное
library-games = Игры
library-no-match = Игр не найдено
library-add = + Игра
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = В игре
library-scanning-tag = [ Поиск ]
library-scanning = Поиск установленных игр
library-scanning-body = Сверяем игры из ваших лаунчеров с каталогом.
library-empty-tag = [ Нет игр ]
library-empty = Установленные игры не найдены
library-empty-body = Impulse ищет в Steam, Epic, GOG, Ubisoft, Xbox, Rockstar и EA только игры с трейнерами.
library-source-exe = EXE  { $file }
library-source-add = + .exe
library-source-change = Сменить .exe
library-source-remove = Убрать .exe
library-source-trainer = Сменить трейнер...
library-source-own-trainer = Свой трейнер
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Добавить игру
picker-owned = Нашлось несколько игр. Выберите свою
picker-unowned = Игра не нашлась в каталоге. Введите название
picker-in-library = { $store }  В библиотеке
picker-prompt = Выберите .exe игры
picker-trainer-title = Выберите трейнер
picker-trainer = Сначала другие магазины, потом по названию: трейнер для другой версии может не подойти
picker-in-use = Используется
picker-find-title = Найти игру
picker-find = Все трейнеры по названию · ↑ ↓ выбрать, Enter открыть

## Cheats

cheats-failed-tag = [ Нет данных ]
cheats-failed = Не удалось загрузить список читов
cheats-failed-body = Не удалось скачать: { $why }. Impulse попробует снова, когда вы откроете игру.
cheats-filter = поиск модов
cheats-pinned = Закреплённые
cheats-kept = После первой загрузки список сохранится на диске.
cheats-notes = Прочтите перед игрой
cheats-no-trainer-tag = [ Нет трейнера ]
cheats-no-trainer = Трейнера для { $game } пока нет
cheats-no-trainer-body = Для этой игры пока нет трейнера. Когда он появится, Impulse отметит игру в библиотеке.
cheats-other-store = Для этого магазина трейнера пока нет, но он есть у версии из { $store }. Версии в разных магазинах могут отличаться, поэтому он может не подойти.
cheats-use-trainer = Использовать трейнер { $store }
cheats-other-trainer = Другой трейнер...
cheats-not-installed = Не установлена · добавьте игру, чтобы включать моды
cheats-loading-tag = [ Загрузка ]
cheats-loading = Загрузка списка читов
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } мод
    [few] { $shown } мода
    [many] { $shown } модов
   *[other] { $shown } мода
}
cheats-no-match = Моды не найдены
cheats-updated = Игра обновлена
cheats-updated-body = Трейнер пока не поддерживает эту версию игры. Некоторые моды могут не работать до обновления трейнера.
cheats-set = Ввод
cheats-set-done = OK
cheats-execute = Применить
cheats-execute-done = Готово
cheats-save = Сохранять
# Optional selector: $count
cheats-saved = Сохранено { $saved }
cheats-save-tip = Моды, которые вы оставите включёнными, снова заработают при следующем запуске трейнера.
cheats-reset = Сброс
cheats-no-collections = Нет коллекций
cheats-collect-tip = В коллекцию попадут все включённые моды.
cheats-edit = Изменить
cheats-delete = Удалить
cheats-name-field = название
cheats-cancel = Отмена
cheats-name = Название
cheats-icon = Иконка
# Optional selector: $count
cheats-collection-mods = { $count ->
    [one] { $mods } мод
    [few] { $mods } мода
    [many] { $mods } модов
   *[other] { $mods } мода
}
cheats-edit-collection = Изменить коллекцию
cheats-new-collection = Новая коллекция
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Нажмите клавиши
hotkeys-off = Выкл
hotkeys-in-game = В игре
hotkeys-global = Везде
hotkeys-enabled = Хоткеи
hotkeys-enabled-hint = хоткеи модов, пока запущен трейнер
hotkeys-works-in = Где работают
hotkeys-works-in-hint = «В игре» — только пока окно игры на переднем плане
hotkeys-bind-hint = Esc отмена · Bksp сброс · Del снять
hotkeys-clash = { $keys } уже занято: { $name }
hotkeys-clash-overlay = { $keys } зарезервировано для оверлея
hotkeys-keep = Оставить оба
hotkeys-rebind = Переназначить
hotkeys-shared-tip = у другого мода такой же хоткей: сработают оба

## Trainer

trainer-none = Нет трейнера
trainer-mods = { $count ->
    [one] { $count } мод
    [few] { $count } мода
    [many] { $count } модов
   *[other] { $count } мода
}
trainer-from = Трейнер { $store }
trainer-version = v{ $version }
trainer-version-unknown = Версия неизвестна
trainer-not-installed = Не установлена
trainer-update-pending = Нужно обновление
trainer-sessions = { $count ->
    [one] { $count } сессия
    [few] { $count } сессии
    [many] { $count } сессий
   *[other] { $count } сессии
}
trainer-played-min = { $count } мин в игре
# Optional selector: $count
trainer-played-hours = { $hours } ч в игре

## Run

run-no-cheats = список читов не загружен
run-preparing = Подготовка трейнера
run-launching = Запуск игры
run-waiting = Ожидание игры
run-attaching = Подключение трейнера
run-stopping = Остановка трейнера
run-stop = Стоп
run-launch = Игра + трейнер
run-enter = Enter
run-session = Сессия
run-last-session = Прошлая сессия
run-active = Активно
run-hotkeys = Хоткеи
run-idle = Моды станут доступны после запуска трейнера
run-unconfirmed-title = Игра обновлена
run-unconfirmed-body = Трейнер пока не поддерживает эту версию игры. Некоторые моды могут не работать до обновления трейнера. Всё равно запустить?
run-unconfirmed-skip = Запускать всегда
run-ask-cancel = Отмена
run-unconfirmed-play = Всё равно запустить
run-unconfirmed-ask = Спрашивать после обновления игры
run-unconfirmed-ask-hint = спрашивать перед запуском, если версия игры новее той, что поддерживает трейнер
run-outside-title = Запустите игру сами
run-outside-body = Этот трейнер подключается только к игре, запущенной вне Impulse, а игра не запущена. Запустите её, дождитесь загрузки, затем нажмите Игра + трейнер.
run-outside-start = Запустить игру
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Сбой телепорта: { $why }
map-failed-tag = [ Нет карты ]
map-failed = Карта недоступна
map-failed-body = Не удалось загрузить: { $why }.
map-title = Карта
map-none = Для этой игры нет интерактивной карты
map-link = Привязать карту
map-unlink = Отвязать карту
map-link-title = Привязать карту
map-link-caption = Выберите свою игру из списка
map-link-empty = Карт для игры с таким названием нет.
map-refresh = Обновить
map-loading-tag = [ Загрузка ]
map-loading = Загрузка карты
map-loading-body = После первой загрузки точки и тайлы сохранятся на диске.
map-search = место, группа или ключевое слово
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = Карту ещё дополняют: некоторых точек пока нет, а положение других может измениться.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Найдено
map-found-count = Найдено
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = Отметить
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = Не найдено
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Телепорт
# map-teleportable-only = Teleportable only
map-teleport-here = Телепорт сюда
map-teleport-height = Высота телепорта
map-teleport-height-hint = Добавляется к высоте телепорта к точкам и местам карты, в единицах игры
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Подтвердить
map-delete = Удалить
# outdated, English now: Add my pin here
map-add-pin = Поставить точку
map-my-pin = Моя точка
map-my-pins = Мои точки
# Optional selector: $count
map-pin-name = Моя точка { $number }
map-name-field = название точки
map-note-field = заметка
map-no-pins = Щёлкните правой кнопкой по карте, чтобы поставить точку.
map-regions = Регионы
map-layer-regions = Регионы
# Optional selector: $count
map-places = { $count ->
    [one] { $places } точка
    [few] { $places } точки
    [many] { $places } точек
   *[other] { $places } точки
}
map-no-matches = Ничего не найдено. Попробуйте поискать по группе или сократить запрос.
# map-show-more = Show { $count } more
map-nearby = Рядом
map-copy = Копировать
map-copied = Скопировано
map-hide-group = Скрыть { $group } на карте
map-pin-hide = Скрыть эту точку
map-pin-unhide = Показать эту точку
map-pin-move = Перенести
map-add-media = Добавить медиа
map-hidden-pins = Скрытые точки
map-pin-drag = Перенос: Alt + перетащить
map-video = Видео
map-photo = Фото
map-layer-labels = Названия мест
map-layer-clusters = Группы близких точек
map-layer-mini-clusters = Также на миникарте
map-layer-rises = Высоты рядом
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

overlay-dock-mods = Моды
overlay-dock-map = Карта
overlay-dock-session = Сессия
overlay-dock-minimap = Миникарта
overlay-minimap-tag = [ Миникарта ]
overlay-no-live-map = Нет миникарты
overlay-no-live-map-hint = Миникарта следует за вами, если у игры есть карта, а запущенный трейнер умеет отслеживать ваше положение.
overlay-mode = Режим
overlay-mode-hint = в режиме «В игре» оверлей рисуется прямо в изображении игры, если игра это позволяет, и фокус остаётся у игры
overlay-mode-over = Поверх игры
overlay-mode-in-game = В игре
# outdated, English now: In-game overlay unavailable
overlay-unavailable = Внутриигровой оверлей недоступен
overlay-unavailable-body = Похоже, внутриигровой оверлей недоступен для этой игры под Proton. Используйте пульт: на телефоне или в браузере оверлея Steam (Shift+Tab).
overlay-unavailable-off = Выключить оверлей для этой игры
overlay-unavailable-ok = OK
overlay-hotkey = Хоткей
overlay-hotkey-hint = сочетание Ctrl, Shift, Alt или Win с одной клавишей, не занятое другими приложениями или модами; работает, только пока окно игры на переднем плане
overlay-minimap-hotkey = Хоткей миникарты
overlay-minimap-hotkey-hint = показывает и скрывает миникарту; работает, только пока окно игры на переднем плане
overlay-zoom-in-hotkey = Приблизить
overlay-zoom-in-hotkey-hint = приближает миникарту; работает, только пока окно игры на переднем плане
overlay-zoom-out-hotkey = Отдалить
overlay-zoom-out-hotkey-hint = отдаляет миникарту; работает, только пока окно игры на переднем плане
overlay-exclusive-title = Полный экран
overlay-exclusive-body = В режиме «Полный экран» оверлей может не появиться, а игра — свернуться. Выберите «Окно без рамки» в настройках графики игры.
overlay-exclusive-chip = Полный экран: выберите окно без рамки
overlay-exclusive-skip = Больше не показывать
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = спрашивать, когда оверлей открывается поверх игры в режиме «Полный экран»

## Settings

settings = Настройки
settings-appearance = Оформление
settings-overlay = Оверлей
settings-hotkeys = Хоткеи
settings-app = Общие
settings-resources = Ресурсы
settings-plugins = Плагины
settings-about = О программе
accent = Акцент
accent-hint = выделяет активный трейнер
sidebar = Боковая панель
sidebar-hint = что показывать слева от названия игры
sidebar-number = Номер
sidebar-thumbnail = Миниатюра
panels = Панели
panels-hint = карта и сессия над модами или рядом с ними
panels-top = Сверху
panels-side = Сбоку
# banner = Game banner
# banner-hint = The game's art behind its title
language = Язык
language-hint = язык интерфейса Impulse
language-system = Системный
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = Сворачивать в трей
close-to-tray-hint = крестик скроет окно; чтобы выйти, воспользуйтесь значком в трее
hide-from-capture = Скрыть при захвате
hide-from-capture-hint = окно Impulse не попадёт на скриншоты, записи и трансляции
hide-from-capture-inside = оверлей внутри игры — часть картинки игры: скрывается только окно Impulse, а не то, что оно рисует внутри игры
folder-path = путь к папке
folder-select = Выберите папку
# folder-choices = Found folders
settings-sounds = Звуки
sounds-toggle-on = Включение
sounds-toggle-on-hint = звук с повышением тона при включении мода
sounds-toggle-off = Выключение
sounds-toggle-off-hint = звук с понижением тона при выключении мода
sounds-slider = Ползунки
sounds-slider-hint = щелчок на каждом делении, пока вы двигаете ползунок
sounds-number = Числа
sounds-number-hint = щелчок при изменении значения
sounds-button = Кнопки
sounds-button-hint = щелчок при нажатии кнопки мода
sounds-selection = Выбор
sounds-selection-hint = звук при смене варианта
sounds-listen = Прослушать
sounds-choose = Выбрать свой WAV-файл
sounds-reset = Вернуть встроенный звук
sounds-refused = не WAV-файл или больше 1 МБ
sounds-prompt = Выберите WAV-файл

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

remote = Пульт управления
remote-open = Пульт управления Impulse с телефона
remote-switch = Доступ с телефона
remote-hint = телефон и ПК должны быть в одной сети
remote-address = Адрес
remote-address-hint = наведите камеру телефона на QR-код: он одноразовый и обновляется каждые пять минут
remote-failed = не удалось найти сетевой адрес для подключения
remote-devices = Устройства
remote-devices-hint = телефоны и браузеры с доступом к пульту; удаление сразу отключит устройство
remote-no-devices = устройств пока нет
remote-device = устройство { $number }
remote-unknown-device = Браузер
remote-revoke = Удалить
remote-trust = HTTP не шифрует данные: их может увидеть любой в этой сети. Подключайтесь только в сетях, которым доверяете.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Если телефон не подключается
remote-tip-network = Подключите телефон к той же сети, что и ПК. Не используйте мобильный интернет, гостевую сеть Wi-Fi или VPN.
remote-tip-firewall = Брандмауэр Windows может заблокировать Impulse без предупреждения, особенно в общедоступной сети. Сделайте сеть частной или добавьте Impulse в список разрешённых приложений: «Безопасность Windows» → «Брандмауэр и защита сети» → «Разрешить работу с приложением через брандмауэр».
remote-tip-isolation = Некоторые роутеры не дают устройствам в Wi-Fi видеть друг друга. Отключите изоляцию клиентов (AP Isolation) в настройках роутера или попробуйте другую сеть.
remote-note-changed = Список изменился. Попробуйте ещё раз.
remote-note-not-live = Сначала запустите игру.
remote-note-busy = Уже идёт сессия или трейнер ещё не готов.
remote-note-nothing-on = Сначала включите хотя бы один мод.
remote-note-name = Сначала назовите коллекцию.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Установить
plugins-install-hint = выберите папку или .zip с manifest.json и подтвердите доступ плагина к сайтам
plugins-folder = Папка
plugins-zip = ZIP
plugins-pick-folder = Выберите папку плагина
plugins-pick-zip = Выберите .zip плагина
plugins-none = плагинов нет
plugins-approve-title = Установить { $name } { $version }?
plugins-replaces = заменяет версию { $version }
plugins-hosts = Загрузки с
plugins-links = Ссылки на
plugins-no-hosts = нет адресов
plugins-new = Новый
plugins-sandbox = Плагин работает в песочнице: доступ есть только к адресам из списка. Устанавливайте только плагины, которым доверяете.
plugins-approve = Разрешить
plugins-cancel = Отмена
plugins-version = версия { $version }, занимает { $size }
plugins-remove = Удалить
plugins-value = значение

## Resources

media-pictures = Изображения
media-pictures-hint = обложки игр и картинки к точкам на карте
media-tiles = Тайлы карт
media-tiles-hint = фрагменты карт, которые вы открывали
media-videos = Видео
media-videos-hint = ролики для точек на карте
resources-reading = Считаем объём...
resources-in-use = Занято
resources-in-use-hint = всё, что Impulse хранит на этом ПК
resources-clear = Очистить
resources-on-restart = При перезапуске
resources-clears-on-restart = Очистится при перезапуске
resources-clear-caches = Очистить весь кэш
resources-clear-caches-hint = данные из списка ниже останутся
resources-clear-all = Очистить всё
resources-limit = Лимит медиа
resources-limit-hint = при превышении лимита первыми удалятся медиафайлы, которые дольше всего не использовались
resources-limit-500m = 500 МБ
resources-limit-1g = 1 ГБ
resources-limit-2g = 2 ГБ
resources-limit-5g = 5 ГБ
resources-limit-none = Нет
resources-kept = Вне кэша
resources-progress = Прогресс на картах
resources-progress-hint = какие точки вы нашли и какие добавили сами
resources-hotkeys = Хоткеи
resources-hotkeys-hint = назначенные вами сочетания клавиш
resources-logs = Логи
resources-logs-hint = до двух файлов; их можно открыть в разделе «Лог»
resources-bytes = { $size } Б
resources-kilobytes = { $size } КБ
resources-megabytes = { $size } МБ
resources-gigabytes = { $size } ГБ

## Log

log-title = Лог
log-error = Error
log-warn = Warn
log-info = Info
log-debug = Debug
log-filter = поиск по логу
log-follow = Автопрокрутка
log-copy-all = Копировать всё
log-copy = Копировать { $count }
log-copied = Скопировано
log-clear = Очистить
log-folder = Папка
log-detail-empty = Нажмите на строку, чтобы прочитать и выделить всю запись

## About

about-version = Версия { $version }
about-tagline = Бесплатно и с открытым кодом
about-intro = Impulse делает один человек в свободное время. Он бесплатный и с открытым исходным кодом. Звезда на GitHub, отчёт об ошибке или чашка кофе помогают проекту жить.
about-github = GitHub
about-github-hint = читайте код, следите за релизами и поставьте звезду, чтобы проект находили чаще
about-star = Звезда
about-discord = Discord
about-discord-hint = задайте вопрос, попросите игру или функцию, пообщайтесь с другими пользователями
about-join = Войти
about-bug = Нашли ошибку?
about-bug-hint = создайте issue: что случилось и что ожидалось. Поможет Лог из строки состояния
about-report = Сообщить
about-support = Поддержать Impulse
about-support-hint = бесплатно и с открытым кодом: чашка кофе оплачивает время, которое уходит на каждое обновление
about-coffee = Угостить кофе
about-contact = Контакт
about-contact-hint = всё остальное или личный вопрос: { $address }
about-email = Почта
alpha = Альфа
plugins-alpha-hint = плагины экспериментальные: формат может измениться, а плагин может перестать работать после обновления
remote-copy = скопировать адрес

## Updates

update-title = Обновления
update-state-idle = версия { $version }
update-state-current = у вас последняя версия, { $version }
update-state-skipped = версия { $version } пропущена: Проверить предложит её снова
update-state-checking = проверяем обновления...
update-state-available = доступна версия { $version }
update-state-downloading = скачиваем { $version }...
update-state-ready = версия { $version } готова: перезапустите Impulse, чтобы установить её
update-check-failed = не удалось связаться со списком релизов
update-install-failed = не удалось установить обновление
update-check = Проверить
update-changelog = Что нового
update-channel = Канал обновлений
update-channel-hint = пре-релизы приходят раньше и могут быть нестабильны; возврат на стабильный канал никогда не понижает версию
update-channel-stable = Стабильный
update-channel-pre = Пре-релиз
update-auto = Проверять обновления
update-auto-hint = при запуске и раз в несколько часов; запрашивается только список релизов, ничего о вас не отправляется
update-title-available = Доступно обновление
update-title-new = Что нового в { $version }
update-from-to = с { $current } на { $latest }
update-later = Позже
update-skip = Пропустить эту версию
update-restart = Перезапустить
update-close = Закрыть
update-busy = работает трейнер: обновление установится, когда вы закроете Impulse
update-no-notes = описания релиза нет
update-chip-available = Обновление { $version }
update-chip-downloading = Скачивание...
update-chip-ready = Перезапуск для обновления
update-changelog-hint = что изменилось в каждой версии
update-open = Открыть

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

wand-store-maps = Карты
wand-store-maps-hint = точки, регионы и значки
wand-store-catalog = Каталог
wand-store-catalog-hint = игры и имя вашего аккаунта
wand-store-trainers = Трейнеры
wand-store-trainers-hint = списки читов
wand-store-trainer-files = Файлы трейнеров
wand-store-trainer-files-hint = DLL трейнеров, скачанные с CDN
wand-store-browser = Браузер
wand-store-browser-hint = кэш WebView2
wand-folder = Папка Wand
wand-folder-hint = Impulse берёт файлы трейнеров из этой папки
wand-folder-empty = в этой папке нет файлов трейнеров Wand
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = Папка Wand не выбрана
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Испытания
wand-category-enemies = Враги
wand-category-game = Игра
wand-category-inventory = Инвентарь
wand-category-physics = Физика
wand-category-player = Игрок
wand-category-stats = Статы
wand-category-teleport = Телепорт
wand-category-vehicles = Транспорт
wand-category-weapons = Оружие
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = вы не вошли в аккаунт Wand. Откройте Wand и войдите
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand не настроен на этом компьютере. Установите Wand, откройте его и войдите
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = проверка связи с Wand тоже не прошла. Проверьте подключение, настройки VPN или прокси
wand-probe-ok = проверка связи с Wand прошла, но запрос к API не удался по неизвестной причине
wand-proxy-missing = в папке Wand нет GameLauncher.exe, обновите Wand или укажите его текущую папку
wand-proxy-failed = не удалось подготовить игру к запуску без античита
wand-proxy-restart = античит игры запущен: закройте игру и запустите её с трейнером
wand-service-silent = служба Wand не ответила, обновите Wand или укажите его текущую папку
wand-activate-unsupported = этому трейнеру нужен собственный способ загрузки Wand, он пока не поддерживается
wand-trainer-file-missing = файл трейнера не найден (404): откройте игру снова либо запустите трейнер один раз в Wand

## Panel

panel-brand = Impulse · Пульт
panel-no-game = Игра не открыта
panel-dock-no-run = Не в игре
panel-drawer-close = Закрыть
panel-search-clear = Очистить поиск
panel-link-open = В сети
panel-link-connecting = Подключение
panel-link-lost = Не в сети
panel-connection-title = Подключение
panel-connection-close = Закрыть панель подключения
panel-connection-pairing = Чтобы подключить другое устройство, нажмите значок телефона вверху окна Impulse. Отсканируйте QR-код устройством, которое хотите подключить.
panel-connection-follows = Язык и цвет акцента — как в Impulse.
panel-placeholder-refused = Не удалось подключить устройство
panel-placeholder-refused-body = Код уже использовали, срок его действия истёк или было слишком много попыток. Отсканируйте новый QR-код в Impulse.
panel-placeholder-outdated = Обновите страницу
panel-placeholder-outdated-body = Impulse обновился, а эта страница устарела.
panel-placeholder-reload = Обновить
panel-placeholder-offline = Нет подключения
panel-placeholder-offline-body = Откройте Impulse на ПК и нажмите значок телефона вверху окна. Включите «Доступ с телефона» и отсканируйте QR-код. Подключитесь к той же сети, что и ПК.
panel-placeholder-connecting = Подключение к Impulse
panel-placeholder-pick = Выберите игру
panel-placeholder-pick-body = Откройте библиотеку и выберите игру.
panel-placeholder-browse = Открыть библиотеку
panel-library-title = Библиотека
panel-library-close = Закрыть библиотеку
panel-library-count = { $count ->
    [one] { $count } игра
    [few] { $count } игры
    [many] { $count } игр
   *[other] { $count } игры
}
panel-library-search = Поиск игр
panel-library-playing = Сейчас в игре
panel-library-favorites = Избранное
panel-library-all = Все игры
panel-library-open = Открыта
panel-library-no-match = Нет игр по запросу «{ $query }»
panel-library-empty = Библиотека пуста.
panel-game-start = Запустить игру и трейнер
panel-game-stop = Остановить трейнер
panel-game-favorite = Добавить в избранное
panel-game-unfavorite = Убрать из избранного
panel-run-idle = Трейнер выключен
panel-run-starting = Запуск
panel-run-live = Трейнер работает
panel-run-stopping = Остановка
panel-run-failed = Не удалось запустить
panel-sheet-none = Трейнера пока нет
panel-sheet-none-body = Для этой игры пока нет трейнера. Когда он появится, Impulse отметит игру в библиотеке.
panel-sheet-pending = Загрузка списка читов
panel-sheet-failed = Не удалось загрузить список читов
panel-sheet-search = Поиск модов
panel-sheet-start-first = Моды станут доступны после запуска игры.
panel-sheet-no-match = Нет модов по запросу «{ $query }»
panel-sheet-matches = { $count ->
    [one] { $count } совпадение
    [few] { $count } совпадения
    [many] { $count } совпадений
   *[other] { $count } совпадения
}
panel-sheet-end = Всего · { $count ->
    [one] { $count } мод
    [few] { $count } мода
    [many] { $count } модов
   *[other] { $count } мода
}
panel-section-mods = { $count ->
    [one] { $count } мод
    [few] { $count } мода
    [many] { $count } модов
   *[other] { $count } мода
}
panel-section-mods-on = { $count ->
    [one] { $count } мод
    [few] { $count } мода
    [many] { $count } модов
   *[other] { $count } мода
} · { $on }/{ $toggles } вкл.
panel-cheat-pin = Закрепить { $name }
panel-cheat-unpin = Открепить { $name }
panel-actions-reset = Сброс
panel-actions-collect = Коллекция
panel-actions-forget = Удалить коллекцию { $name }
panel-collect-title = Новая коллекция
panel-collect-tip = В коллекцию попадут все включённые моды.
panel-collect-name = Название
panel-collect-cancel = Отмена
panel-collect-save = Сохранить
panel-collect-close = Закрыть
panel-control-press = Применить
panel-control-apply = Применить
panel-control-value = { $name }: значение
panel-control-decrease = Уменьшить { $name }
panel-control-increase = Увеличить { $name }
panel-control-no-options = Нет вариантов
