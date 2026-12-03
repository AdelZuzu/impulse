## Shared

off = Вимк
on = Увімк
# decrease = Decrease
# increase = Increase
# reveal = Show password
# close = Close
# A number's marks: between thousands, before decimals.
number-group = { " " }
number-decimal = ,

## Tray: Windows menu words

tray-open = Відкрити Impulse
tray-stop = Зупинити трейнер
tray-overlay = Оверлей
tray-quit = Вийти

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = немає з'єднання
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = ви не ввійшли
failure-not-found = не знайдено
failure-unsupported = ще не підтримується
failure-setup-needed = не все налаштовано — перевірте вкладку «Програма» в налаштуваннях
failure-game-not-found = гру не знайдено
failure-launch-failed = лаунчер не зміг запустити гру: деталі в розділі «Лог»
failure-not-started = гра не запустилася вчасно: перевірте її лаунчер і спробуйте знову
failure-not-running = гру не запустили вчасно: запустіть її самі й спробуйте знову
failure-external-launch = цей трейнер працює лише з грою, запущеною вами: запустіть її, потім натисніть Гра + трейнер
failure-game-exited = гра закрилася раніше, ніж трейнер під'єднався
failure-refused = відмовлено
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = захист гри не пускає трейнери
failure-needs-64 = трейнеру потрібна 64-бітна збірка гри: запустіть її
failure-needs-32 = трейнеру потрібна 32-бітна збірка гри: запустіть її
failure-load-failed = не вдалося завантажити трейнер у гру: деталі в розділі «Лог»
failure-trainer-failed = трейнер не запустився в грі: деталі в розділі «Лог»
failure-restart = гру вже запущено: закрийте її, потім запустіть звідси
failure-internal = щось пішло не так: деталі в розділі «Лог»
failure-place = { $why } — перевірте вкладку «Програма» в налаштуваннях

## Page

catalog-failed-tag = [ Без каталогу ]
catalog-failed = Каталог ігор недоступний
catalog-failed-body = Не вдалося завантажити каталог: { $why }. Impulse спробує ще раз під час наступного запуску.
library-filter = пошук ігор
picker-filter = назва гри
# Optional selector: $count
page-search = { $count ->
    [one] пошук серед { $trainers } трейнера
    [few] пошук серед { $trainers } трейнерів
    [many] пошук серед { $trainers } трейнерів
   *[other] пошук серед { $trainers } трейнера
}
page-search-none = пошук трейнерів
page-search-key = Ctrl K
page-add-game = Додати гру
page-get-on = Отримати в { $store }
page-add-manually = Додати гру вручну...
page-signed-out = Ви не ввійшли
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = Оверлей
page-star = Обране
page-folder = Відкрити папку гри
page-launcher = Відкрити в { $launcher }
page-source = Параметри гри
page-overlay-default = Оверлей: як у налаштуваннях
page-overlay-in-game = Оверлей: у грі
page-overlay-over = Оверлей: поверх гри
# page-overlay-off = Overlay: off
page-custom = Вручну
page-live = У грі
page-active = { $active }/{ $total } активно
page-idle = Очікує
page-log = Лог
page-binding = Натисніть клавіші · Esc скасувати · Bksp скинути
page-binding-unbind = Натисніть клавіші · Esc скасувати · Bksp скинути · Del стерти
page-hotkeys-on = Клавіші увімк
page-hotkeys-off = Клавіші вимк
disclaimer-title = Перед початком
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
disclaimer-accept = Погоджуюся
disclaimer-exit = Вийти
signed-out-title = Не вдалося увійти
signed-out-body = Impulse не зміг увійти в { $sources }. Поки вхід не вдасться, трейнери не завантажаться. Перевірте, чи цю програму встановлено на ПК, чи ви в неї ввійшли та чи є інтернет. Потім спробуйте ще раз.
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = Ще раз
signed-out-why = Причина: { $why }
signed-out-trying = Вхід…
signed-out-close = Закрити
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

library-favorites = Обране
library-games = Ігри
library-no-match = Ігор не знайдено
library-add = + Додати
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = У грі
library-scanning-tag = [ Пошук ]
library-scanning = Шукаємо встановлені ігри
library-scanning-body = Звіряємо ігри у ваших лаунчерах із каталогом.
library-empty-tag = [ Немає ігор ]
library-empty = Встановлених ігор не знайдено
library-empty-body = Impulse перевіряє, чи є у вас ігри з трейнерами в Steam, Epic, GOG, Ubisoft, Xbox, Rockstar та EA.
library-source-exe = EXE  { $file }
library-source-add = + Додати .exe
library-source-change = Змінити .exe
library-source-remove = Відв'язати .exe
library-source-trainer = Змінити трейнер...
library-source-own-trainer = Свій трейнер
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = Додати гру
picker-owned = Знайдено кілька ігор. Виберіть свою
picker-unowned = У каталозі немає збігів. Пошукайте за назвою
picker-in-library = { $store }  У бібліотеці
picker-prompt = Виберіть .exe гри
picker-trainer-title = Оберіть трейнер
picker-trainer = Спочатку інші магазини, потім за назвою: трейнер для іншої версії може не підійти
picker-in-use = Використовується
picker-find-title = Знайти гру
picker-find = Усі трейнери за назвою · ↑ ↓ обрати, Enter відкрити

## Cheats

cheats-failed-tag = [ Немає даних ]
cheats-failed = Список читів не завантажено
cheats-failed-body = Не вдалося завантажити список: { $why }. Impulse спробує ще раз, коли ви знову відкриєте гру.
cheats-filter = пошук модів
cheats-pinned = Закріплені
cheats-kept = Після першого завантаження список залишиться на диску.
cheats-notes = Прочитайте перед грою
cheats-no-trainer-tag = [ Без трейнера ]
cheats-no-trainer = Для { $game } ще немає трейнера
cheats-no-trainer-body = Для цієї гри ще немає трейнера. Щойно він з'явиться, Impulse позначить гру в бібліотеці.
cheats-other-store = Для цього магазину трейнера ще немає, але він є у версії з { $store }. Версії в різних магазинах можуть відрізнятися, тож він може не підійти.
cheats-use-trainer = Використати трейнер { $store }
cheats-other-trainer = Інший трейнер...
cheats-not-installed = Не встановлена · додайте гру, щоб користуватися модами
cheats-loading-tag = [ Завантаження ]
cheats-loading = Завантажуємо список читів
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } мод
    [few] { $shown } моди
    [many] { $shown } модів
   *[other] { $shown } мода
}
cheats-no-match = Модів не знайдено
cheats-updated = Гру оновлено
cheats-updated-body = Трейнер ще не підтримує цю версію гри. Деякі моди можуть не працювати, доки трейнер не оновлять.
cheats-set = Задати
cheats-set-done = OK
cheats-execute = Виконати
cheats-execute-done = Готово
cheats-save = Зберегти
# Optional selector: $count
cheats-saved = Збережено { $saved }
cheats-save-tip = Моди, які залишаться ввімкненими наприкінці сесії, автоматично ввімкнуться наступного разу.
cheats-reset = Скинути
cheats-no-collections = Немає колекцій
cheats-collect-tip = Збережіть у колекцію моди, які зараз увімкнено.
cheats-edit = Змінити
cheats-delete = Видалити
cheats-name-field = назва
cheats-cancel = Скасувати
cheats-name = Назва
cheats-icon = Значок
# Optional selector: $count
cheats-collection-mods = { $count ->
    [one] { $mods } мод
    [few] { $mods } моди
    [many] { $mods } модів
   *[other] { $mods } мода
}
cheats-edit-collection = Змінити колекцію
cheats-new-collection = Нова колекція
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = Натисніть клавіші
hotkeys-off = Вимк
hotkeys-in-game = У грі
hotkeys-global = Усюди
hotkeys-enabled = Гарячі клавіші
hotkeys-enabled-hint = гарячі клавіші трейнера під час гри
hotkeys-works-in = Де діють
hotkeys-works-in-hint = у режимі «У грі» клавіші діють, лише коли вікно гри активне
hotkeys-bind-hint = Esc скасувати · Bksp скинути · Del стерти
hotkeys-clash = { $keys } уже зайнято: { $name }
hotkeys-clash-overlay = { $keys } зарезервовано для оверлея
hotkeys-keep = Залишити обидва
hotkeys-rebind = Перепризначити
hotkeys-shared-tip = інший мод теж має цю гарячу клавішу: спрацюють обидва

## Trainer

trainer-none = Немає трейнера
trainer-mods = { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
}
trainer-from = Трейнер { $store }
trainer-version = v{ $version }
trainer-version-unknown = Версія невідома
trainer-not-installed = Не встановлена
trainer-update-pending = Оновлення ще немає
trainer-sessions = { $count ->
    [one] { $count } сесія
    [few] { $count } сесії
    [many] { $count } сесій
   *[other] { $count } сесії
}
trainer-played-min = { $count } хв у грі
# Optional selector: $count
trainer-played-hours = { $hours } год у грі

## Run

run-no-cheats = список читів не завантажено
run-preparing = Підготовка трейнера
run-launching = Запуск гри
run-waiting = Чекаємо на гру
run-attaching = Підключення трейнера
run-stopping = Зупинка трейнера
run-stop = Стоп
run-launch = Гра + трейнер
run-enter = Enter
run-session = Сесія
run-last-session = Остання сесія
run-active = Активно
run-hotkeys = Клавіші
run-idle = Запустіть трейнер, щоб користуватися модами
run-unconfirmed-title = Гру оновлено
run-unconfirmed-body = Трейнер ще не підтримує цю версію гри. Деякі моди можуть не працювати, доки трейнер не оновлять. Однаково запустити?
run-unconfirmed-skip = Запускати завжди
run-ask-cancel = Скасувати
run-unconfirmed-play = Однаково запустити
run-unconfirmed-ask = Питати після оновлення гри
run-unconfirmed-ask-hint = питати перед запуском, якщо версія гри новіша за ту, що підтримує трейнер
run-outside-title = Запустіть гру самі
run-outside-body = Цей трейнер підключається лише до гри, запущеної поза Impulse, а гру не запущено. Запустіть її, дочекайтеся завантаження, потім натисніть Гра + трейнер.
run-outside-start = Запустити гру
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = Телепорт не вдався: { $why }
map-failed-tag = [ Без карти ]
map-failed = Карта недоступна
map-failed-body = Не вдалося завантажити карту: { $why }.
map-title = Карта
map-none = Для цієї гри немає інтерактивної карти
map-link = Прив'язати карту
map-unlink = Відв'язати карту
map-link-title = Прив'язати карту
map-link-caption = Виберіть свою гру зі списку
map-link-empty = Не знайшли карт для гри з такою назвою.
map-refresh = Оновити
map-loading-tag = [ Завантаження ]
map-loading = Завантажуємо карту
map-loading-body = Після першого завантаження мітки й тайли залишаться на диску.
map-search = місце, група або ключове слово
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = Карту ще доповнюють: деяких міток може бракувати, а їхнє розташування може змінитися.
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = Знайдено
map-found-count = Знайдено
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = Позначити
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = Незнайдені
# map-back = Back to all groups
# map-on-map = On map
map-teleport = Телепорт
# map-teleportable-only = Teleportable only
map-teleport-here = Телепорт сюди
map-teleport-height = Висота телепорту
map-teleport-height-hint = Додається до висоти телепорту до міток і місць карти, в одиницях гри
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = Підтвердити
map-delete = Видалити
# outdated, English now: Add my pin here
map-add-pin = Додати мітку
map-my-pin = Моя мітка
map-my-pins = Мої мітки
# Optional selector: $count
map-pin-name = Моя мітка { $number }
map-name-field = назва мітки
map-note-field = нотатка
map-no-pins = Щоб додати мітку, клацніть правою кнопкою миші на карті.
map-regions = Регіони
map-layer-regions = Регіони
# Optional selector: $count
map-places = { $count ->
    [one] { $places } місце
    [few] { $places } місця
    [many] { $places } місць
   *[other] { $places } місця
}
map-no-matches = Нічого не знайдено. Спробуйте ввести назву групи або коротше слово.
# map-show-more = Show { $count } more
map-nearby = Поруч
map-copy = Копіювати
map-copied = Скопійовано
map-hide-group = Сховати на карті: { $group }
map-pin-hide = Сховати цю мітку
map-pin-unhide = Показати цю мітку
map-pin-move = Перенести
map-add-media = Додати медіа
map-hidden-pins = Сховані мітки
map-pin-drag = Перенесення: Alt + перетягнути
map-video = Відео
map-photo = Фото
map-layer-labels = Назви місць
map-layer-clusters = Об'єднувати мітки поруч
map-layer-mini-clusters = Також на мінікарті
map-layer-rises = Висоти поруч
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

overlay-dock-mods = Моди
overlay-dock-map = Карта
overlay-dock-session = Сесія
overlay-dock-minimap = Мінікарта
overlay-minimap-tag = [ Мінікарта ]
overlay-no-live-map = Без мінікарти
overlay-no-live-map-hint = Мінікарта показує, де ви, якщо для гри є карта, а запущений трейнер може визначити вашу позицію.
overlay-mode = Режим
overlay-mode-hint = у режимі «У грі» оверлей малюється просто в зображенні гри, якщо гра це дозволяє, і фокус лишається у гри
overlay-mode-over = Поверх гри
overlay-mode-in-game = У грі
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = Клавіша
overlay-hotkey-hint = комбінація з однієї клавіші та модифікаторів, яку не використовують інші програми чи моди; працює, лише коли вікно гри активне
overlay-minimap-hotkey = Клавіша мінікарти
overlay-minimap-hotkey-hint = показує або ховає мінікарту, лише коли вікно гри активне
overlay-zoom-in-hotkey = Мінікарта +
overlay-zoom-in-hotkey-hint = збільшує масштаб мінікарти, лише коли вікно гри активне
overlay-zoom-out-hotkey = Мінікарта −
overlay-zoom-out-hotkey-hint = зменшує масштаб мінікарти, лише коли вікно гри активне
overlay-exclusive-title = Ексклюзивний повний екран
overlay-exclusive-body = В ексклюзивному повноекранному режимі оверлей може не з'явитися, а гра може згорнутися. Щоб оверлей працював краще, виберіть віконний режим без рамки в налаштуваннях графіки гри.
overlay-exclusive-chip = Ексклюзивний екран: виберіть режим без рамки
overlay-exclusive-skip = Більше не показувати
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = питати, коли оверлей відкривається поверх гри в ексклюзивному повноекранному режимі

## Settings

settings = Налаштування
settings-appearance = Вигляд
settings-overlay = Оверлей
settings-hotkeys = Клавіші
settings-app = Програма
settings-resources = Ресурси
settings-plugins = Плагіни
settings-about = Про Impulse
accent = Акцент
accent-hint = колір позначок активного трейнера
sidebar = Бічна панель
sidebar-hint = що показувати перед назвою гри
sidebar-number = Номер
sidebar-thumbnail = Мініатюра
panels = Панелі
panels-hint = карта й сесія над модами або поряд із ними
panels-top = Зверху
panels-side = Збоку
# banner = Game banner
# banner-hint = The game's art behind its title
language = Мова
language-hint = мова інтерфейсу Impulse
language-system = Системна
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = Згортати в трей
close-to-tray-hint = закриття вікна ховає Impulse; вийти можна через значок у треї
hide-from-capture = Не показувати в записах
hide-from-capture-hint = вікна Impulse не буде на знімках екрана, записах і стрімах
hide-from-capture-inside = оверлей усередині гри — частина картинки гри: ховається лише вікно Impulse, а не те, що воно малює всередині гри
folder-path = шлях до папки
folder-select = Виберіть папку
# folder-choices = Found folders
settings-sounds = Звуки
sounds-toggle-on = Увімкнення
sounds-toggle-on-hint = тон підвищується, коли вмикаєте мод
sounds-toggle-off = Вимкнення
sounds-toggle-off-hint = тон знижується, коли вимикаєте мод
sounds-slider = Повзунки
sounds-slider-hint = клацання на кожній поділці, поки рухаєте повзунок
sounds-number = Числа
sounds-number-hint = клацання щоразу, коли змінюється число
sounds-button = Кнопки
sounds-button-hint = клацання під час виконання мода з кнопкою
sounds-selection = Вибір
sounds-selection-hint = звук, коли вибираєте інший варіант
sounds-listen = Прослухати
sounds-choose = Вибрати свій WAV-файл
sounds-reset = Повернути стандартний звук
sounds-refused = потрібен WAV-файл розміром до 1 МБ
sounds-prompt = Виберіть WAV-файл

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

remote = Пульт
remote-open = Пульт: керуйте Impulse з телефона
remote-switch = Доступ з телефона
remote-hint = керуйте Impulse з телефона в тій самій мережі
remote-address = Адреса
remote-address-hint = відскануйте QR-код камерою телефона. Код одноразовий і оновлюється кожні п'ять хвилин
remote-failed = не вдалося знайти мережеву адресу для підключення
remote-devices = Пристрої
remote-devices-hint = прив'язані телефони й браузери. Якщо забрати доступ, пристрій одразу від'єднається
remote-no-devices = пристроїв поки немає
remote-device = пристрій { $number }
remote-unknown-device = Браузер
remote-revoke = Забрати доступ
remote-trust = HTTP без шифрування: будь-хто в цій мережі може бачити, що передається. Користуйтеся пультом лише в мережах, яким довіряєте.
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = Якщо телефон не підключається
remote-tip-network = Підключіть телефон до тієї ж мережі, що й ПК. Не використовуйте мобільний інтернет, гостьовий Wi-Fi чи VPN.
remote-tip-firewall = Брандмауер Windows може заблокувати Impulse без попередження, особливо в загальнодоступній мережі. Змініть тип мережі на приватний або додайте Impulse до дозволених програм: Безпека Windows > Брандмауер і захист мережі > Дозволити роботу з програмою через брандмауер.
remote-tip-isolation = Деякі роутери не дають пристроям у Wi-Fi бачити одне одного. Вимкніть ізоляцію AP або клієнтів у налаштуваннях роутера чи спробуйте іншу мережу.
remote-note-changed = Список змінився. Спробуйте ще раз.
remote-note-not-live = Спершу запустіть гру.
remote-note-busy = Уже запущено іншу сесію або трейнер ще недоступний.
remote-note-nothing-on = Спершу ввімкніть хоча б один мод.
remote-note-name = Спершу назвіть колекцію.
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = Встановити
plugins-install-hint = виберіть папку або .zip із manifest.json і підтвердьте, до яких адрес плагін матиме доступ
plugins-folder = Папка
plugins-zip = ZIP
plugins-pick-folder = Виберіть папку плагіна
plugins-pick-zip = Виберіть .zip плагіна
plugins-none = плагінів немає
plugins-approve-title = Встановити { $name } { $version }?
plugins-replaces = замінює версію { $version }
plugins-hosts = Завантажує з
plugins-links = Відкриває посилання на
plugins-no-hosts = немає
plugins-new = Новий
plugins-sandbox = Плагін працює в пісочниці й має доступ лише до вказаних адрес. Встановлюйте лише плагіни, яким довіряєте.
plugins-approve = Дозволити
plugins-cancel = Скасувати
plugins-version = версія { $version } · { $size } на диску
plugins-remove = Видалити
plugins-value = значення

## Resources

media-pictures = Зображення
media-pictures-hint = обкладинки ігор і фото на мітках
media-tiles = Тайли карт
media-tiles-hint = фрагменти карт, які ви відкривали
media-videos = Відео
media-videos-hint = відео на мітках
resources-reading = Рахуємо обсяг...
resources-in-use = Зайнято
resources-in-use-hint = усе, що Impulse зберігає на цьому ПК
resources-clear = Очистити
resources-on-restart = Після перезапуску
resources-clears-on-restart = Очиститься після перезапуску
resources-clear-caches = Очистити весь кеш
resources-clear-caches-hint = ваші дані зі списку нижче збережуться
resources-clear-all = Очистити все
resources-limit = Ліміт медіа
resources-limit-hint = якщо медіафайли займають більше місця, ніж дозволено, першими видаляються ті, які найдовше не відкривали
resources-limit-500m = 500 МБ
resources-limit-1g = 1 ГБ
resources-limit-2g = 2 ГБ
resources-limit-5g = 5 ГБ
resources-limit-none = Без ліміту
resources-kept = Ваші дані
resources-progress = Прогрес на картах
resources-progress-hint = знайдені та власні мітки
resources-hotkeys = Гарячі клавіші
resources-hotkeys-hint = призначені вами комбінації клавіш
resources-logs = Логи
resources-logs-hint = до двох файлів; записи можна переглянути в розділі «Лог»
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
log-filter = пошук у записах
log-follow = Автопрокрутка
log-copy-all = Копіювати все
log-copy = Копіювати { $count }
log-copied = Скопійовано
log-clear = Очистити
log-folder = Папка
log-detail-empty = Виберіть рядок, щоб прочитати й виділити весь запис

## About

about-version = Версія { $version }
about-tagline = Безкоштовно і з відкритим кодом
about-intro = Impulse робить одна людина у вільний час. Він безкоштовний і має відкритий вихідний код. Зірка на GitHub, звіт про помилку чи чашка кави допомагають проєкту жити.
about-github = GitHub
about-github-hint = читайте код, стежте за релізами й поставте зірку, щоб проєкт знаходили частіше
about-star = Зірка
about-discord = Discord
about-discord-hint = поставте запитання, попросіть гру чи функцію, поспілкуйтеся з іншими користувачами
about-join = Приєднатися
about-bug = Знайшли помилку?
about-bug-hint = створіть issue: що сталося і чого ви очікували. Допоможе Лог із рядка стану
about-report = Повідомити
about-support = Підтримати Impulse
about-support-hint = безкоштовно і з відкритим кодом: чашка кави оплачує час, який іде на кожне оновлення
about-coffee = Почастувати кавою
about-contact = Контакт
about-contact-hint = усе інше або особисте питання: { $address }
about-email = Пошта
alpha = Альфа
plugins-alpha-hint = плагіни експериментальні: формат може змінитися, а плагін може перестати працювати після оновлення
remote-copy = скопіювати адресу

## Updates

update-title = Оновлення
update-state-idle = версія { $version }
update-state-current = у вас остання версія, { $version }
update-state-skipped = версія { $version } пропущена: Перевірити запропонує її знову
update-state-checking = перевіряємо оновлення...
update-state-available = доступна версія { $version }
update-state-downloading = завантажуємо { $version }...
update-state-ready = версія { $version } готова: перезапустіть Impulse, щоб встановити її
update-check-failed = не вдалося зв'язатися зі списком релізів
update-install-failed = не вдалося встановити оновлення
update-check = Перевірити
update-changelog = Що нового
update-channel = Канал оновлень
update-channel-hint = пре-релізи приходять раніше й можуть бути нестабільними; повернення на стабільний канал ніколи не знижує версію
update-channel-stable = Стабільний
update-channel-pre = Пре-реліз
update-auto = Перевіряти оновлення
update-auto-hint = під час запуску й раз на кілька годин; запитується лише список релізів, нічого про вас не надсилається
update-title-available = Доступне оновлення
update-title-new = Що нового в { $version }
update-from-to = з { $current } на { $latest }
update-later = Пізніше
update-skip = Пропустити цю версію
update-restart = Перезапустити
update-close = Закрити
update-busy = працює трейнер: оновлення встановиться, коли ви закриєте Impulse
update-no-notes = опису релізу немає
update-chip-available = Оновлення { $version }
update-chip-downloading = Завантаження...
update-chip-ready = Перезапуск для оновлення
update-changelog-hint = що змінилося в кожній версії
update-open = Відкрити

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

wand-store-maps = Карти
wand-store-maps-hint = мітки, регіони та значки
wand-store-catalog = Каталог
wand-store-catalog-hint = список ігор та ім'я вашого облікового запису
wand-store-trainers = Трейнери
wand-store-trainers-hint = списки читів
wand-store-trainer-files = Файли трейнерів
wand-store-trainer-files-hint = DLL трейнерів із CDN
wand-store-browser = Браузер
wand-store-browser-hint = кеш WebView2
wand-folder = Папка Wand
wand-folder-hint = звідси Impulse бере файли трейнерів
wand-folder-empty = у цій папці немає файлів трейнерів Wand
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = Папку Wand не вибрано
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = Випробування
wand-category-enemies = Вороги
wand-category-game = Гра
wand-category-inventory = Інвентар
wand-category-physics = Фізика
wand-category-player = Гравець
wand-category-stats = Показники
wand-category-teleport = Телепорт
wand-category-vehicles = Транспорт
wand-category-weapons = Зброя
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = Відкрийте Wand і ввійдіть в обліковий запис
# outdated, English now: you are not signed in to Wand
wand-not-installed = Wand не налаштовано на цьому комп'ютері. Установіть Wand, відкрийте його та ввійдіть
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = перевірка з'єднання з Wand теж не вдалася. Перевірте підключення, налаштування VPN або проксі
wand-probe-ok = перевірка з'єднання з Wand пройшла, але запит до API не вдався з невідомої причини
wand-proxy-missing = у папці Wand немає GameLauncher.exe, оновіть Wand або вкажіть його поточну папку
wand-proxy-failed = не вдалося підготувати гру до запуску без античита
wand-proxy-restart = античит гри запущено: закрийте гру та запустіть її з трейнером
wand-service-silent = служба Wand не відповіла, оновіть Wand або вкажіть його поточну папку
wand-activate-unsupported = цьому трейнеру потрібен власний спосіб завантаження Wand, його поки не підтримано
wand-trainer-file-missing = файл трейнера не знайдено (404): відкрийте гру знову чи запустіть трейнер один раз у Wand

## Panel

panel-brand = Impulse · Пульт
panel-no-game = Гру не відкрито
panel-dock-no-run = Не в грі
panel-drawer-close = Закрити
panel-search-clear = Очистити пошук
panel-link-open = Онлайн
panel-link-connecting = Підключення
panel-link-lost = Офлайн
panel-connection-title = Підключення
panel-connection-close = Закрити панель підключення
panel-connection-pairing = Щоб прив'язати ще один пристрій, натисніть значок телефона вгорі вікна Impulse на ПК. Відскануйте QR-код пристроєм, який хочете підключити.
panel-connection-follows = Мова й акцентний колір тут такі самі, як в Impulse.
panel-placeholder-refused = Не вдалося прив'язати пристрій
panel-placeholder-refused-body = Код уже використано, він більше не діє або було забагато спроб. Ще раз відскануйте QR-код в Impulse.
panel-placeholder-outdated = Оновіть сторінку
panel-placeholder-outdated-body = Impulse оновився. Ця сторінка ще зі старої версії.
panel-placeholder-reload = Оновити
panel-placeholder-offline = Немає підключення
panel-placeholder-offline-body = Відкрийте Impulse на ПК і натисніть значок телефона вгорі вікна. Увімкніть доступ з телефона й відскануйте QR-код. Цей пристрій і ПК мають бути в одній мережі.
panel-placeholder-connecting = Підключаємося до Impulse
panel-placeholder-pick = Виберіть гру
panel-placeholder-pick-body = Гру не відкрито. Виберіть гру в бібліотеці.
panel-placeholder-browse = Відкрити бібліотеку
panel-library-title = Бібліотека
panel-library-close = Закрити бібліотеку
panel-library-count = { $count ->
    [one] { $count } гра
    [few] { $count } гри
    [many] { $count } ігор
   *[other] { $count } гри
}
panel-library-search = Пошук ігор
panel-library-playing = У грі
panel-library-favorites = Обране
panel-library-all = Усі ігри
panel-library-open = Відкрита
panel-library-no-match = Немає ігор за запитом «{ $query }»
panel-library-empty = Бібліотека порожня.
panel-game-start = Запустити гру й трейнер
panel-game-stop = Зупинити трейнер
panel-game-favorite = Додати до обраного
panel-game-unfavorite = Прибрати з обраного
panel-run-idle = Не запущено
panel-run-starting = Запускаємо
panel-run-live = Трейнер активний
panel-run-stopping = Зупиняємо
panel-run-failed = Не вдалося запустити
panel-sheet-none = Трейнера ще немає
panel-sheet-none-body = Для цієї гри ще немає трейнера. Щойно він з'явиться, Impulse позначить гру в бібліотеці.
panel-sheet-pending = Завантажуємо список читів
panel-sheet-failed = Список читів не завантажено
panel-sheet-search = Пошук модів
panel-sheet-start-first = Запустіть гру, щоб користуватися модами.
panel-sheet-no-match = Немає модів за запитом «{ $query }»
panel-sheet-matches = { $count ->
    [one] { $count } збіг
    [few] { $count } збіги
    [many] { $count } збігів
   *[other] { $count } збігу
}
panel-sheet-end = Кінець · { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
}
panel-section-mods = { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
}
panel-section-mods-on = { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
} · { $on }/{ $toggles } активно
panel-cheat-pin = Закріпити «{ $name }»
panel-cheat-unpin = Відкріпити «{ $name }»
panel-actions-reset = Скинути
panel-actions-collect = Колекція
panel-actions-forget = Видалити колекцію «{ $name }»
panel-collect-title = Нова колекція
panel-collect-tip = Збережіть у колекцію моди, які зараз увімкнено.
panel-collect-name = Назва
panel-collect-cancel = Скасувати
panel-collect-save = Зберегти
panel-collect-close = Закрити
panel-control-press = Активувати
panel-control-apply = Застосувати
panel-control-value = { $name }: значення
panel-control-decrease = Зменшити значення «{ $name }»
panel-control-increase = Збільшити значення «{ $name }»
panel-control-no-options = Немає варіантів
