# Phil's Firefox config (built 2026-12-05)
Merged from matrixLin (snap profile 07pneutj) + Windows (mjp82 profile by7qpgc7). Mac uses Safari.
- user.js: session restore, no welcome/WNP/default-browser nags, clean new tab (no shortcuts/stories/sponsored/weather; recent activity on), no AI chatbot, telemetry off, Bitwarden handles passwords, PiP toggle off, dark toolbar, new sidebar.
- policies.json: the same declutter enforced at system level + auto-installs Bitwarden (pinned) and Get cookies.txt LOCALLY.
Install:
- Linux: ~/firefox-config/install.sh [--dry-run] [--policies]  (close Firefox first; --policies uses sudo -> /etc/firefox/policies)
- Windows: D:\firefox-config (the 'winsec' drive) -> powershell -ExecutionPolicy Bypass -File .\install.ps1 [-Policies as admin]
- New machine: launch Firefox once, close it, run installer.
Copies: Mac workspace projects/firefox-config, matrixLin ~/firefox-config, Windows data drive /mnt/winsec/firefox-config.
