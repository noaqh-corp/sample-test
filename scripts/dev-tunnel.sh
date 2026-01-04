#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

# 終了時のクリーンアップ
cleanup() {
    echo "Shutting down tunnel and dev server..."
    kill $DEV_PID 2>/dev/null || true
    kill $TUNNEL_PID 2>/dev/null || true
    exit 0
}

trap cleanup SIGINT SIGTERM

# 開発サーバー起動
bash scripts/dev.sh &
DEV_PID=$!

# 少し待機してサーバーが起動するのを待つ
sleep 5

# Pinggyトンネル起動
echo "Starting Pinggy tunnel..."
ssh -p 443 -R0:localhost:5042 a.pinggy.io 2>&1 | tee logs/tunnel.log &
TUNNEL_PID=$!

wait $DEV_PID $TUNNEL_PID
