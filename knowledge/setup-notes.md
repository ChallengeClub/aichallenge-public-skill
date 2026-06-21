# 環境構築メモ

公開してよい環境構築の知見を蓄積する。

## 基本フロー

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

## `.env` テンプレート

このスキルの `.env.example` を参考に、対象リポジトリ側で `.env` を作る。

```bash
cp <SKILL_DIR>/.env.example <REPO_ROOT>/.env
```

編集時の注意:

- GPU環境では `COMPOSE_FILE=docker-compose.yml:docker-compose.gpu.yml` を使う。
- GUIありシミュレーションでは `DISPLAY` と `XAUTHORITY` を環境に合わせる。
- NTRIP、API、クラウド、GitHubなどの認証情報は実値を公開しない。

## スモークテスト

```bash
cd <REPO_ROOT>
make dev
docker compose ps
docker compose logs --tail=200 simulator autoware
make down
docker compose ps
```

起動、ログ確認、停止までを1セットにする。公開ログには個人環境のパス、端末名、ローカルIPを含めない。

## 注意

- `.env` の実値は公開しない。
- ローカルIP、ユーザー名、端末名、絶対パスは公開しない。
- AWSIM本体やDockerイメージは公開用ナレッジに含めない。
