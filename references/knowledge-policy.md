# 知識蓄積方針

公開用ナレッジは、チーム全員が後から使えるように残す。

## 原則

- 公式情報、実験結果、推測、ToDoを分ける。
- 個人環境に依存する情報は一般化する。
- エラーは、症状、再現条件、調査、解決策、未解決事項を書く。
- コマンド例は `<REPO_ROOT>`、`<LAN_IP>`、`<team_name>` のようなプレースホルダを使う。
- 公開に迷う情報は書かない。

## 推奨フォーマット

```markdown
## 日付

## テーマ

## 要約

## 前提

## 実施内容

## 結果

## ハマりどころ

## 次のアクション
```

## ファイル分け

- `knowledge/public-links.md`: 公式リンク、公開記事、参考資料
- `knowledge/setup-notes.md`: 環境構築
- `knowledge/past-competition-notes.md`: 過去大会の公開ノウハウ
- `knowledge/experiment-log.md`: 実験
- `knowledge/troubleshooting.md`: エラーと対処
- `knowledge/decisions.md`: 個人・チーム判断

## 書かないもの

- 生ログの丸貼り
- 認証情報
- 個人環境の絶対パス
- 未公開の提出物
- 個人の生活・所属・端末情報
