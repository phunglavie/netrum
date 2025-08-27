#!/bin/bash
# setup-netrum.sh

# 1. Cài đặt Node.js nếu chưa có (>=20)
if ! command -v node >/dev/null 2>&1; then
  echo "Node.js chưa được cài, hãy cài Node.js 20+ trước."
  exit 1
fi

# 2. Clone repo nếu chưa có
if [ ! -d "netrum-lite-node" ]; then
  git clone https://github.com/NetrumLabs/netrum-lite-node.git
fi

cd netrum-lite-node || exit

# 3. Cài dependencies
npm install

# 4. Chạy CLI
npm run cli
