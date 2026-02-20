#!/usr/bin/env bash
# wal-omp.sh — Update OMP theme palette from current pywal colors
# Called automatically after wallpaper changes

WAL="$HOME/.cache/wal/colors.json"
OMP="$HOME/.config/ohmyposh/sahith.omp.json"

[ -f "$WAL" ] || { echo "No wal colors found"; exit 1; }
[ -f "$OMP" ] || { echo "No OMP theme found"; exit 1; }

# Read colors from wal
bg=$(jq -r '.special.background' "$WAL")
fg=$(jq -r '.special.foreground' "$WAL")
c1=$(jq -r '.colors.color1'     "$WAL")   # red/accent
c2=$(jq -r '.colors.color2'     "$WAL")   # green
c3=$(jq -r '.colors.color3'     "$WAL")   # yellow
c4=$(jq -r '.colors.color4'     "$WAL")   # blue
c5=$(jq -r '.colors.color5'     "$WAL")   # magenta
c6=$(jq -r '.colors.color6'     "$WAL")   # cyan
c8=$(jq -r '.colors.color8'     "$WAL")   # bright bg / comment

# Patch palette in OMP json using jq
jq \
  --arg bg  "$bg"  \
  --arg bg2 "$c8"  \
  --arg bg3 "$c8"  \
  --arg fg  "$fg"  \
  --arg com "$c8"  \
  --arg red "$c1"  \
  --arg grn "$c2"  \
  --arg yel "$c3"  \
  --arg blu "$c4"  \
  --arg mag "$c5"  \
  --arg cyn "$c6"  \
  --arg org "$c3"  \
  '.palette.bg      = $bg  |
   .palette.bg2     = $bg2 |
   .palette.bg3     = $bg3 |
   .palette.fg      = $fg  |
   .palette.comment = $com |
   .palette.red     = $red |
   .palette.green   = $grn |
   .palette.yellow  = $yel |
   .palette.blue    = $blu |
   .palette.magenta = $mag |
   .palette.cyan    = $cyn |
   .palette.orange  = $org' \
  "$OMP" > /tmp/omp_wal.json && mv /tmp/omp_wal.json "$OMP"

echo "✓ OMP palette updated from wal colors"
