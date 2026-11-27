#!/usr/bin/env bash
# Réduit les marks vitrine (~56 px affichés) à 128 px max pour le 1er chargement.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
for f in static/logos/*-mark.png; do
  [ -f "$f" ] || continue
  sips -Z 128 "$f" >/dev/null
  echo "→ $f"
done
echo "OK — relancer hugo build puis mesurer Network (sans scroll)."