# 2026年環境構築 公開用ワークフロー

この手順は公開用のサンプル。公式手順が更新される可能性があるため、必ず公式ドキュメントと公式GitHubを確認する。

## 公式リンク

- 公式ドキュメント: https://automotiveaichallenge.github.io/aichallenge-documentation-racingkart/
- 公式GitHub Organization: https://github.com/AutomotiveAIChallenge
- 2026 Racing Kart リポジトリ: https://github.com/AutomotiveAIChallenge/aichallenge-racingkart

## 前提

- Ubuntu 22.04
- Docker / Docker Compose plugin
- NVIDIA GPUを使う場合はNVIDIA DriverとNVIDIA Container Toolkit
- リポジトリを任意の作業ディレクトリにclone済み
- 長時間処理に備えて `tmux` などでセッションを維持できる

## 基本手順

```bash
cd <REPO_ROOT>
./setup.bash doctor
./setup.bash env
./setup.bash pull image
./setup.bash download awsim
./docker_build.sh dev
make autoware-build
make dev
```

停止:

```bash
make down
```

## 確認ポイント

- `./setup.bash doctor` でOS、Docker、Compose、`.env`、AWSIM、X11が確認できる。
- GPU環境では `.env` の `COMPOSE_FILE` にGPU用composeが含まれているか確認する。
- AWSIMはGUIアプリなので、表示先のX11/Wayland/リモートデスクトップ環境を確認する。
- `make autoware-build` は時間がかかる場合がある。
- `make dev` 後は `docker compose ps` とログで起動状態を見る。

## ログ確認例

```bash
docker compose ps
docker compose logs --tail=200 simulator autoware
```

リポジトリ内に `output/` が生成される場合がある。公開時は個人環境情報や巨大ログを含めないよう注意する。

## `.env.example`

このスキルの `.env.example` は公開用テンプレート。実際の値は各自の環境で `.env` に書く。

重要: テンプレート値をそのまま使わない。`DISPLAY`、`XAUTHORITY`、`COMPOSE_FILE` は必ず各自のGUI、X11/Wayland、GPU、Docker環境に合わせて編集する。

```bash
cp <SKILL_DIR>/.env.example <REPO_ROOT>/.env
```

コミットしてよいのは `.env.example` だけ。`.env`、ログ、AWSIM本体、rosbag、提出物は公開しない。

## スクリプト実行

手順をまとめて実行したい場合は、公開用スクリプトを使う。

```bash
cd <REPO_ROOT>
cp <SKILL_DIR>/.env.example .env
<SKILL_DIR>/scripts/setup_and_smoke_test.sh
```

ログは対象リポジトリ側の `output/setup/` に出る。公開する場合は、生ログではなく、個人環境情報を伏せた要約だけを `knowledge/experiment-log.md` や `knowledge/troubleshooting.md` に転記する。
