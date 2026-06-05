#!/usr/bin/env bash
set -Eeuo pipefail

APP_DIR="/opt/seidr/seidr-web-login"
REPO_URL="git@github-seidr-web-login:seidrdk/seidr-web-login.git"
BRANCH="main"

IMAGE_NAME="seidr-web-login"
CONTAINER_NAME="seidr-web-login"
NETWORK_NAME="seidr_net"
PORT_BINDING="127.0.0.1:8088:80"

LOCK_FILE="/tmp/seidr-web-login-deploy.lock"

exec 9>"$LOCK_FILE"
flock -n 9 || {
  echo "Another deployment is already running. Exiting."
  exit 0
}

echo "==== SEIDR Web Login update started: $(date) ===="

mkdir -p /opt/seidr

if [ ! -d "$APP_DIR/.git" ]; then
  echo "Repo not found. Cloning..."
  rm -rf "$APP_DIR"
  git clone "$REPO_URL" "$APP_DIR"
fi

cd "$APP_DIR"

echo "Fetching latest code..."
git fetch origin "$BRANCH"

LOCAL_SHA="$(git rev-parse HEAD)"
REMOTE_SHA="$(git rev-parse origin/$BRANCH)"

echo "Local:  $LOCAL_SHA"
echo "Remote: $REMOTE_SHA"

if [ "$LOCAL_SHA" = "$REMOTE_SHA" ] && docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
  echo "No changes and container is running. Nothing to do."
  exit 0
fi

echo "Updating working tree..."
git reset --hard "origin/$BRANCH"

COMMIT_SHORT="$(git rev-parse --short HEAD)"
IMAGE_TAG="${IMAGE_NAME}:${COMMIT_SHORT}"

echo "Ensuring Docker network exists..."
docker network create "$NETWORK_NAME" || true

echo "Building Docker image: $IMAGE_TAG"
docker build -t "$IMAGE_TAG" -t "${IMAGE_NAME}:latest" .

echo "Restarting container..."
docker rm -f "$CONTAINER_NAME" || true

docker run -d \
  --name "$CONTAINER_NAME" \
  --restart unless-stopped \
  --network "$NETWORK_NAME" \
  -p "$PORT_BINDING" \
  "${IMAGE_NAME}:latest"

echo "Testing local container..."
curl -fsSI http://127.0.0.1:8088 >/dev/null
curl -fsSI http://127.0.0.1:8088/login.html >/dev/null

echo "Cleaning old dangling Docker images..."
docker image prune -f >/dev/null || true

echo "Deployment complete: $COMMIT_SHORT"
echo "==== SEIDR Web Login update finished: $(date) ===="
