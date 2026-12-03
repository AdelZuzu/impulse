## Shared

off = ปิด
on = เปิด
# decrease = Decrease
# increase = Increase
# reveal = Show password
# close = Close
# A number's marks: between thousands, before decimals.
number-group = ,
number-decimal = .

## Tray: Windows menu words

tray-open = เปิด Impulse
tray-stop = หยุดเทรนเนอร์
tray-overlay = โอเวอร์เลย์
tray-quit = ออก

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = ไม่มีการเชื่อมต่อ
# failure-no-browser = Microsoft Edge WebView2 Runtime is not installed
failure-signed-out = ออกจากระบบแล้ว
failure-not-found = ไม่พบ
failure-unsupported = ยังไม่รองรับ
failure-setup-needed = ขาดการตั้งค่า ดูที่ ตั้งค่า, แอป
failure-game-not-found = ไม่พบเกม
failure-launch-failed = ตัวเปิดเกมเริ่มเกมไม่ได้ ดูรายละเอียดในบันทึก
failure-not-started = เกมไม่เริ่มทันเวลา ตรวจตัวเปิดเกมแล้วลองใหม่
failure-not-running = เกมไม่ได้เริ่มทันเวลา เปิดเกมเองแล้วลองใหม่
failure-external-launch = เทรนเนอร์นี้ใช้ได้กับเกมที่เปิดเองเท่านั้น เปิดเกมก่อน แล้วกด เปิด + เชื่อม
failure-game-exited = เกมปิดก่อนที่เทรนเนอร์จะเข้าได้
failure-refused = ถูกปฏิเสธ
# failure-elevated = the game runs as administrator: restart Impulse as administrator
failure-protected = ระบบป้องกันของเกมไม่ให้เทรนเนอร์เข้า
failure-needs-64 = เทรนเนอร์ต้องใช้เกมบิลด์ 64 บิต เปิดบิลด์นั้น
failure-needs-32 = เทรนเนอร์ต้องใช้เกมบิลด์ 32 บิต เปิดบิลด์นั้น
failure-load-failed = เทรนเนอร์เข้าเกมไม่ได้ ดูรายละเอียดในบันทึก
failure-trainer-failed = เทรนเนอร์ไม่ทำงานในเกม ดูรายละเอียดในบันทึก
failure-restart = เกมรันอยู่แล้ว ปิดเกมก่อน แล้วเปิดจากที่นี่
failure-internal = เกิดข้อผิดพลาด ดูรายละเอียดในบันทึก
failure-place = { $why } ดูที่ ตั้งค่า, แอป

## Page

catalog-failed-tag = [ ไม่มีแคตตาล็อก ]
catalog-failed = ไม่มีแคตตาล็อกเกม
catalog-failed-body = ดาวน์โหลดไม่ได้: { $why } Impulse จะลองใหม่ตอนเริ่มครั้งหน้า
library-filter = กรอง
picker-filter = ชื่อเกม
# Optional selector: $count
page-search = ค้นหาจาก { $trainers } เทรนเนอร์
page-search-none = ค้นหาเทรนเนอร์
page-search-key = Ctrl K
page-add-game = เพิ่มเกม
page-get-on = รับบน { $store }
page-add-manually = เพิ่มเกมเอง...
page-signed-out = ยังไม่ได้ลงชื่อเข้าใช้
# page-admin = Running as administrator: games run as administrator attach too
page-overlay = โอเวอร์เลย์
page-star = ปักดาว
page-folder = เปิดโฟลเดอร์เกม
page-launcher = เปิดใน { $launcher }
page-source = ตัวเลือกเกม
page-overlay-default = โอเวอร์เลย์: ตามตั้งค่า
page-overlay-in-game = โอเวอร์เลย์: ในเกม
page-overlay-over = โอเวอร์เลย์: ทับเกม
# page-overlay-off = Overlay: off
page-custom = กำหนดเอง
page-live = ทำงาน
page-active = เปิด { $active }/{ $total }
page-idle = ว่าง
page-log = บันทึก
page-binding = กดปุ่ม · Esc ยกเลิก · Bksp ค่าเริ่มต้น
page-binding-unbind = กดปุ่ม · Esc ยกเลิก · Bksp ค่าเริ่มต้น · Del ถอดปุ่ม
page-hotkeys-on = ปุ่มลัด เปิด
page-hotkeys-off = ปุ่มลัด ปิด
disclaimer-title = ก่อนเริ่มใช้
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
disclaimer-accept = ยอมรับ
disclaimer-exit = ออก
signed-out-title = ลงชื่อเข้าใช้ไม่สำเร็จ
signed-out-body = Impulse ลงชื่อเข้าใช้ { $sources } ไม่ได้ ตรวจสอบว่าติดตั้งและลงชื่อเข้าใช้บนพีซีเครื่องนี้แล้ว และออนไลน์อยู่ แล้วลองใหม่ เทรนเนอร์จะโหลดไม่ได้จนกว่าจะใช้งานได้
# signed-out-no-browser = Impulse reaches { $sources } through Microsoft Edge WebView2 Runtime, and it is not installed on this PC. Install it, then try again. Trainers cannot load until it works.
# signed-out-get-browser = Get WebView2
signed-out-retry = ลองใหม่
signed-out-why = สาเหตุ: { $why }
signed-out-trying = กำลังลงชื่อเข้าใช้…
signed-out-close = ปิด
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

library-favorites = รายการโปรด
library-games = เกม
library-no-match = ไม่พบเกม
library-add = + เพิ่ม
# library-add-game = Add a game
# library-resize = Resize the game list
library-live = ทำงาน
library-scanning-tag = [ กำลังสแกน ]
library-scanning = กำลังค้นหาเกมที่ติดตั้ง
library-scanning-body = กำลังอ่านแคตตาล็อกเกมและตัวเปิดเกมของคุณ
library-empty-tag = [ ไม่มีเกม ]
library-empty = ไม่พบเกมที่ติดตั้ง
library-empty-body = Impulse ค้นหาใน Steam, Epic, GOG, Ubisoft, Xbox, Rockstar และ EA เพื่อหาเกมที่มีเทรนเนอร์
library-source-exe = EXE  { $file }
library-source-add = + เพิ่ม .exe
library-source-change = เปลี่ยน .exe
library-source-remove = ลบ .exe
library-source-trainer = เปลี่ยนเทรนเนอร์...
library-source-own-trainer = เทรนเนอร์ของตัวเอง
# library-source-version = Version
# library-version-row = { $date } · { $count } mods
# library-version-latest = { $date } · { $count } mods · latest
# library-version-loading = Loading...
# library-version-none = No versions listed

## Picker

picker-title = เพิ่มเกม
picker-owned = ตรงกับหลายเกม: เกมไหน?
picker-unowned = ไม่มีเกมในแคตตาล็อกที่ตรงกัน: ค้นหาด้วยชื่อ
picker-in-library = { $store }  อยู่ในคลัง
picker-prompt = เลือก .exe ของเกม
picker-trainer-title = เลือกเทรนเนอร์
picker-trainer = ร้านอื่นของเกมก่อน แล้วตามชื่อ: เทรนเนอร์ของบิลด์อื่นอาจใช้ไม่ได้
picker-in-use = ใช้อยู่
picker-find-title = ค้นหาเกม
picker-find = เทรนเนอร์ทั้งหมดตามชื่อ · ↑ ↓ เลือก, Enter เปิด

## Cheats

cheats-failed-tag = [ ไม่มีข้อมูล ]
cheats-failed = ยังไม่ได้ดาวน์โหลดรายการสูตรโกง
cheats-failed-body = ดาวน์โหลดไม่ได้: { $why } Impulse จะลองใหม่เมื่อคุณเปิดเกม
cheats-filter = กรองม็อด
cheats-pinned = ปักหมุด
cheats-kept = เก็บไว้ในดิสก์หลังดาวน์โหลดครั้งแรก
cheats-notes = อ่านก่อนเล่น
cheats-no-trainer-tag = [ ไม่มีเทรนเนอร์ ]
cheats-no-trainer = ยังไม่มีเทรนเนอร์สำหรับ { $game }
cheats-no-trainer-body = เกมนี้ยังไม่มีเทรนเนอร์ Impulse จะแจ้งในคลังของคุณทันทีที่มี
cheats-other-store = ร้านนี้ยังไม่มี แต่ฉบับ { $store } มี บิลด์อาจต่างกันในแต่ละร้าน จึงอาจใช้ไม่ได้
cheats-use-trainer = ใช้เทรนเนอร์ { $store }
cheats-other-trainer = เทรนเนอร์อื่น...
cheats-not-installed = ยังไม่ได้ติดตั้ง · เพิ่มเกมเพื่อใช้ม็อด
cheats-loading-tag = [ กำลังโหลด ]
cheats-loading = กำลังโหลดรายการสูตรโกง
# Optional selector: $count
cheats-shown = { $shown } ม็อด
cheats-no-match = ไม่มีม็อดที่ตรงกับตัวกรอง
cheats-updated = เกมอัปเดตแล้ว
cheats-updated-body = บิลด์นี้ใหม่กว่าที่เทรนเนอร์รองรับ ม็อดอาจใช้ไม่ได้จนกว่าจะอัปเดตเทรนเนอร์
cheats-set = ตั้งค่า
cheats-set-done = OK
cheats-execute = ใช้งาน
cheats-execute-done = ใช้แล้ว
cheats-save = บันทึก
# Optional selector: $count
cheats-saved = บันทึกแล้ว { $saved }
cheats-save-tip = ม็อดที่เปิดค้างไว้ตอนจบ จะเปิดอีกครั้งในรอบถัดไป
cheats-reset = รีเซ็ต
cheats-no-collections = ไม่มีชุด
cheats-collect-tip = เก็บม็อดที่เปิดอยู่ตอนนี้เป็นชุด
cheats-edit = แก้ไข
cheats-delete = ลบ
cheats-name-field = ชื่อ
cheats-cancel = ยกเลิก
cheats-name = ชื่อ
cheats-icon = ไอคอน
# Optional selector: $count
cheats-collection-mods = { $mods } ม็อด
cheats-edit-collection = แก้ไขชุด
cheats-new-collection = ชุดใหม่
# cheats-pin = Pin
# cheats-unpin = Unpin

## Hotkeys

hotkeys-press-keys = กดปุ่ม
hotkeys-off = ปิด
hotkeys-in-game = ในเกม
hotkeys-global = ทั้งระบบ
hotkeys-enabled = ปุ่มลัด
hotkeys-enabled-hint = ปุ่มลัดของเทรนเนอร์ระหว่างรัน
hotkeys-works-in = ใช้ได้ใน
hotkeys-works-in-hint = ในเกม: เฉพาะตอนเกมอยู่หน้าสุด
hotkeys-bind-hint = Esc ยกเลิก · Bksp ค่าเริ่มต้น · Del ถอดปุ่ม
hotkeys-clash = { $keys } ถูกใช้โดย { $name }
hotkeys-clash-overlay = { $keys } สงวนไว้สำหรับโอเวอร์เลย์
hotkeys-keep = เก็บทั้งสอง
hotkeys-rebind = กำหนดใหม่
hotkeys-shared-tip = สูตรโกงอื่นใช้ปุ่มลัดนี้ด้วย: ทำงานทั้งคู่

## Trainer

trainer-none = ไม่มีเทรนเนอร์
trainer-mods = { $count } ม็อด
trainer-from = เทรนเนอร์ { $store }
trainer-version = v{ $version }
trainer-version-unknown = ไม่ทราบเวอร์ชัน
trainer-not-installed = ยังไม่ได้ติดตั้ง
trainer-update-pending = รออัปเดต
trainer-sessions = { $count ->
    [one] { $count } เซสชัน
   *[other] { $count } เซสชัน
}
trainer-played-min = เล่น { $count } นาที
# Optional selector: $count
trainer-played-hours = เล่น { $hours } ชม.

## Run

run-no-cheats = ยังไม่ได้โหลดรายการสูตรโกง
run-preparing = กำลังเตรียมเทรนเนอร์
run-launching = กำลังเปิดเกม
run-waiting = รอเกม
run-attaching = กำลังโหลดเทรนเนอร์
run-stopping = กำลังหยุดเทรนเนอร์
run-stop = หยุด
run-launch = เปิด + เชื่อม
run-enter = เข้าเกม
run-session = เซสชัน
run-last-session = เซสชันล่าสุด
run-active = เปิดอยู่
run-hotkeys = ปุ่มลัด
run-idle = เทรนเนอร์ว่าง · ปุ่มควบคุมใช้ได้หลังเปิดเกม
run-unconfirmed-title = เกมอัปเดตแล้ว
run-unconfirmed-body = บิลด์นี้ใหม่กว่าที่เทรนเนอร์รองรับ ม็อดบางตัวอาจใช้ไม่ได้จนกว่าจะอัปเดตเทรนเนอร์ เล่นต่อไหม?
run-unconfirmed-skip = เล่นเสมอ
run-ask-cancel = ยกเลิก
run-unconfirmed-play = เล่นต่อ
run-unconfirmed-ask = ถามเมื่อเกมอัปเดต
run-unconfirmed-ask-hint = ถามก่อนเปิดเมื่อบิลด์ของเกมใหม่กว่าที่เทรนเนอร์รองรับ
run-outside-title = เปิดเกมเอง
run-outside-body = เทรนเนอร์นี้เชื่อมกับเกมที่เปิดนอก Impulse เท่านั้น และตอนนี้เกมไม่ได้รันอยู่ เปิดเกม รอจนโหลดเสร็จ แล้วกด เปิด + เชื่อม
run-outside-start = เปิดเกม
# run-elevate-title = Game runs as administrator
# run-elevate-body = Impulse has to run as administrator too to attach to it, its hotkeys and overlay included.
# run-elevate-restart = Restart as administrator
# run-rival-wait = Waiting for { $app } to close
# run-rival-close = Close { $app }
# run-rival-elevated = { $app } runs as administrator: close it yourself, then launch again

## Map

teleport-failed = เทเลพอร์ตไม่สำเร็จ: { $why }
map-failed-tag = [ ไม่มีแผนที่ ]
map-failed = ไม่มีแผนที่
map-failed-body = โหลดไม่ได้: { $why }
map-title = แผนที่
map-none = เกมนี้ไม่มีแผนที่แบบโต้ตอบ
map-link = เชื่อมแผนที่
map-unlink = ยกเลิกการเชื่อมแผนที่
map-link-title = เชื่อมแผนที่
map-link-caption = เกมนี้คือชื่อไหนในรายการนี้?
map-link-empty = ไม่มีแหล่งแผนที่ที่มีชื่อนี้
map-refresh = รีเฟรช
map-loading-tag = [ กำลังโหลด ]
map-loading = กำลังโหลดแผนที่
map-loading-body = หมุดและไทล์เก็บไว้ในดิสก์หลังครั้งแรก
map-search = ค้นหาสถานที่ กลุ่ม หรือคำ
# map-search-in = find here
# map-search-key = Ctrl F
# map-search-clear = Clear the search
map-unfinished = แผนที่ยังไม่เสร็จ: หมุดอาจขาดหรือขยับ
# map-view = View
# map-view-everything = Everything
# map-view-nothing = Nothing
# map-view-custom = Custom
# map-view-count = { $view } ({ $count })
map-found = พบแล้ว
map-found-count = พบแล้ว
# map-found-in = Found · { $group }
# map-found-percent = · { $percent }%
map-mark-found = ทำเครื่องหมายว่าพบ
# map-mark-all-found = Mark all as found
# map-clear-found = Clear found
map-unfound = ยังไม่พบ
# map-back = Back to all groups
# map-on-map = On map
map-teleport = เทเลพอร์ต
# map-teleportable-only = Teleportable only
map-teleport-here = เทเลพอร์ตมาที่นี่
map-teleport-height = ความสูงเทเลพอร์ต
map-teleport-height-hint = บวกเพิ่มกับความสูงเมื่อเทเลพอร์ตไปยังหมุดและจุดของแผนที่ ในหน่วยของเกม
# map-pin-here = Pin here
# map-pin-shot = Pin here with a shot
map-confirm = ยืนยัน
map-delete = ลบ
# outdated, English now: Add my pin here
map-add-pin = เพิ่มหมุดของฉัน
map-my-pin = หมุดของฉัน
map-my-pins = หมุดของฉัน
# Optional selector: $count
map-pin-name = หมุดของฉัน { $number }
map-name-field = ตั้งชื่อหมุดนี้
map-note-field = บันทึก
map-no-pins = คลิกขวาที่แผนที่เพื่อเพิ่ม
map-regions = ภูมิภาค
map-layer-regions = ภูมิภาค
# Optional selector: $count
map-places = { $places } สถานที่
map-no-matches = ไม่พบ ลองกลุ่มหรือคำที่สั้นลง
# map-show-more = Show { $count } more
map-nearby = ใกล้เคียง
map-copy = คัดลอก
map-copied = คัดลอกแล้ว
map-hide-group = ซ่อน { $group } บนแผนที่
map-pin-hide = ซ่อนหมุดนี้
map-pin-unhide = แสดงหมุดนี้
map-pin-move = ย้าย
map-add-media = เพิ่มสื่อ
map-hidden-pins = หมุดที่ซ่อน
map-pin-drag = Alt + ลาก เพื่อย้าย
map-video = วิดีโอ
map-photo = รูปภาพ
map-layer-labels = ชื่อสถานที่
map-layer-clusters = รวมหมุดที่อยู่ใกล้กัน
map-layer-mini-clusters = บนมินิแมพด้วย
map-layer-rises = ที่สูงใกล้เคียง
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

overlay-dock-mods = ม็อด
overlay-dock-map = แผนที่
overlay-dock-session = เซสชัน
overlay-dock-minimap = มินิแมพ
overlay-minimap-tag = [ มินิแมพ ]
overlay-no-live-map = ไม่มีแผนที่สด
overlay-no-live-map-hint = ตามผู้เล่นเมื่อเทรนเนอร์ที่วางตำแหน่งผู้เล่นได้รันในเกมที่มีแผนที่
overlay-mode = โหมด
overlay-mode-hint = ในเกม: โอเวอร์เลย์ถูกวาดในภาพของเกมเมื่อเกมรองรับ และเกมยังคงโฟกัสอยู่
overlay-mode-over = ทับเกม
overlay-mode-in-game = ในเกม
# overlay-unavailable = In-game overlay unavailable
# overlay-unavailable-body = Looks like the in-game overlay isn't available for this game under Proton. Use the remote panel instead: on your phone, or in the Steam overlay's browser (Shift+Tab).
# overlay-unavailable-off = Disable overlay for this game
# overlay-unavailable-ok = OK
overlay-hotkey = ปุ่มลัด
overlay-hotkey-hint = ปุ่มปรับเปลี่ยนกับหนึ่งปุ่ม ที่แอปและม็อดอื่นไม่ใช้ ใช้ได้เฉพาะตอนเกมอยู่หน้าสุด
overlay-minimap-hotkey = ปุ่มลัดมินิแมพ
overlay-minimap-hotkey-hint = แสดงหรือซ่อนมินิแมพ ใช้ได้เฉพาะตอนเกมอยู่หน้าสุด
overlay-zoom-in-hotkey = ซูมเข้ามินิแมพ
overlay-zoom-in-hotkey-hint = ขยายมินิแมพเข้าใกล้ ใช้ได้เฉพาะตอนเกมอยู่หน้าสุด
overlay-zoom-out-hotkey = ซูมออกมินิแมพ
overlay-zoom-out-hotkey-hint = ย่อมินิแมพให้ไกลออก ใช้ได้เฉพาะตอนเกมอยู่หน้าสุด
overlay-exclusive-title = เต็มจอแบบเอ็กซ์คลูซีฟ
overlay-exclusive-body = เกมนี้รันแบบเต็มจอเอ็กซ์คลูซีฟ โอเวอร์เลย์อาจไม่แสดง และเกมอาจย่อหน้าต่าง เพื่อผลลัพธ์ที่ดีที่สุด ให้เปลี่ยนเกมเป็นหน้าต่างไร้ขอบในการตั้งค่าภาพ
overlay-exclusive-chip = เต็มจอแบบเอ็กซ์คลูซีฟ: เปลี่ยนเกมเป็นหน้าต่างไร้ขอบ
overlay-exclusive-skip = ไม่ต้องแสดงอีก
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = ถามเมื่อโอเวอร์เลย์เปิดทับเกมที่เต็มจอแบบเอ็กซ์คลูซีฟ

## Settings

settings = ตั้งค่า
settings-appearance = หน้าตา
settings-overlay = โอเวอร์เลย์
settings-hotkeys = ปุ่มลัด
settings-app = แอป
settings-resources = ทรัพยากร
settings-plugins = ปลั๊กอิน
settings-about = เกี่ยวกับ
accent = สีเน้น
accent-hint = ใช้แสดงสถานะที่ทำงานเท่านั้น
sidebar = แถบข้าง
sidebar-hint = รายการนำหน้าของแถวเกม
sidebar-number = ตัวเลข
sidebar-thumbnail = ภาพย่อ
panels = แผง
panels-hint = แผนที่และเซสชันอยู่เหนือม็อด หรือข้างม็อด
panels-top = บน
panels-side = ข้าง
# banner = Game banner
# banner-hint = The game's art behind its title
language = ภาษา
language-hint = ภาษาของข้อความใน Impulse เอง
language-system = ตามระบบ
# language-option = { $name } ({ $percent }%)
# language-override = Override
# language-folder = Open folder
# language-folder-tip = Open the locales folder for translation files
# language-export = Export
# language-export-tip = Write this language's file to translate what it lacks, without overwriting
# language-reload = Reload
# language-reload-tip = Reload translation files from disk
close-to-tray = ปิดไปที่ถาด
close-to-tray-hint = ปุ่มปิดจะซ่อน Impulse ออกได้จากไอคอนในถาด
hide-from-capture = ซ่อนจากการจับภาพ
hide-from-capture-hint = ภาพหน้าจอ การบันทึก และสตรีมจะไม่เห็นหน้าต่าง Impulse
hide-from-capture-inside = โอเวอร์เลย์ในเกมเป็นส่วนหนึ่งของภาพเกม: ซ่อนเฉพาะหน้าต่างของ Impulse ไม่ใช่สิ่งที่วาดในเกม
folder-path = เส้นทางโฟลเดอร์
folder-select = เลือกโฟลเดอร์
# folder-choices = Found folders
settings-sounds = เสียง
sounds-toggle-on = เปิดใช้
sounds-toggle-on-hint = เสียงสูงขึ้นเมื่อเปิดม็อด
sounds-toggle-off = ปิดใช้
sounds-toggle-off-hint = เสียงต่ำลงเมื่อปิดม็อด
sounds-slider = แถบเลื่อน
sounds-slider-hint = เสียงติ๊กทุกขั้น ดังบ่อยตอนลาก
sounds-number = ตัวเลข
sounds-number-hint = เสียงติ๊กเมื่อค่าเปลี่ยน
sounds-button = ปุ่ม
sounds-button-hint = เสียงคลิกเมื่อใช้ม็อดแบบปุ่ม
sounds-selection = ตัวเลือก
sounds-selection-hint = เสียงเมื่อเลือกตัวเลือกอื่น
sounds-listen = ฟัง
sounds-choose = เลือกไฟล์ WAV มาเล่นแทน
sounds-reset = กลับไปใช้เสียงในตัว
sounds-refused = ไม่ใช่ไฟล์ WAV หรือใหญ่เกิน 1 MB
sounds-prompt = เลือกไฟล์ WAV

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

remote = แผงรีโมต
remote-open = แผงรีโมต: ควบคุม Impulse จากโทรศัพท์
remote-switch = เข้าถึงจากโทรศัพท์
remote-hint = ควบคุม Impulse จากโทรศัพท์ในเครือข่ายนี้
remote-address = ที่อยู่
remote-address-hint = สแกนด้วยกล้องโทรศัพท์: โค้ดจับคู่ครั้งเดียว และต่ออายุทุกห้านาที
remote-failed = ไม่มีที่อยู่เครือข่ายให้รับการเชื่อมต่อ
remote-devices = อุปกรณ์
remote-devices-hint = โทรศัพท์และเบราว์เซอร์ที่จับคู่แล้ว อุปกรณ์ที่เพิกถอนจะถูกออกจากระบบทันที
remote-no-devices = ยังไม่มีอุปกรณ์
remote-device = อุปกรณ์ { $number }
remote-unknown-device = เบราว์เซอร์
remote-revoke = เพิกถอน
remote-trust = HTTP ธรรมดา: ทุกคนในเครือข่ายนี้ดูได้ ใช้กับเครือข่ายที่เชื่อถือเท่านั้น
# remote-blocked = Windows Firewall blocks phones
# remote-blocked-body = Allow Impulse on private networks: Windows asks for administrator rights.
# remote-allow = Allow in firewall
# remote-allowing = Waiting for Windows
# remote-allow-failed = The firewall rule was not added: see the log.
# remote-public = This network is Public
# remote-public-body = Windows blocks phones on a Public network: make it Private if you trust it.
# remote-network-settings = Network settings
remote-tips = ถ้าโทรศัพท์เชื่อมต่อไม่ได้
remote-tip-network = โทรศัพท์ต้องอยู่ในเครือข่ายเดียวกับพีซีเครื่องนี้ ไม่ใช่เน็ตมือถือ Wi-Fi แขก หรือ VPN
remote-tip-firewall = Windows Firewall อาจบล็อก Impulse โดยไม่ถาม โดยเฉพาะเครือข่ายสาธารณะ: ตั้งเครือข่ายนี้เป็นส่วนตัว หรืออนุญาต Impulse ใน Windows Security > Firewall & network protection > Allow an app through firewall
remote-tip-isolation = เราเตอร์บางตัวแยกอุปกรณ์ Wi-Fi ออกจากกัน (AP หรือ client isolation): ปิดการแยก หรือลองเครือข่ายอื่น
remote-note-changed = รายการเปลี่ยนแล้ว ลองใหม่
remote-note-not-live = เปิดเกมก่อน
remote-note-busy = มีการรันอื่นอยู่ หรือเทรนเนอร์ยังไม่พร้อม
remote-note-nothing-on = เปิดม็อดก่อน
remote-note-name = ตั้งชื่อชุดก่อน
# remote-note-full = Too many collections for this trainer.

## Plugins

plugins-install = ติดตั้ง
plugins-install-hint = โฟลเดอร์หรือ .zip ที่มี manifest.json คุณอนุมัติสิ่งที่เข้าถึงได้ก่อน
plugins-folder = โฟลเดอร์
plugins-zip = ZIP
plugins-pick-folder = เลือกโฟลเดอร์ของปลั๊กอิน
plugins-pick-zip = เลือก .zip ของปลั๊กอิน
plugins-none = ยังไม่ได้ติดตั้งปลั๊กอิน
plugins-approve-title = ติดตั้ง { $name } { $version }?
plugins-replaces = แทนที่เวอร์ชัน { $version }
plugins-hosts = ดึงข้อมูลจาก
plugins-links = เปิดลิงก์ไปที่
plugins-no-hosts = ไม่มี
plugins-new = ใหม่
plugins-sandbox = รันในแซนด์บ็อกซ์ และเข้าถึงได้เฉพาะโฮสต์เหล่านี้ ติดตั้งเฉพาะปลั๊กอินที่ไว้ใจ
plugins-approve = อนุมัติ
plugins-cancel = ยกเลิก
plugins-version = เวอร์ชัน { $version } เก็บ { $size }
plugins-remove = ลบ
plugins-value = ค่า

## Resources

media-pictures = รูปภาพ
media-pictures-hint = ภาพเกมและภาพหมุด
media-tiles = ไทล์แผนที่
media-tiles-hint = พื้นของแผนที่ที่คุณเปิด
media-videos = วิดีโอ
media-videos-hint = คลิปหมุด
resources-reading = กำลังอ่านขนาด...
resources-in-use = ใช้อยู่
resources-in-use-hint = ทุกอย่างที่ Impulse เก็บไว้บนพีซีเครื่องนี้
resources-clear = ล้าง
resources-on-restart = เมื่อเริ่มใหม่
resources-clears-on-restart = ล้างเมื่อเริ่มใหม่
resources-clear-caches = ล้างแคชทั้งหมด
resources-clear-caches-hint = ข้อมูลของคุณด้านล่างยังอยู่
resources-clear-all = ล้างทั้งหมด
resources-limit = ขีดจำกัดสื่อ
resources-limit-hint = เกินขีดจำกัด สื่อที่ไม่ได้ใช้นานสุดจะถูกลบ
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-none = ไม่จำกัด
resources-kept = เก็บไว้
resources-progress = ความคืบหน้าแผนที่
resources-progress-hint = หมุดที่พบและหมุดของคุณเอง
resources-hotkeys = ปุ่มลัด
resources-hotkeys-hint = ปุ่มที่คุณกำหนด
resources-logs = บันทึก
resources-logs-hint = สูงสุดสองไฟล์ ดูได้จาก บันทึก
resources-bytes = { $size } B
resources-kilobytes = { $size } KB
resources-megabytes = { $size } MB
resources-gigabytes = { $size } GB

## Log

log-title = บันทึก
log-error = ผิดพลาด
log-warn = เตือน
log-info = ข้อมูล
log-debug = ดีบัก
log-filter = กรองบันทึก
log-follow = ตามล่าสุด
log-copy-all = คัดลอกทั้งหมด
log-copy = คัดลอก { $count }
log-copied = คัดลอกแล้ว
log-clear = ล้าง
log-folder = โฟลเดอร์
log-detail-empty = คลิกแถวเพื่ออ่านและเลือกบันทึกทั้งหมด

## About

about-version = เวอร์ชัน { $version }
about-tagline = ฟรีและโอเพนซอร์ส
about-intro = Impulse สร้างโดยคนคนเดียวในเวลาว่าง ฟรีและโอเพนซอร์ส ดาว การแจ้งบั๊ก หรือกาแฟสักแก้วคือสิ่งที่ทำให้โปรเจกต์ไปต่อได้
about-github = GitHub
about-github-hint = อ่านโค้ด ติดตามรุ่นใหม่ และกดดาวให้คนอื่นเจอ
about-star = ดาว
about-discord = Discord
about-discord-hint = ถามคำถาม ขอเกมหรือฟีเจอร์ และคุยกับผู้ใช้คนอื่น
about-join = เข้าร่วม
about-bug = เจอบั๊ก?
about-bug-hint = เปิด issue บอกสิ่งที่เกิดขึ้นและสิ่งที่คาดหวัง บันทึกในแถบสถานะช่วยได้
about-report = แจ้ง
about-support = สนับสนุน Impulse
about-support-hint = ฟรีและโอเพนซอร์ส กาแฟช่วยจ่ายเวลาที่ใช้ในแต่ละอัปเดต
about-coffee = เลี้ยงกาแฟ
about-contact = ติดต่อ
about-contact-hint = เรื่องอื่นหรือเรื่องส่วนตัว: { $address }
about-email = อีเมล
alpha = อัลฟา
plugins-alpha-hint = ปลั๊กอินยังอยู่ในขั้นทดลอง รูปแบบอาจเปลี่ยน และปลั๊กอินอาจใช้ไม่ได้หลังอัปเดต
remote-copy = คัดลอกที่อยู่

## Updates

update-title = อัปเดต
update-state-idle = เวอร์ชัน { $version }
update-state-current = คุณใช้เวอร์ชันล่าสุดแล้ว { $version }
update-state-skipped = ข้ามเวอร์ชัน { $version } แล้ว: ตรวจสอบตอนนี้ เพื่อแสดงอีก
update-state-checking = กำลังตรวจสอบอัปเดต...
update-state-available = มีเวอร์ชัน { $version }
update-state-downloading = กำลังดาวน์โหลด { $version }...
update-state-ready = { $version } พร้อมแล้ว: รีสตาร์ท Impulse เพื่อติดตั้ง
update-check-failed = เชื่อมต่อฟีดรุ่นไม่ได้
update-install-failed = ติดตั้งอัปเดตไม่ได้
update-check = ตรวจสอบตอนนี้
update-changelog = บันทึกการเปลี่ยนแปลง
update-channel = ช่องอัปเดต
update-channel-hint = รุ่นพรีรีลีสมาก่อนและอาจไม่เสถียร การกลับไปช่องเสถียรไม่ดาวน์เกรด
update-channel-stable = เสถียร
update-channel-pre = พรีรีลีส
update-auto = ตรวจสอบอัปเดต
update-auto-hint = ตอนเริ่มและทุกไม่กี่ชั่วโมง ขอเฉพาะรายการรุ่น ไม่ส่งข้อมูลของคุณ
update-title-available = มีอัปเดต
update-title-new = มีอะไรใหม่ใน { $version }
update-from-to = จาก { $current } เป็น { $latest }
update-later = ภายหลัง
update-skip = ข้ามเวอร์ชันนี้
update-restart = รีสตาร์ทเลย
update-close = ปิด
update-busy = เทรนเนอร์กำลังรัน: อัปเดตจะติดตั้งเมื่อคุณออกจาก Impulse
update-no-notes = ไม่มีบันทึกรุ่น
update-chip-available = อัปเดต { $version }
update-chip-downloading = กำลังดาวน์โหลด...
update-chip-ready = รีสตาร์ทเพื่ออัปเดต
update-changelog-hint = สิ่งที่เปลี่ยนในแต่ละรุ่น
update-open = เปิด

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

wand-store-maps = แผนที่
wand-store-maps-hint = หมุด พื้นที่ และไอคอน
wand-store-catalog = แคตตาล็อก
wand-store-catalog-hint = เกมและชื่อบัญชีของคุณ
wand-store-trainers = เทรนเนอร์
wand-store-trainers-hint = รายการโกง
wand-store-trainer-files = ไฟล์เทรนเนอร์
wand-store-trainer-files-hint = DLL เทรนเนอร์จาก CDN
wand-store-browser = เบราว์เซอร์
wand-store-browser-hint = แคช WebView2
wand-folder = โฟลเดอร์ Wand
wand-folder-hint = ตำแหน่งที่อ่านไฟล์ไบนารีของเทรนเนอร์
wand-folder-empty = ไม่มีไฟล์เทรนเนอร์ Wand ในโฟลเดอร์นี้
# outdated, English now: Wand's trainer files are missing
wand-folder-unset = ยังไม่ได้ตั้งโฟลเดอร์ของ Wand
# wand-part-files = Trainer files
# wand-part-files-site = Install Wand from its site and sign in there (recommended)
# wand-part-files-about =Wand's files that run trainers, about 70 MB
# wand-part-browser = WebView2 Runtime
# wand-part-browser-about = Microsoft's browser for signing in, about 300 MB
# wand-files-unsigned = a downloaded file is not signed by WeMod
# wand-browser-unfinished = the WebView2 installer did not finish
wand-category-challenge = ม็อดชาเลนจ์
wand-category-enemies = ศัตรู
wand-category-game = เกม
wand-category-inventory = ช่องเก็บของ
wand-category-physics = ฟิสิกส์
wand-category-player = ผู้เล่น
wand-category-stats = ค่าสถานะ
wand-category-teleport = เทเลพอร์ต
wand-category-vehicles = ยานพาหนะ
wand-category-weapons = อาวุธ
# outdated, English now: your Wand session has ended: sign in again
wand-signed-out = Wand ออกจากระบบแล้ว: เปิด Wand แล้วเข้าสู่ระบบ
# outdated, English now: you are not signed in to Wand
wand-not-installed = ยังไม่ได้ตั้งค่า Wand บนพีซีเครื่องนี้: ติดตั้ง เปิด แล้วเข้าสู่ระบบ
# wand-login-refused = wrong email, username or password
# wand-login-unchecked = the security check was not accepted, try again
# wand-login-unfinished = the security check did not finish, try again
# wand-form-google = An account made with Google has no password yet: reset it to set one.
# wand-form-wine = Or copy %APPDATA%\wemod from a Windows PC signed in to Wand to ~/.local/share/impulse/Roaming/wemod and start again.
wand-probe-failed = การตรวจสอบการเชื่อมต่อไปยัง Wand ล้มเหลวด้วย ตรวจสอบอินเทอร์เน็ต VPN หรือการตั้งค่าพร็อกซี
wand-probe-ok = การตรวจสอบการเชื่อมต่อไปยัง Wand ผ่าน แต่คำขอ API ล้มเหลวโดยไม่ทราบสาเหตุ
wand-proxy-missing = ไม่มี GameLauncher.exe ในโฟลเดอร์ของ Wand อัปเดต Wand หรือตั้งโฟลเดอร์ปัจจุบัน
wand-proxy-failed = เตรียมเริ่มเกมโดยไม่มีระบบกันโกงไม่ได้
wand-proxy-restart = ระบบกันโกงของเกมกำลังทำงาน: ปิดเกมแล้วเริ่มด้วยเทรนเนอร์
wand-service-silent = บริการของ Wand ไม่ตอบสนอง อัปเดต Wand หรือตั้งโฟลเดอร์ปัจจุบัน
wand-activate-unsupported = เทรนเนอร์นี้ต้องใช้วิธีโหลดของ Wand เอง ซึ่งยังไม่รองรับ
wand-trainer-file-missing = ไม่พบไฟล์เทรนเนอร์ (404): เปิดเกมอีกครั้ง หรือรันเทรนเนอร์ใน Wand หนึ่งครั้ง

## Panel

panel-brand = Impulse · รีโมท
panel-no-game = ไม่มีเกมที่เปิดอยู่
panel-dock-no-run = ไม่ได้เล่นอยู่
panel-drawer-close = ปิด
panel-search-clear = ล้างการค้นหา
panel-link-open = ออนไลน์
panel-link-connecting = กำลังเชื่อมต่อ
panel-link-lost = ออฟไลน์
panel-connection-title = การเชื่อมต่อ
panel-connection-close = ปิดแผงการเชื่อมต่อ
panel-connection-pairing = หากต้องการจับคู่อุปกรณ์อื่น ให้กดปุ่มโทรศัพท์ในแถบชื่อของ Impulse แล้วสแกนคิวอาร์โค้ดด้วยอุปกรณ์นั้น
panel-connection-follows = ภาษาและสีเน้นจะตามค่าของ Impulse
panel-placeholder-refused = จับคู่ไม่สำเร็จ
panel-placeholder-refused-body = รหัสถูกใช้แล้ว หมดอายุ หรือลองบ่อยเกินไป สแกนคิวอาร์โค้ดใน Impulse อีกครั้ง
panel-placeholder-outdated = ต้องโหลดใหม่
panel-placeholder-outdated-body = Impulse อัปเดตแล้ว: หน้านี้เก่ากว่า
panel-placeholder-reload = โหลดใหม่
panel-placeholder-offline = ไม่ได้เชื่อมต่อ
panel-placeholder-offline-body = เปิด Impulse บนพีซี กดปุ่มโทรศัพท์ในแถบชื่อ เปิดการเข้าถึงจากโทรศัพท์ แล้วสแกนคิวอาร์โค้ด อุปกรณ์นี้ต้องอยู่ในเครือข่ายเดียวกัน
panel-placeholder-connecting = กำลังเชื่อมต่อกับ Impulse
panel-placeholder-pick = เลือกเกม
panel-placeholder-pick-body = ไม่มีเกมที่เปิดอยู่ เปิดคลังเกมแล้วเลือกหนึ่งเกม
panel-placeholder-browse = เปิดคลังเกม
panel-library-title = คลังเกม
panel-library-close = ปิดคลังเกม
panel-library-count = { $count ->
    [one] { $count } เกม
   *[other] { $count } เกม
}
panel-library-search = ค้นหาเกม
panel-library-playing = กำลังเล่น
panel-library-favorites = รายการโปรด
panel-library-all = เกมทั้งหมด
panel-library-open = เปิด
panel-library-no-match = ไม่พบเกมที่ตรงกับ “{ $query }”
panel-library-empty = คลังเกมว่างเปล่า
panel-game-start = เริ่มเกมและเทรนเนอร์
panel-game-stop = หยุดเทรนเนอร์
panel-game-favorite = เพิ่มในรายการโปรด
panel-game-unfavorite = เอาออกจากรายการโปรด
panel-run-idle = ไม่ได้ทำงาน
panel-run-starting = กำลังเริ่ม
panel-run-live = เทรนเนอร์เปิดอยู่
panel-run-stopping = กำลังหยุด
panel-run-failed = เริ่มไม่สำเร็จ
panel-sheet-none = ยังไม่มีเทรนเนอร์
panel-sheet-none-body = เกมนี้ยังไม่มีเทรนเนอร์ Impulse จะแสดงป้ายในคลังเกมทันทีที่มี
panel-sheet-pending = กำลังโหลดรายการโกง
panel-sheet-failed = ยังไม่ได้ดาวน์โหลดรายการโกง
panel-sheet-search = ค้นหาม็อด
panel-sheet-start-first = เริ่มเกมก่อนจึงจะใช้ม็อดได้
panel-sheet-no-match = ไม่พบม็อดที่ตรงกับ “{ $query }”
panel-sheet-matches = { $count ->
    [one] พบ { $count } รายการ
   *[other] พบ { $count } รายการ
}
panel-sheet-end = จบ · { $count ->
    [one] { $count } ม็อด
   *[other] { $count } ม็อด
}
panel-section-mods = { $count ->
    [one] { $count } ม็อด
   *[other] { $count } ม็อด
}
panel-section-mods-on = { $count ->
    [one] { $count } ม็อด
   *[other] { $count } ม็อด
} · เปิด { $on }/{ $toggles }
panel-cheat-pin = ปักหมุด { $name }
panel-cheat-unpin = เลิกปักหมุด { $name }
panel-actions-reset = รีเซ็ต
panel-actions-collect = ชุด
panel-actions-forget = ลบชุด { $name }
panel-collect-title = ชุดใหม่
panel-collect-tip = บันทึกม็อดที่เปิดอยู่ตอนนี้เป็นชุด
panel-collect-name = ชื่อ
panel-collect-cancel = ยกเลิก
panel-collect-save = บันทึก
panel-collect-close = ปิด
panel-control-press = เปิดใช้
panel-control-apply = ใช้
panel-control-value = { $name }: ค่า
panel-control-decrease = ลด { $name }
panel-control-increase = เพิ่ม { $name }
panel-control-no-options = ไม่มีตัวเลือก
