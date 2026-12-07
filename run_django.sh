#!/usr/bin/env bash

set -euo pipefail

PROJECT_ROOT="/home/ubuntu/santos/mailgenix-new/automation"
VENV_PATH="/home/ubuntu/santos/mailgenix-new/venv/bin/activate"
ENV_PATH="$PROJECT_ROOT/.env.local"

echo "Starting MailGenix..."

if [[ ! -f "$VENV_PATH" ]]; then
    echo "[ERROR] Python virtual environment tidak ditemukan:"
    echo "$VENV_PATH"
    exit 1
fi

if [[ ! -f "$ENV_PATH" ]]; then
    echo "[ERROR] .env.local tidak ditemukan:"
    echo "$ENV_PATH"
    exit 1
fi

source "$VENV_PATH"

set -a
source "$ENV_PATH"
set +a

if [[ -z "${DB_NAME:-}" ]]; then
    echo "[ERROR] DB_NAME belum dikonfigurasi."
    exit 1
fi

if [[ -z "${DB_USER:-}" ]]; then
    echo "[ERROR] DB_USER belum dikonfigurasi."
    exit 1
fi

if [[ -z "${DB_PASSWORD:-}" ]]; then
    echo "[ERROR] DB_PASSWORD belum dikonfigurasi."
    exit 1
fi

if [[ -z "${DB_HOST:-}" ]]; then
    echo "[ERROR] DB_HOST belum dikonfigurasi."
    exit 1
fi

cd "$PROJECT_ROOT"

echo "Database : $DB_NAME"
echo "DB Host  : $DB_HOST"
echo "Starting Django on port 8080..."

exec python3 manage.py runserver 0.0.0.0:8080