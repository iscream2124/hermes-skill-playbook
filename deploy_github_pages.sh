#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${1:-hermes-skill-playbook}"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI가 없습니다. 먼저 GitHub CLI를 설치하세요." >&2
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "GitHub 로그인이 필요합니다: gh auth login" >&2
  exit 1
fi

git init
if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
  git branch -M main 2>/dev/null || true
fi

git add index.html README.md .nojekyll
if git diff --cached --quiet; then
  echo "커밋할 변경사항이 없습니다."
else
  git commit -m "Deploy Hermes skill playbook slide webapp"
fi

if ! gh repo view "$REPO_NAME" >/dev/null 2>&1; then
  gh repo create "$REPO_NAME" --public --source . --push
else
  git remote remove origin 2>/dev/null || true
  OWNER=$(gh api user --jq .login)
  git remote add origin "https://github.com/${OWNER}/${REPO_NAME}.git"
  git push -u origin main
fi

OWNER=$(gh api user --jq .login)
# Enable GitHub Pages from main root. If it already exists, update it.
if gh api "repos/${OWNER}/${REPO_NAME}/pages" >/dev/null 2>&1; then
  gh api "repos/${OWNER}/${REPO_NAME}/pages" -X PUT -f source='{"branch":"main","path":"/"}' >/dev/null
else
  gh api "repos/${OWNER}/${REPO_NAME}/pages" -X POST -f source='{"branch":"main","path":"/"}' >/dev/null
fi

echo "GitHub Pages 설정 완료"
echo "URL: https://${OWNER}.github.io/${REPO_NAME}/"
