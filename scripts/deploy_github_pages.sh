#!/bin/bash
# 一键部署到 GitHub Pages
# 用法: ./scripts/deploy_github_pages.sh [GitHub用户名] [仓库名(可选，默认 xinan-huixiang-partner)]

set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
USER="${1:-}"
REPO="${2:-xinan-huixiang-partner}"

if [[ -z "$USER" ]]; then
  echo "用法: $0 <GitHub用户名> [仓库名]"
  echo "示例: $0 myusername xinan-huixiang-partner"
  exit 1
fi

cd "$ROOT"

if [[ ! -d .git ]]; then
  git init
  git checkout -B main
fi

git add docs/ README.md .gitignore scripts/
git diff --cached --quiet || git commit -m "Update GitHub Pages site"

REMOTE="https://github.com/${USER}/${REPO}.git"
if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REMOTE"
else
  git remote add origin "$REMOTE"
fi

echo ">>> 推送到 $REMOTE"
echo "（若提示登录，请在浏览器完成 GitHub 授权，或使用 Personal Access Token 作为密码）"
git push -u origin main

echo ""
echo "=========================================="
echo "推送完成！请在 GitHub 开启 Pages："
echo "1. 打开 https://github.com/${USER}/${REPO}/settings/pages"
echo "2. Build and deployment → Source 选 Deploy from a branch"
echo "3. Branch 选 main，Folder 选 /docs"
echo "4. Save"
echo ""
echo "约 1–3 分钟后访问："
echo "https://${USER}.github.io/${REPO}/"
echo "=========================================="
