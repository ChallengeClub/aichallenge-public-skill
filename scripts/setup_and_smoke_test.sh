#!/usr/bin/env bash
set -Eeuo pipefail

repo="${AICHALLENGE_REPO:-$PWD}"
smoke_seconds="${SMOKE_SECONDS:-90}"
run_smoke="${RUN_SMOKE_TEST:-1}"

cd "$repo"

timestamp="$(date +%Y%m%d-%H%M%S)"
log_dir="${SETUP_LOG_DIR:-output/setup}"
mkdir -p "$log_dir"
log_file="$log_dir/${timestamp}-setup-and-smoke-test.log"
status_file="$log_dir/${timestamp}-setup-and-smoke-test.status"

run() {
  echo
  echo "+ $*"
  "$@"
}

record_status() {
  printf '%s\n' "$1" > "$status_file"
}

require_running_services() {
  local services
  local missing=0

  services="$(docker compose ps --status running --services)"
  for service in simulator autoware; do
    if ! printf '%s\n' "$services" | grep -qx "$service"; then
      echo "Expected service is not running: $service"
      missing=1
    fi
  done

  if [ "$missing" -ne 0 ]; then
    echo
    echo "Container state:"
    docker compose ps -a || true
    echo
    echo "Recent logs:"
    docker compose logs --tail=200 simulator autoware || true
    return 1
  fi
}

cleanup() {
  local exit_code=$?
  if [ "$run_smoke" = "1" ]; then
    make down >/dev/null 2>&1 || true
  fi
  if [ "$exit_code" -eq 0 ]; then
    record_status "success"
  else
    record_status "failed"
  fi
  echo
  echo "log: $log_file"
  echo "status: $status_file"
  exit "$exit_code"
}
trap cleanup EXIT

{
  echo "Automotive AI Challenge setup and smoke test"
  echo "timestamp: $timestamp"
  echo "repo: <REPO_ROOT>"
  echo

  if [ ! -f ./setup.bash ]; then
    echo "setup.bash was not found. Run this script at the aichallenge-racingkart repository root,"
    echo "or set AICHALLENGE_REPO=<REPO_ROOT>."
    exit 1
  fi

  if [ ! -f .env ]; then
    echo ".env was not found."
    echo "Copy .env.example to .env and adjust DISPLAY, XAUTHORITY, and COMPOSE_FILE for your machine."
    exit 1
  fi

  run git status --short --branch
  run ./setup.bash doctor
  run ./setup.bash pull image
  run ./setup.bash download awsim
  run ./docker_build.sh dev
  run make autoware-build

  if [ "$run_smoke" = "1" ]; then
    echo
    echo "+ make dev"
    make dev &
    dev_pid=$!
    sleep "$smoke_seconds"
    run docker compose ps
    require_running_services
    run docker compose logs --tail=200 simulator autoware
    run make down
    wait "$dev_pid" || true
    run docker compose ps
  else
    echo
    echo "RUN_SMOKE_TEST is not 1, skipping make dev smoke test."
  fi
} 2>&1 | tee "$log_file"
