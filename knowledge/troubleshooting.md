# トラブルシュート

公開してよいエラーと対処を蓄積する。

## テンプレート

```markdown
## エラー名・症状

### 環境

個人情報や端末固有情報は伏せる。

### 症状

### 原因

### 対処

### 未解決事項
```

## X11 / GUI表示先が見つからない

### 環境

Ubuntu 22.04上で、DockerコンテナからAWSIMなどのGUIアプリを起動する。

### 症状

- `./setup.bash doctor` でX11関連の確認が未完了になる。
- `make dev` 後にシミュレーター画面が表示されない。
- コンテナログにdisplayやXauthority関連のエラーが出る。

### 原因候補

- `.env` の `DISPLAY` が実際のGUIセッションと合っていない。
- `XAUTHORITY` が存在しない、またはコンテナから読めない。
- X server側でDockerコンテナ内ユーザーの接続が許可されていない。

### 対処

```bash
ls /tmp/.X11-unix
echo "$DISPLAY"
touch /tmp/.docker.xauth
xhost +SI:localuser:root
```

`.env` には環境に合わせて以下のように書く。

```dotenv
DISPLAY=:0
XAUTHORITY=/tmp/.docker.xauth
```

### 未解決事項

Wayland、リモートデスクトップ、VNCなどを使う場合は環境ごとに設定が変わる。公式ドキュメントと利用しているデスクトップ環境の手順を確認する。

## AWSIMが起動直後に落ちる

### 環境

Ubuntu 22.04上で、Docker ComposeからAWSIMとAutowareを起動する。

### 症状

- `make dev` は一度成功したように見える。
- しばらく待つと `simulator` コンテナがrunningではなくなる。
- AWSIMログにSegmentation faultが出ることがある。

### 原因候補

- `.env` の `DISPLAY` が実際のGUIセッションと合っていない。
- `XAUTHORITY` が存在しない、またはDockerコンテナから読めない。
- GPU compose、NVIDIA Container Toolkit、ホストのGUIセッションの組み合わせが合っていない。
- ヘッドレス環境やリモート接続環境で、AWSIMの描画先が正しく用意されていない。

### 対処

```bash
docker compose ps -a
docker compose logs --tail=200 simulator autoware
tail -200 output/*/awsim.log
```

`.env` の `DISPLAY`、`XAUTHORITY`、`COMPOSE_FILE` を環境に合わせて見直す。

```bash
ls /tmp/.X11-unix
echo "$DISPLAY"
test -f "$XAUTHORITY" && echo ok
xhost +SI:localuser:root
```

### 未解決事項

GUIまわりは環境差が大きい。公開用手順では、テンプレート値をそのまま使うのではなく、各自のデスクトップ、GPU、リモート接続方式に合わせて調整する前提にする。

## Docker GPU確認に失敗する

### 環境

NVIDIA GPU搭載マシンでGPU composeを使う。

### 症状

- `nvidia-smi` はホストで動くが、Docker内でGPUが見えない。
- GPU用composeを有効にするとコンテナ起動に失敗する。

### 原因候補

- NVIDIA Container Toolkitが未導入、またはDocker側に反映されていない。
- `.env` の `COMPOSE_FILE` がGPU構成と合っていない。
- Docker daemon再起動が必要。

### 対処

```bash
nvidia-smi
docker run --rm --gpus all nvidia/cuda:12.0.0-base-ubuntu22.04 nvidia-smi
grep -n 'COMPOSE_FILE' .env
```

GPUを使わない場合は、GPU用composeを外して起動確認する。

### 未解決事項

ドライバ、CUDA表示、Container Toolkitの対応関係は更新されるため、NVIDIA公式ドキュメントを確認する。
