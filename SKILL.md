---
name: aichallenge-public
description: 自動運転AIチャレンジ2026を個人・チームで進めるための公開サンプルスキル。公式情報、過去大会ノウハウ、環境構築、実験ログを安全に整理したい時に使用。
---

# 自動運転AIチャレンジ公開用サンプル

自動運転AIチャレンジ2026に参加する個人・チーム向けの、公開・共有を前提にしたサンプルスキル。

## 絶対遵守事項

- このスキルは公式資料ではなく、個人・チームで使える公開用サンプルである。
- 公式情報は必ず公式ドキュメント・公式GitHub・大会運営の案内で確認する。
- 個人情報、社内情報、秘密情報、認証情報、SSH情報、ローカルIP、端末名、メールアドレス、Discord ID、公開鍵・秘密鍵、NTRIP認証情報、APIキー、トークンを記録しない。
- `.env`、ログ、スクリーンショット、rosbag、提出物、AWSIM本体、秘密情報を含みうるファイルは公開しない。
- 実験ログや知識は `[SKILL_DIR]/knowledge/` に蓄積する。ただし公開できる内容だけを書く。
- 外部公開、SNS投稿、GitHub公開、メール送信、提出物アップロードは、チームの確認を取ってから行う。

## 最初に読む

作業内容に応じて、必要な参照ファイルだけ読む。

- 公開時の説明・注意点: `README.md`
- 安全ルール・サニタイズ基準: `references/safety-and-redaction.md`
- 2026年環境構築の公開用手順: `references/setup-workflow-2026.md`
- 2026年テストの公開用手順: `references/testing-workflow-2026.md`
- 環境構築・スモークテスト用スクリプト: `scripts/setup_and_smoke_test.sh`
- 知識蓄積方針: `references/knowledge-policy.md`
- 公開用ナレッジ入口: `knowledge/README.md`

## 手順

### Step 1: 公開可能性を確認

共有・記録・公開の前に、`references/safety-and-redaction.md` のチェックリストで確認する。

特に以下を含む場合は、公開用ナレッジには書かない。

- 個人・チーム固有の端末名、ユーザー名、ローカルIP、パス
- `.env` の実値
- SSH鍵、公開鍵コメント、known_hosts、authorized_keys
- NTRIP、API、クラウド、メール、Discord、GitHubの認証情報
- 未公開のチーム戦略、社内情報、提出物そのもの

### Step 2: 公式情報と推測を分ける

調査結果を書くときは、以下を分ける。

- 公式情報: 公式ドキュメント、公式GitHub、運営案内
- 過去大会ノウハウ: 公開記事、公式動画、公式リポジトリ、参加者公開記事
- 実験結果: 自分たちの環境で確認した事実
- 推測・仮説: まだ検証していない考え
- ToDo: 次に確認すること

### Step 3: 知識を蓄積

公開できる知識は `[SKILL_DIR]/knowledge/` に保存する。

推奨ファイル:

- `knowledge/public-links.md`: 公式リンク、公開記事、参考資料
- `knowledge/past-competition-notes.md`: 過去大会の公開ノウハウ
- `knowledge/setup-notes.md`: 環境構築で公開してよい知見
- `knowledge/rules-summary-2026.md`: 2026ルール要約
- `knowledge/v2x-notes.md`: V2X・複数台走行メモ
- `knowledge/ai-agent-workflow.md`: AIエージェント活用メモ
- `knowledge/game-structure.md`: 競技・学習・コミュニティ観点の構造メモ
- `knowledge/article-ideas.md`: 公開可能な記事案
- `knowledge/experiment-log.md`: 公開可能な実験ログ
- `knowledge/troubleshooting.md`: エラーと対処
- `knowledge/decisions.md`: 個人・チームで公開してよい判断

### Step 4: 出力形式

人に共有する時は、以下の形を基本にする。

```markdown
## 要約

## 根拠

## 手順

## 注意点

## 未確認事項

## 次のアクション
```

## 使用例

- 「自動運転AIチャレンジの公開用ナレッジにまとめて」
- 「AIチャレンジ2026の環境構築手順を一般向けに整理して」
- 「このスキルだけで環境構築とスモークテストを回せるようにして」
- 「このログを公開してよい形にサニタイズして」
- 「トラブルシュートを公開用メモにして」
- 「過去大会の公開記事から参考になるノウハウを整理して」
