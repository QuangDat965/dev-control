#!/usr/bin/env bash
set -Eeuo pipefail

TARGET="${1:?Usage: sync-github.sh root@IP PORT}"
PORT="${2:?Missing SSH port}"

# Kiểm tra GitHub CLI đã đăng nhập trên VPS gốc
if ! gh auth status >/dev/null 2>&1; then
  echo "GitHub CLI is not authenticated on control VPS"
  exit 1
fi

# Kiểm tra có lấy được token hay không, không in token
if ! gh auth token >/dev/null 2>&1; then
  echo "Cannot retrieve GitHub token"
  exit 1
fi

echo "=== Syncing GitHub authentication ==="

# Truyền token qua SSH, không ghi ra file trung gian
gh auth token | ssh -p "$PORT" "$TARGET" \
  'umask 077; gh auth login --hostname github.com --with-token'

echo "=== Configuring Git credentials ==="

ssh -p "$PORT" "$TARGET" \
  'gh auth setup-git'

echo "=== Verifying GitHub authentication ==="

ssh -p "$PORT" "$TARGET" \
  'gh api user --jq .login'

echo "=== GitHub authentication completed ==="
