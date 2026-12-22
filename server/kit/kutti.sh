#!/data/data/com.termux/files/usr/bin/bash
# kutti: control the kutti server.  kutti start | stop | restart | status | logs | test <job> | send "text" | telegram | edit | ip
D=~/kutti
alive() { p=$(cat "$D/$1.pid" 2>/dev/null) && [ -n "$p" ] && kill -0 "$p" 2>/dev/null; }
start1() { # name, command...
  local n=$1; shift
  if alive "$n"; then echo "• $n already running"; return; fi
  (cd "$D" && setsid nohup "$@" > "$D/$n.out" 2>&1 < /dev/null & echo $! > "$D/$n.pid")
  sleep 1; alive "$n" && echo "✓ $n started" || { echo "✗ $n failed:"; tail -5 "$D/$n.out"; }
}
stop1() { alive "$1" && kill "$(cat "$D/$1.pid")" && echo "✓ $1 stopped"; rm -f "$D/$1.pid"; }
ip() { command -v termux-wifi-connectioninfo >/dev/null && termux-wifi-connectioninfo 2>/dev/null | grep -o '"ip": "[^"]*' | cut -d'"' -f4; }
case "$1" in
  start)   termux-wake-lock 2>/dev/null; start1 jobs node kutti.mjs; start1 movies node movies.mjs ;;
  stop)    stop1 jobs; stop1 movies ;;
  restart) "$0" stop; sleep 1; "$0" start ;;
  status)  for n in jobs movies; do alive $n && echo "✓ $n running" || echo "✗ $n stopped"; done
           i=$(ip); [ -n "$i" ] && echo "Movies page: http://$i:8090"
           tail -3 "$D/kutti.log" 2>/dev/null ;;
  logs)    tail -n "${2:-30}" "$D/kutti.log" ;;
  test)    cd "$D" && node kutti.mjs test "$2" ;;
  send)    cd "$D" && node kutti.mjs send "$2" ;;
  telegram) cd "$D" && node kutti.mjs telegram "$2" && { alive jobs && "$0" restart; true; } ;;
  edit)    ${EDITOR:-nano} "$D/config.json" && "$0" restart ;;
  ip)      ip ;;
  *) echo "kutti start | stop | restart | status | logs [n] | test <psc|watch|price|morning|reminders|net|heat> | send \"text\" | telegram | edit | ip" ;;
esac
