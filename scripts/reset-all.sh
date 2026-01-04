#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

echo "Stopping all services..."
bash scripts/kill.sh

echo "Removing Docker volumes..."
docker compose down -v 2>/dev/null || true

echo "Clearing logs..."
rm -rf logs/*

echo ""
echo "Database has been reset."
echo "Run 'bun run dev' to start the development environment."
