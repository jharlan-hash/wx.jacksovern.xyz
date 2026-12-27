#!/usr/bin/env bash
# Runs from cron on the server. Writes the public stats and the tailnet-only service list.
# services.tsv (name<TAB>url) stays on the server because this repo is public.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p live home

put() { cat > "$1.tmp" && chmod 644 "$1.tmp" && mv -f "$1.tmp" "$1"; }
usage() { df -BG --output=used,size "$1" | awk 'NR==2 {gsub("G",""); print $1" of "$2" GB"}'; }
pct() { df --output=used,size "$1" | awk 'NR==2 {printf "%d", $1*100/$2}'; }
ram() { free -m | awk -v r="$1" '$1==r {printf "%.1f of %.1f GB", $3/1024, $2/1024}'; }

jq -n \
  --arg uptime "$(awk '{d=int($1/86400); h=int($1%86400/3600); if (d) print d (d==1?" day":" days"); else print h (h==1?" hour":" hours")}' /proc/uptime)" \
  --argjson mem_pct "$(free -m | awk '$1=="Mem:" {printf "%d", $3*100/$2}')" \
  --argjson disk_pct "$(pct /)" --argjson media_pct "$(pct /media)" \
  --argjson containers "$(docker ps -q | wc -l)" \
  --arg mem "$(ram Mem:)" --arg swap "$(ram Swap:)" \
  --arg disk "$(usage /)" --arg media "$(usage /media)" \
  '$ARGS.named' | put live/stats.json

while IFS=$'\t' read -r name url; do
  [ -n "$name" ] || continue
  code=$(curl -s -o /dev/null -m 6 -w '%{http_code}' "$url" || true)
  up=false; [ "$code" -ge 200 ] && [ "$code" -lt 500 ] && [ "$code" -ne 404 ] && up=true
  jq -n --arg name "$name" --arg url "$url" --argjson up "$up" '$ARGS.named'
done < services.tsv | jq -s . | put home/services.json
