## Shared

off = Вимк
on = Увімк
decrease = Зменшити
increase = Збільшити
reveal = Показати пароль
# previous = Previous
# next = Next
close = Закрити
# cancel = Cancel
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
failure-no-browser = не встановлено Microsoft Edge WebView2 Runtime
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
failure-elevated = гру запущено від імені адміністратора: перезапустіть Impulse від імені адміністратора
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
page-admin = Запущено від імені адміністратора: ігри, запущені так само, теж підключаться
page-overlay = Оверлей
page-star = Обране
page-folder = Відкрити папку гри
page-launcher = Відкрити в { $launcher }
page-source = Параметри гри
page-overlay-default = Оверлей: як у налаштуваннях
page-overlay-in-game = Оверлей: у грі
page-overlay-over = Оверлей: поверх гри
page-overlay-off = Оверлей: вимкнено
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
disclaimer-lead = Impulse є неофіційною програмою для вашого облікового запису { $sources }. Розробники { $sources } не створювали й не схвалювали її.
disclaimer-does = Що робить Impulse
disclaimer-does-sign-in = Входить у ваш обліковий запис.
disclaimer-does-ask = Отримує ваші ігри, трейнери й карти з { $sources }.
disclaimer-does-download = Завантажує відсутні компоненти, лише коли ви натискаєте «Завантажити».
disclaimer-does-local = Зберігає дані входу й налаштування на цьому ПК.
disclaimer-not = Чого Impulse не робить
disclaimer-not-password = Не зберігає ваш пароль і нікуди його не надсилає, крім { $sources }.
disclaimer-not-change = Не змінює ваш обліковий запис і програму { $sources }.
disclaimer-not-analytics = Не збирає аналітику й не надсилає жодних даних про вас своїм розробникам.
disclaimer-risk = За трейнери в мережевих іграх можуть заблокувати. Використовуйте їх на власний ризик.
disclaimer-accept = Погоджуюся
disclaimer-exit = Вийти
signed-out-title = Не вдалося увійти
signed-out-body = Impulse не зміг увійти в { $sources }. Поки вхід не вдасться, трейнери не завантажаться. Перевірте, чи цю програму встановлено на ПК, чи ви в неї ввійшли та чи є інтернет. Потім спробуйте ще раз.
signed-out-no-browser = Impulse звертається до { $sources } через Microsoft Edge WebView2 Runtime, але його не встановлено на цьому ПК. Установіть його й спробуйте ще раз. Без цього трейнери не завантажаться.
signed-out-get-browser = Завантажити WebView2
signed-out-retry = Ще раз
signed-out-why = Причина: { $why }
signed-out-trying = Вхід…
signed-out-close = Закрити
signed-out-form-title = Вхід
signed-out-unofficial = Неофіційний вхід
signed-out-form-body = Impulse не є програмою { $sources }. Ваш пароль передається лише в { $sources } і не зберігається.
signed-out-login = Пошта або логін
signed-out-password = Пароль
signed-out-sign-in = Увійти
signed-out-confirm = Підтвердьте в невеликому вікні, що ви людина
signed-out-no-account = Немає облікового запису?
signed-out-sign-up = Створити
signed-out-reset = Забули пароль?
setup-title = Компоненти
setup-title-missing = Бракує компонентів
setup-body = Вони потрібні Impulse для входу й запуску трейнерів.
setup-missing = Немає на цьому ПК
setup-download = Завантажити
setup-update = Оновити до { $version }
setup-cancel = Скасувати
setup-retry = Спробувати ще раз
setup-why = Причина: { $why }
setup-installing = Установлення…
setup-progress = { $done } з { $total } МБ
setup-progress-open = { $done } МБ
setup-check = Перевірити оновлення
setup-checking = Перевірка…
setup-current = Усе актуальне
setup-open = Відкрити
page-minimize = Згорнути
page-maximize = Розгорнути
page-restore = Відновити

## Library

library-favorites = Обране
library-games = Ігри
library-no-match = Ігор не знайдено
library-add = + Додати
library-add-game = Додати гру
library-resize = Змінити розмір списку ігор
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
library-source-version = Версія
library-version-row = { $date } · { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
}
library-version-latest = { $date } · { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
} · остання
library-version-loading = Завантаження...
library-version-none = Версій не вказано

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
cheats-pin = Закріпити
cheats-unpin = Відкріпити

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
run-elevate-title = Гру запущено від імені адміністратора
run-elevate-body = Щоб підключитися до гри разом із гарячими клавішами та оверлеєм, Impulse теж потрібно запустити від імені адміністратора.
run-elevate-restart = Перезапустити від імені адміністратора
run-rival-wait = Чекаємо на закриття { $app }
run-rival-close = Закрити { $app }
run-rival-elevated = Програму { $app } запущено від імені адміністратора: закрийте її самі й запустіть гру знову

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
# map-tour = Map tour
# map-data = Data
# map-import-from = Import from { $source }
map-loading-tag = [ Завантаження ]
map-loading = Завантажуємо карту
map-loading-body = Після першого завантаження мітки й тайли залишаться на диску.
map-search = місце, група або ключове слово
map-search-in = пошук тут
map-search-key = Ctrl F
map-search-clear = Очистити пошук
map-unfinished = Карту ще доповнюють: деяких міток може бракувати, а їхнє розташування може змінитися.
map-view = Показ
map-view-everything = Усе
map-view-nothing = Нічого
map-view-custom = Вибране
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
map-found = Знайдено
map-found-count = Знайдено
map-found-in = Знайдено · { $group }
map-found-percent = · { $percent }%
# outdated, English now: Mark as found
map-mark-found = Позначити
map-mark-all-found = Позначити всі як знайдені
map-clear-found = Очистити знайдені
map-unfound = Незнайдені
map-back = Назад до всіх груп
map-on-map = На карті
map-teleport = Телепорт
map-teleportable-only = Лише з телепортом
map-teleport-here = Телепорт сюди
map-teleport-height = Висота телепорту
map-teleport-height-hint = Додається до висоти телепорту до міток і місць карти, в одиницях гри
map-pin-here = Мітка тут
map-pin-shot = Мітка тут зі знімком
# map-confirm-teleport = Confirm teleport
# map-delete-pin = Delete pin
# map-delete-pin-hint = Removes it from My pins
# map-confirm-delete = Confirm delete
# map-confirm-delete-hint = Press again to delete it for good
map-add-pin = Додати свою мітку тут
map-my-pin = Моя мітка
map-my-pins = Мої мітки
# Optional selector: $count
map-pin-name = Моя мітка { $number }
map-name-field = назва мітки
map-note-field = нотатка
map-no-pins = Щоб додати мітку, клацніть правою кнопкою миші на карті.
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
map-show-more = Показати ще { $count }
map-nearby = Поруч
map-copy = Копіювати
map-copied = Скопійовано
# outdated, English now: Hide all { $group } on the map
map-hide-group = Сховати на карті: { $group }
# map-hide-group-hint = Bring it back with On map in its list
# map-this-pin = This pin
map-pin-hide = Сховати цю мітку
# map-pin-hide-hint = Off the map and out of the counts
map-pin-unhide = Показати цю мітку
# map-pin-unhide-hint = Back on the map and in the counts
# map-pin-copy = Make my own copy
# map-pin-copy-hint = Hides the original and puts your copy in its group
map-add-media = Додати медіа
# map-media-remove = Remove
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
map-open = Відкрити карту
map-sidebar = Перемкнути бічну панель
map-media = Медіа
map-follow = Стежити за гравцем
map-zoom-in = Наблизити
map-zoom-out = Віддалити
map-layers = Шари
map-style = Стиль карти
map-show-on-map = Показати на карті
map-more = Ще
map-keys-game = Коли вікно гри активне
map-pin-off = Запустіть гру, щоб поставити мітку там, де ви стоїте
map-follow-off = Запустіть гру, щоб увімкнути стеження
map-teleport-off = Запустіть гру, щоб телепортуватися
map-this-spot = Це місце
map-pin-name-new = Моя мітка { $number }
map-teleported = Телепортовано
map-pin-deleted = Мітку видалено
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
map-keys-map = На карті
map-find = Пошук
map-sidebar-key = Ctrl B
map-follow-key = F
map-found-key = M
map-teleport-key = T
# map-media-turn = Switch media
# map-media-turn-key = Shift ← →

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
overlay-unavailable = Оверлей у грі недоступний
overlay-unavailable-body = Схоже, оверлей у грі для цієї гри під Proton недоступний. Натомість скористайтеся пультом: на телефоні або в браузері оверлея Steam (Shift+Tab).
overlay-unavailable-off = Вимкнути оверлей для цієї гри
overlay-unavailable-ok = OK
overlay-hotkey = Клавіша
overlay-hotkey-hint = комбінація з однієї клавіші та модифікаторів, яку не використовують інші програми чи моди; працює, лише коли вікно гри активне
overlay-minimap-hotkey = Клавіша мінікарти
overlay-minimap-hotkey-hint = показує або ховає мінікарту, лише коли вікно гри активне
overlay-zoom-in-hotkey = Мінікарта +
overlay-zoom-in-hotkey-hint = збільшує масштаб мінікарти, лише коли вікно гри активне
overlay-zoom-out-hotkey = Мінікарта −
overlay-zoom-out-hotkey-hint = зменшує масштаб мінікарти, лише коли вікно гри активне
# overlay-settings = Overlay settings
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
banner = Банер гри
banner-hint = зображення гри за її назвою
language = Мова
language-hint = мова інтерфейсу Impulse
language-system = Системна
language-option = { $name } ({ $percent }%)
language-override = Перевизначено
language-folder = Відкрити папку
language-folder-tip = Відкрити папку з файлами перекладів
language-export = Експортувати
language-export-tip = Зберегти файл цієї мови, щоб перекласти відсутнє; наявний не перезаписується
language-reload = Перезавантажити
language-reload-tip = Перезавантажити файли перекладів із диска
close-to-tray = Згортати в трей
close-to-tray-hint = закриття вікна ховає Impulse; вийти можна через значок у треї
hide-from-capture = Не показувати в записах
hide-from-capture-hint = вікна Impulse не буде на знімках екрана, записах і стрімах
hide-from-capture-inside = оверлей усередині гри — частина картинки гри: ховається лише вікно Impulse, а не те, що воно малює всередині гри
folder-path = шлях до папки
folder-select = Виберіть папку
folder-choices = Знайдені папки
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

look-preset = Пресети
look-preset-hint = Завантажити або зберегти вигляд
look-preset-default = Стандартний
look-preset-web = Веб
look-name = Назва
look-save = Зберегти
look-rename = Перейменувати
look-delete = Видалити
look-refused-name = Введіть назву
look-refused-full = Забагато збережених виглядів: видаліть один
look-refused-big = Завеликий для збереження
look-accent-auto = Авто
look-mode = Режим
look-mode-hint = Темний або світлий
look-mode-dark = Темний
look-mode-light = Світлий
look-style = Стиль
look-style-hint = М'який або HUD із великими літерами та рамками
look-style-soft = М'який
look-style-hud = HUD
look-surface = Поверхня
look-surface-hint = Як панелі лежать поверх сторінки
look-surface-flat = Пласка
look-surface-subtle = Легка
look-surface-glass = Скло
look-stage = Тло
look-stage-hint = Що розташовано позаду всього
look-stage-plain = Однотонне
look-stage-clean = Чисте
look-stage-noisy = Зернисте
look-stage-grid = Сітка
look-stage-image = Зображення
look-stage-video = Відео
look-media = Файл
look-media-none = Файл не вибрано
look-media-choose = Вибрати файл
look-blur = Розмиття
look-blur-hint = Поверх зображення, у px
look-fps = Макс. fps
look-fps-hint = Кадрів за секунду для відео
look-dim = Затемнення
look-dim-hint = Наскільки перекривається кольором сторінки
look-density = Щільність
look-density-hint = Скільки місця займають елементи
look-density-compact = Компактна
look-density-comfortable = Зручна
look-density-spacious = Простора
look-motion = Анімація
look-motion-hint = Скільки руху в інтерфейсі
look-motion-none = Вимкнено
look-motion-reduced = Зменшена
look-motion-full = Повна
look-theme = Тема
look-layout = Макет
look-color = Колір
look-details = Деталі
look-advanced = Додатково
look-lightness = Світлота акценту
look-lightness-hint = Наскільки світлий вибраний колір
look-chroma = Насиченість акценту
look-chroma-hint = Наскільки яскравий колір
look-hue = Відтінок акценту
look-hue-hint = Положення на колірному колі
look-contrast = Контраст
look-contrast-hint = Наскільки чітко виділяються текст і межі
look-ground = Основа
look-ground-hint = Світлота сторінки
look-lift = Підняття
look-lift-hint = Наскільки панелі виділяються над сторінкою
look-pop-lift = Підняття меню
look-pop-lift-hint = Те саме для меню й діалогів
look-tint = Тонування
look-tint-hint = Домішка акцентного кольору в сірих тонах
look-veil = Вуаль
look-veil-hint = Власний колір поверх того, що позаду
look-frost = Матовість
look-frost-hint = Розмиття позаду, у px
look-pop-veil = Вуаль меню
look-pop-veil-hint = Те саме для меню й діалогів
look-pop-frost = Матовість меню
look-pop-frost-hint = І розмиття позаду них
look-lens = Лінза
look-lens-hint = Наскільки край викривляє фон позаду
look-radius = Заокруглення
look-radius-hint = Радіус кутів, у px
look-text = Розмір тексту
look-text-hint = Основний текст, у px
look-nose = Хвостик
look-nose-hint = Спливне вікно вказує на свій елемент
look-font = Шрифт інтерфейсу
look-mono = Моноширинний шрифт
look-font-default = Стандартний
look-font-list = Установлені шрифти
look-colors = Кольори
look-colors-hint = #RRGGBB, порожнє значення вираховується автоматично
look-color-page = Сторінка
look-color-text = Текст
look-color-success = Успіх
look-color-warning = Попередження
look-color-danger = Небезпека
look-color-info = Інфо
look-color-unset = Авто
look-file = Файл теми
look-file-hint = Вигляд у форматі JSON
look-copy = Копіювати JSON
look-paste = Вставити JSON
look-reset = Скинути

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
remote-blocked = Брандмауер Windows блокує телефони
remote-blocked-body = Дозвольте роботу Impulse у приватних мережах: Windows запитає права адміністратора.
remote-allow = Дозволити в брандмауері
remote-allowing = Чекаємо на відповідь Windows
remote-allow-failed = Правило брандмауера не додано: деталі в розділі «Лог».
remote-public = Ця мережа загальнодоступна
remote-public-body = У загальнодоступній мережі Windows блокує телефони: зробіть її приватною, якщо довіряєте їй.
remote-network-settings = Параметри мережі
remote-tips = Якщо телефон не підключається
remote-tip-network = Підключіть телефон до тієї ж мережі, що й ПК. Не використовуйте мобільний інтернет, гостьовий Wi-Fi чи VPN.
remote-tip-firewall = Брандмауер Windows може заблокувати Impulse без попередження, особливо в загальнодоступній мережі. Змініть тип мережі на приватний або додайте Impulse до дозволених програм: Безпека Windows > Брандмауер і захист мережі > Дозволити роботу з програмою через брандмауер.
remote-tip-isolation = Деякі роутери не дають пристроям у Wi-Fi бачити одне одного. Вимкніть ізоляцію AP або клієнтів у налаштуваннях роутера чи спробуйте іншу мережу.
remote-note-changed = Список змінився. Спробуйте ще раз.
remote-note-not-live = Спершу запустіть гру.
remote-note-busy = Уже запущено іншу сесію або трейнер ще недоступний.
remote-note-nothing-on = Спершу ввімкніть хоча б один мод.
remote-note-name = Спершу назвіть колекцію.
remote-note-full = Забагато колекцій для цього трейнера.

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

help = Довідка
help-filter = пошук у довідці
help-tour = Огляд
help-start = Почати
help-no-match = Нічого не знайдено: запитайте в Discord
tour-next = Далі
tour-done = Готово
tour-back = Назад
tour-skip = Пропустити крок
tour-exit = Завершити огляд
tour-missing = Цього елемента немає на екрані: пропустіть крок або завершіть огляд.
tour-onboarding-title = Початок роботи
tour-onboarding-keywords = старт початок основи огляд знайомство де що
tour-onboarding-search = Тут можна знайти будь-яку гру з трейнером або натиснути Ctrl K будь-де у програмі.
tour-onboarding-add = Гри немає у списку? Додайте її тут, вибравши .exe-файл.
tour-onboarding-links = Приєднуйтеся до нашого Discord, щоб стежити за новинами, повідомляйте про помилки на GitHub або підтримайте Impulse як спонсор.
tour-onboarding-log = Щось пішло не так? Причину видно тут, у лозі. Додайте його, коли повідомлятимете про помилку.
tour-onboarding-hotkey = Хочете іншу клавішу? Натисніть на гарячу клавішу мода й укажіть потрібну комбінацію.
tour-onboarding-hotkeys = Гарячі клавіші працюють, поки запущено гру. Щоб змінити комбінацію, відкрийте гру й натисніть на гарячу клавішу мода.
tour-onboarding-settings = Відкрийте «Налаштування», щоб налаштувати оверлей, клавіші, звуки, мову й вигляд Impulse.
tour-onboarding-remote = Керуйте модами з телефона або з браузера в оверлеї Steam.
tour-onboarding-help = Маєте запитання? Огляди й відповіді завжди тут, а ще їх відкриває F1.
# tour-map-title = The map
# tour-map-view = Choose what the map shows here, or save the filters you set as a view and come back to them in one click. Packs can bring views of their own.
# tour-map-menus = Right-click a row to show only that group, mark all its pins found, or edit a group you made. Right-click the map to add your own pin there, or to teleport there where the trainer can.
# tour-map-layers = Change the map's style and choose what it shows.
# tour-map-more = This menu holds pins at your position, packs and the map's keys. Open it to go on.
# tour-map-pin-here = While the game runs, drop a pin where you stand, with a screenshot if you like. Both have hotkeys that work in the game too.
# tour-map-packs = Is the map out of date, or missing the small things? A pack from another player adds their pins, hides the ones gone from the game and moves the ones that drifted. Import one here, or export yours to share it. You can turn a pack off at any time, and your own pins stay as they are.
# tour-map-again = You can take this tour again from here at any time.
answer-missing-game-title = Моєї гри немає у списку
answer-missing-game-body = Impulse показує ігри, про які знають ваші лаунчери. Пошук (Ctrl K) знайде будь-яку гру з трейнером, а кнопка «Додати гру» дає змогу вказати .exe гри, установленої в іншому місці.
answer-missing-game-keywords = не знайдено немає список додати exe файл виявлення встановлені
answer-hotkeys-title = Гарячі клавіші не працюють
answer-hotkeys-body = Гарячі клавіші працюють, лише коли запущено трейнер. Перевірте в розділі «Налаштування» > «Клавіші», чи їх увімкнено. Режим «У грі» діє, лише коли вікно гри активне.
answer-hotkeys-keywords = гарячі клавіші клавіатура не працює
answer-overlay-title = Оверлей не з'являється
answer-overlay-body = В ексклюзивному повноекранному режимі оверлей може не з'являтися: перемкніть гру на віконний режим без рамки. У параметрах гри (⋯) можна перемикати оверлей між режимами «У грі» та «Поверх гри».
answer-overlay-keywords = оверлей hud не видно повний екран ексклюзивний без рамки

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
wand-folder-unset = відсутні файли трейнерів Wand
wand-part-files = Файли трейнерів
wand-part-files-site = Установіть Wand із його сайту й увійдіть там (рекомендовано)
wand-part-files-about = Файли Wand для запуску трейнерів, приблизно 70 МБ
wand-part-browser = WebView2 Runtime
wand-part-browser-about = Браузер Microsoft для входу в обліковий запис, приблизно 300 МБ
wand-files-unsigned = завантажений файл не має підпису WeMod
wand-browser-unfinished = інсталятор WebView2 не завершив роботу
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
wand-signed-out = ваша сесія Wand завершилася: увійдіть знову
wand-not-installed = ви не ввійшли у Wand
wand-login-refused = неправильні пошта, логін або пароль
wand-login-unchecked = перевірку безпеки не прийнято, спробуйте ще раз
wand-login-unfinished = перевірку безпеки не завершено, спробуйте ще раз
wand-form-google = Обліковий запис, створений через Google, ще не має пароля: скиньте його, щоб задати новий.
wand-form-wine = Або скопіюйте %APPDATA%\wemod із ПК на Windows, де виконано вхід у Wand, до ~/.local/share/impulse/Roaming/wemod і запустіть програму знову.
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
