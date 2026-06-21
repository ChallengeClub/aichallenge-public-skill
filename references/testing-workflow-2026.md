# 2026年テストワークフロー

この手順は公開用のサンプル。公式リポジトリや公式ドキュメントの更新に合わせて見直す。

## 目的

- 環境構築後に、最低限の起動確認まで実施できるようにする。
- 長時間ビルドやGUI起動で止まった時に、どこまで進んだか分かるようにする。
- 公開用ログには個人環境情報を含めない。

## 事前確認

```bash
cd <REPO_ROOT>
git status --short --branch
./setup.bash doctor
docker --version
docker compose version
```

GPU環境の場合:

```bash
nvidia-smi
docker run --rm --gpus all nvidia/cuda:12.0.0-base-ubuntu22.04 nvidia-smi
```

## ビルド確認

```bash
cd <REPO_ROOT>
./setup.bash pull image
./setup.bash download awsim
./docker_build.sh dev
make autoware-build
```

`make autoware-build` は時間がかかる。SSH作業では `tmux` などを使い、ログを残す。

## 起動スモークテスト

```bash
cd <REPO_ROOT>
make dev
docker compose ps
docker compose logs --tail=200 simulator autoware
make down
docker compose ps
```

このスキルのスクリプトを使う場合:

```bash
cd <REPO_ROOT>
cp <SKILL_DIR>/.env.example .env
<SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

重要: コピーした `.env` のテンプレート値をそのまま使わない。`DISPLAY`、`XAUTHORITY`、`COMPOSE_FILE` は必ず各自のGUI、X11/Wayland、GPU、Docker環境に合わせて編集してから実行する。

起動確認だけ短くしたい場合:

```bash
SMOKE_SECONDS=60 <SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

ログ出力先を変えたい場合:

```bash
SETUP_LOG_DIR=output/setup-public-test <SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

ビルドまでで止めたい場合:

```bash
RUN_SMOKE_TEST=0 <SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

確認すること:

- `simulator` と `autoware` のコンテナが起動する。
- 起動後の待機時間が過ぎても、`simulator` と `autoware` の両方がrunningである。
- Autoware側ログに明確な起動失敗がない。
- 停止後に不要なコンテナが残っていない。

## 公開用の結果記録例

```markdown
## YYYY-MM-DD 環境構築スモークテスト

### 前提

- Ubuntu 22.04
- Docker / Docker Compose plugin
- NVIDIA GPUあり、またはGPUなし

### 実施

- `./setup.bash doctor`
- `./setup.bash pull image`
- `./setup.bash download awsim`
- `./docker_build.sh dev`
- `make autoware-build`
- `make dev`
- `make down`

### 結果

- ビルド: 成功/失敗
- 起動: 成功/失敗
- 停止: 成功/失敗

### 注意

- 個人環境依存の表示先、パス、端末名は伏せる。
```
