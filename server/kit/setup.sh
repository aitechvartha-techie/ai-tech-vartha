#!/data/data/com.termux/files/usr/bin/bash
# Kutti Server setup: run inside Termux on the old phone.
#   curl -fsSL https://aitechvartha-techie.github.io/ai-tech-vartha/server/kit/setup.sh | bash
# Safe to run again (it never overwrites your config.json).
set -e
BASE="${KUTTI_BASE:-https://aitechvartha-techie.github.io/ai-tech-vartha/server/kit}"
echo "== Kutti Server setup =="
echo "1/4 Installing Node.js and Termux:API tools (a few minutes the first time)…"
pkg update -y >/dev/null 2>&1 || true
pkg install -y nodejs termux-api >/dev/null
echo "2/4 Downloading the kutti server files…"
mkdir -p ~/kutti ~/media
cd ~/kutti
for f in kutti.mjs movies.mjs kutti.sh config.example.json; do curl -fsSL "$BASE/$f" -o "$f"; done
chmod +x kutti.sh
[ -f config.json ] || cp config.example.json config.json
ln -sf ~/kutti/kutti.sh "$PREFIX/bin/kutti"
echo "3/4 Start automatically when Termux opens (and after a reboot if Termux:Boot is installed)…"
grep -q "kutti autostart" ~/.bashrc 2>/dev/null || cat >> ~/.bashrc <<'EOF'

# kutti autostart: opening Termux starts the kutti server if it isn't running
kutti start >/dev/null 2>&1
EOF
mkdir -p ~/.termux/boot
printf '#!/data/data/com.termux/files/usr/bin/sh\ntermux-wake-lock\nkutti start\n' > ~/.termux/boot/kutti.sh
chmod +x ~/.termux/boot/kutti.sh
echo "4/4 Starting…"
kutti start
echo
echo "Done! Next:"
echo "  • Telegram: put your bot token + chat id in ~/kutti/config.json   (nano ~/kutti/config.json)"
echo "  • Test:     kutti test psc   |   kutti send \"hello\""
echo "  • Movies:   copy videos into ~/media, open http://<phone-ip>:8090 on the TV"
echo "  • Keep it alive: Termux notification → 'Acquire wakelock'; Settings → Battery → Termux → no restrictions"
