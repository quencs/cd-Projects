#!/bin/zsh

# リポジトリがある親フォルダ
REPOS_DIR=~/Projects

for repo in $REPOS_DIR/*; do
  if [ -d "$repo/.git" ]; then
    echo "🔄 Updating $repo ..."
    cd "$repo" || continue

    # GitHubから最新を取得 (masterブランチ)
    git pull origin master

    # Python依存更新
    if [ -f "requirements.txt" ]; then
      pip3 install --upgrade pip
      pip3 list --outdated --format=freeze | cut -d = -f 1 | xargs -n1 pip3 install -U
    fi

    # Node.js依存更新
    if [ -f "package.json" ]; then
      npm install -g npm
      npm update
    fi
  fi
done

echo "✅ All repositories updated!"
chmod +x ~/update_all_master.sh
