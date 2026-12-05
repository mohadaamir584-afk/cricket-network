#!/bin/bash
# Usage: ./add_match.sh TEAM URL ID ID ID ...
EDGES=data/edges.csv
PLAYERS=data/players.csv
if [ "$#" -lt 4 ]; then echo "Usage: ./add_match.sh TEAM URL ID ID ..."; exit 1; fi
team=$1; url=$2; shift 2
case "$url" in
  https://*) ;;
  *) echo "URL must start with https://"; exit 1 ;;
esac
case "$url" in
  *...*|*PASTE*|*example*) echo "That URL looks like a placeholder"; exit 1 ;;
esac
[ -s "$EDGES" ] || echo "player_a_id,player_b_id,team,match_url" > "$EDGES"
ids=$(printf '%s\n' "$@" | sort -n -u)
for i in $ids; do
  if ! awk -F, -v id="$i" 'NR>1 && $1==id {f=1} END{exit !f}' "$PLAYERS"; then
    echo "Unknown id: $i"; exit 1
  fi
done
added=0; skipped=0
for a in $ids; do
  for b in $ids; do
    if [ "$a" -lt "$b" ]; then
      if awk -F, -v a="$a" -v b="$b" 'NR>1 && $1==a && $2==b {f=1} END{exit !f}' "$EDGES"; then
        skipped=$((skipped+1))
      else
        echo "$a,$b,$team,$url" >> "$EDGES"
        added=$((added+1))
      fi
    fi
  done
done
echo "Added $added edges, skipped $skipped duplicates"
