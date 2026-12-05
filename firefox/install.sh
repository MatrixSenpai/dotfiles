#!/usr/bin/env bash
# Install Phil's Firefox setup on macOS or Linux.
#   ./install.sh            -> copy user.js into every Firefox profile (backs up any existing user.js)
#   ./install.sh --policies -> also install policies.json system-wide (uses sudo)
#   ./install.sh --dry-run  -> show what would happen
# Firefox must have been launched once so a profile exists. Close Firefox before running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; DRY=0; POL=0
for a in "$@"; do case "$a" in --dry-run) DRY=1;; --policies) POL=1;; *) echo "unknown arg $a"; exit 2;; esac; done
run(){ if [ $DRY = 1 ]; then echo "[dry-run] $*"; else "$@"; fi; }
stamp=$(date +%Y%m%d-%H%M%S)
case "$(uname)" in
  Darwin) roots=("$HOME/Library/Application Support/Firefox/Profiles"); poldir="/Applications/Firefox.app/Contents/Resources/distribution";;
  Linux)  roots=("$HOME/.mozilla/firefox" "$HOME/snap/firefox/common/.mozilla/firefox" "$HOME/.var/app/org.mozilla.firefox/.mozilla/firefox"); poldir="/etc/firefox/policies";;
  *) echo "unsupported OS"; exit 1;;
esac
if pgrep -x firefox >/dev/null 2>&1 || pgrep -f "Firefox.app/Contents/MacOS/firefox" >/dev/null 2>&1; then
  echo "Firefox is running; close it first (prefs are read at startup)."; [ $DRY = 1 ] || exit 1
fi
n=0
for r in "${roots[@]}"; do
  [ -d "$r" ] || continue
  for p in "$r"/*/; do
    [ -f "$p/prefs.js" ] || [ -f "$p/times.json" ] || continue
    if [ -f "$p/user.js" ] && ! cmp -s "$p/user.js" "$HERE/user.js"; then run cp "$p/user.js" "$p/user.js.bak-$stamp"; fi
    run cp "$HERE/user.js" "$p/user.js"; echo "user.js -> $p"; n=$((n+1))
  done
done
[ $n -gt 0 ] || echo "No Firefox profiles found. Launch Firefox once, close it, then re-run."
if [ $POL = 1 ]; then
  run sudo mkdir -p "$poldir"
  run sudo cp "$HERE/policies.json" "$poldir/policies.json"
  echo "policies.json -> $poldir (check about:policies after launch)"
  [ "$(uname)" = Darwin ] && echo "Note: Firefox updates on macOS can replace the app bundle; re-run with --policies if about:policies is empty."
fi
