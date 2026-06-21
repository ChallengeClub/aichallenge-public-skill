# 自動運転AIチャレンジ公開用サンプルスキル

このフォルダは、自動運転AIチャレンジ2026に関する知識を個人・チームで整理し、公開できる範囲で共有するためのサンプルスキルです。

公式資料ではありません。大会ルール、環境構築手順、提出方法、評価方法は、必ず公式ドキュメント・公式GitHub・大会運営の案内で確認してください。

## 目的

- 個人でもチームでも、調査結果、環境構築メモ、実験ログ、トラブルシュートを蓄積する。
- 後から見た人が状況を追いやすい形で知識を残す。
- 過去大会の公開ノウハウを、2026年大会に使える形で整理する。
- AIエージェントに作業を依頼するときの前提・手順・注意点を揃える。
- 個人情報や認証情報を公開しない運用を徹底する。

## 使い方

AIエージェントに以下のように依頼します。

```text
AIチャレンジ2026の環境構築手順を一般向けに整理して
```

```text
この実験ログを公開用にサニタイズして、knowledge/experiment-log.md に追記して
```

```text
このエラーをトラブルシュートとして knowledge/troubleshooting.md にまとめて
```

```text
過去大会の公開記事から参考になるノウハウを整理して
```

## そのまま使う環境構築入口

対象リポジトリをcloneしたあと、このスキルの `.env.example` とスクリプトを使って、環境構築と短いスモークテストを実行できます。

```bash
cd <REPO_ROOT>
cp <SKILL_DIR>/.env.example .env
<SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

別ディレクトリから実行する場合:

```bash
AICHALLENGE_REPO=<REPO_ROOT> <SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

スモークテストの起動時間を変える場合:

```bash
SMOKE_SECONDS=120 <SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

ログ出力先を変える場合:

```bash
SETUP_LOG_DIR=output/setup-public-test <SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

重要: `.env.example` のテンプレート値をそのまま使わないでください。`DISPLAY`、`XAUTHORITY`、`COMPOSE_FILE` は必ず各自のGUI、X11/Wayland、GPU、Docker環境に合わせて編集します。`.env` は公開しません。GPUを使わない環境では、`.env` の `COMPOSE_FILE` からGPU用composeを外してください。

## 知識の保存先

公開してよい知識は `knowledge/` に蓄積します。

- `knowledge/public-links.md`: 公式リンク、公開記事、参考資料
- `knowledge/past-competition-notes.md`: 過去大会の公開ノウハウ
- `knowledge/setup-notes.md`: 環境構築で公開してよい知見
- `knowledge/rules-summary-2026.md`: 2026ルール要約
- `knowledge/v2x-notes.md`: V2X・複数台走行メモ
- `knowledge/ai-agent-workflow.md`: AIエージェント活用メモ
- `knowledge/game-structure.md`: 競技・学習・コミュニティ観点の構造メモ
- `knowledge/experiment-log.md`: 公開可能な実験ログ
- `knowledge/troubleshooting.md`: エラーと対処
- `knowledge/decisions.md`: 個人・チームで公開してよい判断

個人環境のログ、秘密情報、提出物、巨大データはここに置かないでください。公開可否に迷う内容は `references/safety-and-redaction.md` と `references/knowledge-policy.md` を見て、公開するもの・一般化するもの・落とすものを分けてください。

## 公開してはいけないもの

- `.env` の実値
- NTRIP、API、GitHub、Discord、クラウド、メールなどの認証情報
- SSH秘密鍵、公開鍵、`authorized_keys`、`known_hosts`
- ローカルIP、端末名、ユーザー名、ホームディレクトリなど個人環境を特定できる情報
- Discord ID、メールアドレス、個人名、社内情報
- 未公開の個人・チーム戦略、提出物そのもの、rosbag、AWSIM本体、巨大ログ
- スクリーンショットに映り込んだ個人情報

## `.env` の扱い

`.env` には個人情報や認証情報が入る可能性があります。公開リポジトリにはコミットしないでください。

公開する場合は `.env.example` のようなテンプレートだけにし、値はダミーにします。

```dotenv
NTRIP_USERNAME=<secret>
NTRIP_PASSWORD=<secret>
TEAM_NAME=<team_name>
```

このスキルには公開用テンプレートとして `.env.example` を置いています。実際に使う場合は対象リポジトリ側で `.env` にコピーし、各自の環境に合わせて編集します。

実値は各自のローカル環境、パスワードマネージャ、またはチームで承認された秘密情報管理の仕組みに保存します。

## 公開前チェック

公開前に確認します。

- 個人名、メール、Discord ID、端末名、ローカルIPが入っていない
- SSH鍵、公開鍵、トークン、パスワードが入っていない
- `.env`、ログ、rosbag、提出物、巨大バイナリを含めていない
- 公式情報と推測を分けている
- 公式リンクを添えている
- チーム外へ出してよい内容か確認済み

## 推奨運用

- 個人用メモと公開用ナレッジを分ける。
- 作業ログはまず個人環境に残し、公開できる要点だけ `knowledge/` に転記する。
- エラーは、環境固有情報を伏せて再現条件・症状・対処だけを書く。
- 便利な手順は、コマンド例と前提条件をセットで残す。
- 過去大会のノウハウは、公式資料・公開記事・公開動画・公開リポジトリなど出典が明確なものだけを扱う。
- 迷ったら公開しない。チーム参加の場合はチーム内で確認してから出す。
