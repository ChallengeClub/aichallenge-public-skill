# 実験ログ

公開してよい実験だけを記録する。

## テンプレート

```markdown
## YYYY-MM-DD テーマ

### 目的

### 前提

### 実施内容

### 結果

### 考察

### 次のアクション
```

## 2026-06-21 公開用セットアップスクリプトのスモークテスト

### 目的

公開用の `.env.example` と `scripts/setup_and_smoke_test.sh` で、環境構築から短時間の `make dev` 起動確認まで実行できるかを確認する。

### 前提

- Ubuntu 22.04
- Docker / Docker Compose plugin
- NVIDIA GPUあり
- 公式Racing Kartリポジトリをclone済み
- `.env` は公開用テンプレートを元に、GUI表示先とGPU構成を実環境に合わせて調整

### 実施内容

- `bash -n scripts/setup_and_smoke_test.sh`
- 公開禁止情報の簡易スキャン
- `RUN_SMOKE_TEST=0` でビルドまで確認
- `SMOKE_SECONDS=60` で `make dev` 起動確認
- 60秒後に `simulator` と `autoware` の両方がrunningであることを確認
- `make down` 後にコンテナが残っていないことを確認

### 結果

- 構文チェック: 成功
- サニタイズチェック: 実値らしき個人情報・鍵・IP・メールは検出なし
- Docker image build: 成功
- Autoware build: 成功、24 packages finished
- スモークテスト: 成功
- 停止確認: 成功、停止後の `docker compose ps` は空

### 考察

- 公開用スクリプト自体は、環境に合わせて `.env` を調整すれば、セットアップから短時間の起動確認まで実行できる。
- `.env.example` をそのまま使うと、GUI表示先やXauthorityが合わずAWSIMが落ちる可能性がある。
- `make dev` が返るだけでは不十分で、一定時間後に `simulator` と `autoware` の両方がrunningであることを確認する必要がある。
- スクリプト内部のログ出力先変数は、公式repo側の `LOG_DIR` と衝突しないよう `SETUP_LOG_DIR` を使う。

### 次のアクション

- 公開時は「`.env.example` は必ず各自のGUI/GPU環境に合わせて編集する」ことを強調する。
- 生ログは公開せず、成功条件と環境依存の注意点だけを共有する。
