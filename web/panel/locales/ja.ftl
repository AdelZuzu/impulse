## Frame

panel-brand = IMPULSE · リモート
panel-no-game = ゲームが開かれていません
dock-no-run = プレイ中のゲームなし
drawer-close = 閉じる
search-clear = 検索をクリア
link-open = オンライン
link-connecting = 接続中
link-lost = オフライン

## Connection

connection-title = 接続
connection-close = 接続パネルを閉じる
connection-pairing = 別のデバイスをペアリングするには、Impulseのタイトルバーにあるスマートフォンのボタンをクリックし、そのデバイスでQRコードを読み取ってください。
connection-follows = 言語とアクセントカラーはImpulseの設定に従います。

## Placeholders

placeholder-refused = ペアリングに失敗しました
placeholder-refused-body = コードが使用済みか、有効期限が切れているか、試行回数が多すぎます。ImpulseのQRコードを再度読み取ってください。
placeholder-outdated = 再読み込みが必要です
placeholder-outdated-body = Impulseが更新されたため、このページは古いバージョンになっています。
placeholder-reload = 再読み込み
placeholder-offline = 未接続
placeholder-offline-body = PCでImpulseを開き、タイトルバーにあるスマートフォンのボタンをクリックして、スマートフォンからのアクセスを有効にし、QRコードを読み取ってください。このデバイスは同じネットワークに接続している必要があります。
placeholder-connecting = Impulseに接続中
placeholder-pick = ゲームを選択
placeholder-pick-body = ゲームが開かれていません。ライブラリを開いてゲームを選択してください。
placeholder-browse = ライブラリを開く

## Library

library-title = ライブラリ
library-close = ライブラリを閉じる
library-count = { $count ->
    *[other] { $count } 件のゲーム
}
library-search = ゲームを検索
library-playing = プレイ中
library-favorites = お気に入り
library-all = すべてのゲーム
library-open = 開く
library-no-match = 「{ $query }」に一致するゲームがありません
library-empty = ライブラリにゲームがありません。

## Game

game-start = ゲームとトレーナーを起動
game-stop = トレーナーを停止
game-favorite = お気に入りに追加
game-unfavorite = お気に入りから削除
run-idle = 停止中
run-starting = 起動中
run-live = トレーナー有効
run-stopping = 停止処理中
run-failed = 起動失敗

## Trainer

sheet-none = トレーナー未提供
sheet-none-body = このゲームのトレーナーはまだありません。公開され次第、Impulseのライブラリに表示されます。
sheet-pending = チート項目の一覧を読み込み中
sheet-failed = チート項目の一覧がダウンロードされていません
sheet-search = チート項目を検索
sheet-start-first = チート項目を使用するには、ゲームを起動してください。
sheet-no-match = 「{ $query }」に一致するチート項目がありません
sheet-matches = { $count ->
    *[other] { $count } 件一致
}
sheet-end = 以上 · { $count ->
    *[other] チート項目 { $count } 件
}
section-mods = { $count ->
    *[other] { $count } 件のチート項目
}
section-mods-on = { $count ->
    *[other] { $count } 件のチート項目
} · { $on }/{ $toggles } 有効
cheat-pin = { $name } を固定
cheat-unpin = { $name } の固定を解除

## Collections

actions-reset = リセット
actions-collect = コレクション
actions-forget = コレクション「{ $name }」を削除
collect-title = 新しいコレクション
collect-tip = 現在有効になっているチート項目をコレクションとして保存します。
collect-name = 名前
collect-cancel = キャンセル
collect-save = 保存
collect-close = 閉じる

## Controls

control-press = 適用
control-apply = 適用
control-value = { $name }：値
control-decrease = { $name } の値を減らす
control-increase = { $name } の値を増やす
control-no-options = 選択肢なし
