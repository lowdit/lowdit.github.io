#!/usr/bin/env bash
# Favicons Lowdit org → assets/ (Minigo resources.Get). Source : lowdit-brand.
# Le logo vient du kit (lowdit-kit/assets/logos/lowdit.png), pas de copie ici.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BRAND="${1:-$ROOT/../lowdit-brand}"
mkdir -p "$ROOT/assets/favicons/lowdit"
cp "$BRAND/logos/lowdit/favicons/"*.png "$ROOT/assets/favicons/lowdit/"
echo "→ assets/favicons/lowdit/*"
