# NonSleepCapLock

<p align="center">
  <img src="resources/NonSleepCapLockIcon.svg" alt="NonSleepCapLock icon" width="128" height="128">
</p>


<p align="center">
  <a href="https://github.com/hideyuda/nonsleepcaplock/releases/latest/download/NonSleepCapLock.pkg"><img alt="NonSleepCapLock.pkgをダウンロード" src="https://img.shields.io/badge/Download-NonSleepCapLock.pkg-b7ff3c?style=for-the-badge&labelColor=111111"></a>
  <a href="https://nonsleepcaplock.sakuraai.co/ja/"><img alt="Website" src="https://img.shields.io/badge/Website-Open-b7ff3c?style=for-the-badge&labelColor=111111"></a>
</p>

<p align="center">
  <a href="https://github.com/hideyuda/nonsleepcaplock/actions/workflows/ci.yml"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/hideyuda/nonsleepcaplock/ci.yml?branch=main&style=flat-square&label=CI&labelColor=111111&color=b7ff3c"></a>
  <img alt="macOS 14+" src="https://img.shields.io/badge/macOS-14%2B-b7ff3c?style=flat-square&labelColor=111111">
  <img alt="Swift 6" src="https://img.shields.io/badge/Swift-6-b7ff3c?style=flat-square&labelColor=111111">
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/License-MIT-b7ff3c?style=flat-square&labelColor=111111"></a>
</p>

現在のバージョン: `2.0.2`

[English README](README.md) · [简体中文 README](README.zh-Hans.md) · [한국어 README](README.ko.md)

**NonSleepCapLock** は、Caps Lock を「閉じた MacBook でも作業を止めないための物理スイッチ」にする小さな macOS アプリです。

作業を走らせ続けたいときは Caps Lock をオン。通常のスリープ動作に戻したいときは Caps Lock をオフにします。

AIエージェントの実行、モバイル接続、その他長時間の実行や遠隔での作業に有効です。

NonSleepCapLock 本体はネットワーク通信を行わず、テレメトリを収集せず、アカウントも必要としません。

<p align="center">
  <img src="resources/caps-lock-on.jpg" alt="Caps Lock ランプ点灯" width="560">
</p>

<p align="center">
  <em>この小さいランプが点いている間、Mac は寝ません。</em>
</p>

## クイックスタート

必要なもの:

- Apple silicon Mac（macOS 14以降）
- インストール時の管理者権限

署名済みパッケージでインストール:

1. [GitHub Releases](https://github.com/hideyuda/nonsleepcaplock/releases/latest) から `NonSleepCapLock.pkg` をダウンロード
2. パッケージを開き、インストーラに従う

リリース用パッケージは Developer ID で署名し、Apple の公証を通しています。パッケージは `NonSleepCapLock.app` を `/Applications` に配置し、署名済みネイティブ privileged helper、限定的な sudoers rule、LaunchAgent を設定します。インストール後、NonSleepCapLock が開き、以降はログイン時に自動起動します。

パッケージのビルドとインストール処理は [`scripts/build-pkg.sh`](scripts/build-pkg.sh) と [`scripts/notarize-pkg.sh`](scripts/notarize-pkg.sh) で公開しています。

## ソースからビルド

開発者向けのソースインストールも利用できます。こちらは Swift 6 toolchain が必要です。

```sh
git clone https://github.com/hideyuda/nonsleepcaplock.git
cd NonSleepCapLock
./scripts/install.sh
```

ソースインストーラはローカルで `NonSleepCapLock.app` をビルドし、`~/Applications/` に配置します。あわせて、同じ helper、sudoers rule、ユーザー LaunchAgent を設定します。

## できること

- スリープ防止タイマー: アプリ画面から「何分後」「何時間後」または終了時刻を指定できます。タイマーはCaps Lockや入力状態を変えずに動作し、期限後はその時点のCaps Lock状態に従います。設定した期限はアプリの再起動後も維持されます。
- 大文字固定を防ぐ（任意）: NonSleepCapLockがオンのときに、入力が大文字になるのを無効化します。Shiftでの大文字入力は維持します。
- Caps Lock オン: MacBookの蓋を閉じてもAIエージェントなどの処理が途切れないようにします。Codex Mobile等による遠隔操作も可能です。Caps Lockのライトが状態を物理的に示します。
- 切り替えショートカット: Caps Lockを別のキーに割り当てている場合でも、お好みのショートカットでNonSleepCapLockをオン／オフできます。Caps Lockの緑のライトは引き続き現在の状態を示します。
- Caps Lock オフ: 通常のスリープ動作に戻ります。
- NonSleepCapLockオン中に蓋を閉じた時: 作業を走らせたまま画面だけスリープします。
- アプリ終了時: 通常のスリープ動作へ戻します。

長時間動くローカルジョブ、AI コーディングエージェント、SSH、ビルド、ダウンロード、放置スクリプトなどを止めたくないときに使う想定です。

## ご利用上の注意

- 十分な通気を確保し、安定した電源で使用してください。
- スリープ抑止中の蓋閉じ運用では、発熱やバッテリー消費が増えることがあります。
- 重要な処理をNonSleepCapLockだけに頼ったり、バックアップの代わりにしたりしないでください。
- 使用後はCaps Lockをオフにし、通常のスリープ動作に戻っていることを確認してください。
- 本ソフトウェアは利用者自身の責任で使用してください。すべてのMac、macOSバージョン、環境での動作を保証するものではありません。

## 設定

初回起動時は、Caps Lockスイッチの動作を説明し、次の項目を選べます。

- メニューバーに丸を表示するか
- NonSleepCapLockがオンの時の大文字固定を防ぐか
- 日本語・英語・簡体字中国語・韓国語から使用言語を選択

「蓋を閉じたら画面をオフ」と「ログイン時に起動」は既定でオンになり、初回設定には表示されません。あとから NonSleepCapLock をもう一度開くと、すべての設定を変更できます。詳細設定では、本物のCaps Lock状態を切り替えるグローバルショートカットも設定できます。「大文字固定を防ぐ」を有効にしていても、「メニューバーに表示」は独立して変更できます。メニューバーを非表示にしている場合も、エラー中は赤い丸を一時表示します。

通常の設定画面にはスリープ防止タイマーがあります。分・時間単位の長さ、または「何時まで」という終了時刻を選んで開始できます。終了時刻が現在時刻以前なら翌日の時刻として扱います。停止または期限到達後は、物理Caps Lockがオンならスリープ防止を継続し、オフなら通常のスリープへ戻ります。

「大文字固定を防ぐ」を有効にする場合のみ、macOSのアクセシビリティ権限が必要です。NonSleepCapLockはローカルのCore Graphicsイベントフィルターで、キーボードイベントからCaps Lock modifierだけを除外します。入力内容の保存や外部送信は行いません。権限がない、またはフィルターが停止した場合は安全側に倒し、スリープ抑止をOFF、メニューバーの丸を赤色にして再試行します。この設定を無効にしている場合はアクセシビリティ権限を必要とせず、Caps Lock状態だけを250ミリ秒ごとに確認します。

パッケージインストール後は `/Applications/NonSleepCapLock.app`、ソースインストール後は `~/Applications/NonSleepCapLock.app` から開けます。メニューバー項目を表示している場合は、そこからも開けます。

## なぜ `caffeinate` ではなく NonSleepCapLock か

`caffeinate` は、Mac を開いたまま放置するときの idle sleep 抑止には便利です。一方で MacBook の蓋を閉じる場合は別で、通常の `caffeinate` assertion だけではローカルジョブの継続を安定して期待できません。

NonSleepCapLock は蓋を閉じた状態であっても蓋を開いている状態と同じように処理が続行します。Caps Lockの黄緑色のライトがその状態を視覚的に表します。

## アップデート

パッケージインストールの場合は、[GitHub Releases](https://github.com/hideyuda/nonsleepcaplock/releases/latest) から最新版のパッケージをダウンロードして実行してください。

ソースインストールの場合は、既存 clone から更新できます。

```sh
cd NonSleepCapLock
git pull
./scripts/install.sh
```

インストールスクリプトは、app bundle、helper、sudoers rule、LaunchAgent を現在のバージョンで上書きします。

## アンインストール

パッケージインストールの場合:

```sh
/Applications/NonSleepCapLock.app/Contents/Resources/uninstall.sh
```

ソースインストールの場合:

```sh
~/Applications/NonSleepCapLock.app/Contents/Resources/uninstall.sh
```

ソース clone から実行する場合は、これと同じです。

```sh
./scripts/uninstall.sh
```

アンインストーラは LaunchAgent を unload し、NonSleepCapLock を停止し、`/Applications` または `~/Applications` の `NonSleepCapLock.app`、helper、sudoers rule を削除し、通常のスリープ動作へ戻します。管理者認証が必要になることがあります。

## セキュリティモデル

メニューバーアプリ本体は root では動きません。ただしシステムのスリープ設定変更には権限が必要なため、固定ネイティブhelperをpasswordless `sudo`経由で呼び出します。helperはコンパイル済み実行ファイルで、shellの起動やshell初期化ファイルの読み込みは行いません。

パッケージで配置するアプリ、helper、システムLaunchAgentは`root:wheel`所有です。パッケージ版helperもアプリと同じDeveloper IDで署名します。NonSleepCapLockは切替直後と以後10秒ごとに実際の`SleepDisabled`状態を確認します。helperが変更できない、状態を確認できない、設定が外部要因でずれた場合は、要求した状態を有効として表示せず、メニューバーの丸を赤色にして5秒後に再同期します。通常メニューバー表示を隠している場合も、エラー中は赤い丸を一時表示します。

「大文字固定を防ぐ」を無効にしている場合、入力監視を要求せず、キーボードイベントも確認しません。有効にしている場合は、アクセシビリティ権限を使うローカルのactive Core Graphicsイベントフィルターが、`.maskAlphaShift`の除外とCaps Lock modifier-change eventの抑止だけを行います。イベント内容の記録・永続化・ネットワーク送信は行いません。スリープ制御には物理Caps Lock状態を250ミリ秒ごとに確認します。

既存のキャッシュ済み登録では、インストール後もmacOSが「NonSleepCapLock」ではなく「hideyuda」のバックグラウンド項目を表示することがあります。これはログイン時にNonSleepCapLockを起動し、クラッシュ後に復帰するためのLaunchAgentです。無効にすると、自動起動とクラッシュ復帰が効かなくなることがあります。

クラッシュ復帰が無効または利用できない状態でNonSleepCapLockを強制終了すると、最後のシステムスリープ設定が残る場合があります。その場合は下記の手動復旧コマンドで通常状態へ戻してください。

アプリが呼び出せるのは次の 3 コマンドだけです。

```sh
sudo -n /Library/PrivilegedHelperTools/nonsleepcaplock-pmset on
sudo -n /Library/PrivilegedHelperTools/nonsleepcaplock-pmset off
sudo -n /Library/PrivilegedHelperTools/nonsleepcaplock-pmset display-sleep
```

sudoers rule はこの 3 コマンドに限定されています。helper も `on`、`off`、`display-sleep` だけを受け付け、内部では次の `pmset` だけを実行します。

```sh
/usr/bin/pmset -a disablesleep 1
/usr/bin/pmset -a disablesleep 0
/usr/bin/pmset displaysleepnow
```

## ログとトラブルシュート

ログはここに出力されます。

```text
~/Library/Logs/NonSleepCapLock/
```

スリープ抑止状態を確認する:

```sh
pmset -g | grep SleepDisabled
```

通常のスリープ動作へ手動で戻す:

```sh
sudo pmset -a disablesleep 0
```

LaunchAgent を再起動する:

```sh
launchctl bootout "gui/$(id -u)" /Library/LaunchAgents/com.github.hideyuda.nonsleepcaplock.plist
launchctl bootstrap "gui/$(id -u)" /Library/LaunchAgents/com.github.hideyuda.nonsleepcaplock.plist
```

ソースインストールの場合は、代わりに `$HOME/Library/LaunchAgents/com.github.hideyuda.nonsleepcaplock.plist` を使ってください。

NonSleepCapLock の LaunchAgent は、アプリがクラッシュした場合など正常終了でないときだけアプリを再起動します。起動時に現在の Caps Lock 状態を読み直し、対応するスリープ設定を再適用します。通常の「終了」は正常終了なので、アプリは再起動しません。

helper 権限を確認する:

```sh
sudo -n -l /Library/PrivilegedHelperTools/nonsleepcaplock-pmset on \
  /Library/PrivilegedHelperTools/nonsleepcaplock-pmset off \
  /Library/PrivilegedHelperTools/nonsleepcaplock-pmset display-sleep
```

helper 権限の確認に失敗する場合は、`./scripts/install.sh` をもう一度実行してください。NonSleepCapLockはCaps Lock状態を250ミリ秒ごとに確認するため、物理LEDの切り替えからメニューバーの丸の更新まで最大でおよそ0.25秒かかる場合があります。

## プロジェクトの状態

NonSleepCapLock 1.0.0は最初の正式安定版です。リリース履歴は [CHANGELOG.md](CHANGELOG.md)、脆弱性報告の方針は [SECURITY.md](SECURITY.md) を参照してください。

## ライセンス

MIT

## クレジット

このプロジェクトは、Taketo Fujimaki 氏による [fuji-mak/Capsomnia](https://github.com/fuji-mak/Capsomnia)（MIT License）をもとにしたフォークです。NonSleepCapLock は名称を変更した上で独自に保守し、上流の変更を定期的に取り込んでいます。オリジナルの設計・実装に関するクレジットはすべて上流の作者に帰属します。
