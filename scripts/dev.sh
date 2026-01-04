#!/bin/bash
set -e

# カラー定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# プロジェクトルート
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

# ログディレクトリ作成＆クリア
mkdir -p logs
> logs/web.log
> logs/mailhog.log
> logs/postgres.log
> logs/minio.log

# タイムスタンプ付きログ出力関数
log() {
    local service=$1
    local color=$2
    local message=$3
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo -e "${color}[${timestamp}] [${service}]${NC} ${message}"
}

# ログファイルに追記（色なし）
log_file() {
    local service=$1
    local logfile=$2
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    while IFS= read -r line; do
        echo "[${timestamp}] [${service}] ${line}" >> "$logfile"
    done
}

# 終了時のクリーンアップ
cleanup() {
    log "system" "$RED" "Shutting down..."

    # SvelteKitプロセスを停止
    if [ -n "$VITE_PID" ]; then
        kill $VITE_PID 2>/dev/null || true
    fi

    # Docker Composeを停止
    docker compose down 2>/dev/null || true

    log "system" "$GREEN" "All services stopped."
    exit 0
}

trap cleanup SIGINT SIGTERM

log "system" "$GREEN" "Starting development environment..."

# Docker Composeでサービス起動
log "docker" "$BLUE" "Starting Docker services..."
docker compose up -d

# PostgreSQLが起動するまで待機
log "postgres" "$YELLOW" "Waiting for PostgreSQL..."
until docker compose exec -T postgres pg_isready -U postgres > /dev/null 2>&1; do
    sleep 1
done
log "postgres" "$GREEN" "PostgreSQL is ready!"

# Prismaマイグレーションとクライアント生成
log "prisma" "$MAGENTA" "Running Prisma migrate..."
bunx prisma migrate deploy 2>&1 | while IFS= read -r line; do
    log "prisma" "$MAGENTA" "$line"
done

log "prisma" "$MAGENTA" "Generating Prisma client..."
bunx prisma generate 2>&1 | while IFS= read -r line; do
    log "prisma" "$MAGENTA" "$line"
done

# シードデータ投入
log "seed" "$CYAN" "Running seed script..."
bun run scripts/seed.ts 2>&1 | while IFS= read -r line; do
    log "seed" "$CYAN" "$line"
done

# サンプルデータ投入
log "sample" "$CYAN" "Running sample data script..."
bun run scripts/add-sample-data.ts 2>&1 | while IFS= read -r line; do
    log "sample" "$CYAN" "$line"
done

# SvelteKit開発サーバー起動
log "web" "$GREEN" "Starting SvelteKit dev server on port 5042..."
bunx vite dev --port 5042 --host 2>&1 | while IFS= read -r line; do
    log "web" "$GREEN" "$line"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [web] $line" >> logs/web.log
done &
VITE_PID=$!

# Docker Composeのログをバックグラウンドで収集
docker compose logs -f postgres 2>&1 | while IFS= read -r line; do
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [postgres] $line" >> logs/postgres.log
done &

docker compose logs -f mailhog 2>&1 | while IFS= read -r line; do
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [mailhog] $line" >> logs/mailhog.log
done &

docker compose logs -f minio 2>&1 | while IFS= read -r line; do
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [minio] $line" >> logs/minio.log
done &

log "system" "$GREEN" "Development environment is ready!"
log "system" "$GREEN" "  Web:     http://localhost:5042"
log "system" "$GREEN" "  Mailhog: http://localhost:5242"
log "system" "$GREEN" "  MinIO:   http://localhost:5543"
log "system" "$GREEN" ""
log "system" "$GREEN" "Press Ctrl+C to stop all services."

# 待機
wait $VITE_PID
