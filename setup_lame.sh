#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/app/src/main/cpp"
if [ -d lame/libmp3lame ] && [ -f lame/include/lame.h ]; then
  echo "LAME source already present"; exit 0
fi
curl -fL --retry 3 -o lame.tgz https://downloads.sourceforge.net/project/lame/lame/3.100/lame-3.100.tar.gz
tar xzf lame.tgz
mkdir -p lame
cp -r lame-3.100/libmp3lame lame/
cp -r lame-3.100/include lame/
rm -rf lame-3.100 lame.tgz
echo "LAME source ready"
