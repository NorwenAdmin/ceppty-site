#!/bin/sh
# Updates ceppty.nl on the VPS (D-270): the server pulls `main` from the
# public repository, builds the site and swaps it in. No keys needed.
# Run by the `ceppty-site.timer` timer as the `ceppty` user.
set -eu

REPO=https://github.com/NorwenAdmin/ceppty-site.git
SRC=/srv/ceppty/site-src
OUT=/srv/ceppty/site

if [ ! -d "$SRC/.git" ]; then
  git clone --quiet --depth 1 "$REPO" "$SRC"
  FORCE=1
fi
cd "$SRC"
git fetch --quiet --depth 1 origin main
if [ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] && [ -z "${FORCE:-}" ] && [ -f "$OUT/index.html" ]; then
  exit 0
fi
git reset --quiet --hard origin/main
npm ci --silent --no-audit --no-fund
npm run --silent build
# New files first, old ones removed last: the site never disappears mid-update.
rsync -a --delay-updates --delete-after dist/ "$OUT/"
echo "ceppty.nl updated to $(git rev-parse --short HEAD)"
