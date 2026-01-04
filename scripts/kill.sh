#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

echo "Stopping all services..."

# SvelteKit/Viteプロセスを停止
pkill -f "vite dev --port 5042" 2>/dev/null || true
pkill -f "bunx vite dev" 2>/dev/null || true

# Docker Composeを停止
docker compose down 2>/dev/null || true

echo "All services stopped."
