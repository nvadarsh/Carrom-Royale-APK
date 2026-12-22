#!/data/data/com.termux/files/usr/bin/bash
set -e

REPO_NAME="Carrom-Royale-APK"

echo "=== Initializing Git repo ==="
git init
git branch -M main
git add .
git commit -m "Initial commit: Carrom Royale Online APK" || true

echo "=== Creating GitHub repo & pushing ==="
if ! gh repo view "$REPO_NAME" >/dev/null 2>&1; then
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
else
  git remote set-url origin "https://github.com/$(gh api user -q .login)/$REPO_NAME.git" 2>/dev/null || git remote add origin "https://github.com/$(gh api user -q .login)/$REPO_NAME.git"
  git push -u origin main --force
fi

echo "=== Waiting for GitHub Actions APK build ==="
sleep 6
RUN_ID=$(gh run list --limit 1 --json databaseId -q '.[0].databaseId')
echo "Tracking workflow run: $RUN_ID"
gh run watch "$RUN_ID" --exit-status

echo "=== Downloading compiled APK ==="
mkdir -p ~/storage/downloads/CarromRoyale
gh run download "$RUN_ID" -n CarromRoyale-APK -D ~/storage/downloads/CarromRoyale
echo "Done! APK saved to ~/storage/downloads/CarromRoyale/app-debug.apk"
