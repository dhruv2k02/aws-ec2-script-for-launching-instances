#!/usr/bin/env bash
exec >/var/log/user-data.log 2>&1
set -euo pipefail

# Update and install prerequisites
sudo apt-get update -y
sudo apt-get install -y git curl build-essential

# Install Node.js (NodeSource LTS 18.x)
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Clone or update repository
REPO=https://github.com/dhruv2k02/NodeJs-Aws-Testing.git
DEST=/home/ubuntu/project

if [ -d "$DEST/.git" ]; then
	cd "$DEST"
	git pull --rebase
else
	git clone "$REPO" "$DEST"
	cd "$DEST"
fi

# Install project dependencies (as current user)
npm install

# Install pm2 globally and start the app
sudo npm install -g pm2
pm2 start index.js --name nodejs-app
pm2 save


