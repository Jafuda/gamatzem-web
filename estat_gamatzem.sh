#!/bin/bash
# signes vitals del Gamatzem per a la portada (gamatzem.net/estat.json)
OUT=/srv/web/estat.json
LOAD=$(cut -d' ' -f1 /proc/loadavg)
ztemp(){ for z in /sys/class/thermal/thermal_zone*; do [ "$(cat "$z/type" 2>/dev/null)" = "$1" ] && awk '{printf "%.1f", $1/1000}' "$z/temp" && return; done; }
PKG=$(ztemp x86_pkg_temp)
PCH=$(ztemp pch_cannonlake)
NVME=""
for h in /sys/class/hwmon/hwmon*; do
  [ "$(cat "$h/name" 2>/dev/null)" = "nvme" ] && NVME=$(awk '{printf "%.1f", $1/1000}' "$h/temp1_input") && break
done
UP=$(awk '{printf "%d", $1/86400}' /proc/uptime)
AUDIO=$(du -sh /srv/audio 2>/dev/null | cut -f1)
VIDEO=$(du -sh /srv/video 2>/dev/null | cut -f1)
LECTURES=$(du -sh /srv/audiobooks 2>/dev/null | cut -f1)
XARXA=$(awk '/:/ {gsub(":"," "); if($1 ~ /^(enp|eth|wlp)/){rx+=$2; tx+=$10}} END {printf "%.1f GB",(rx+tx)/1e9}' /proc/net/dev)
SO=$(. /etc/os-release && echo "$VERSION_ID")
NEFELE=$(find /srv/gamatzem/nefele -maxdepth 1 -name "*.yaml" 2>/dev/null | wc -l)
cat > "$OUT.tmp" <<J
{"load":${LOAD:-0},"temp":${PKG:-0},
"carrega":"${LOAD}","pch":"${PCH} °C","pkg":"${PKG} °C","nvme":"${NVME} °C",
"audio":"${AUDIO}B","video":"${VIDEO}B","lectures":"${LECTURES}B","temps":"${UP} d","xarxa":"${XARXA}",
"sistema":"${SO}","nefele":"${NEFELE}"}
J
mv "$OUT.tmp" "$OUT"
