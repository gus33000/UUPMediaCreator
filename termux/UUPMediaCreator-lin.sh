#!/data/data/com.termux/files/usr/bin/bash
# Versión Termux de UUPMediaCreator-lin. No requiere root.
set -euo pipefail
echo "UUPMediaCreator-lin — versión Termux"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [ -f "$ROOT/README.md" ]; then head -20 "$ROOT/README.md"; fi
if [ $# -gt 0 ]; then
  echo "Ejecutando: $*"
  "$@"
else
  echo "Uso: ./UUPMediaCreator-lin.sh <comando> [args...]"
  echo "Ejemplo: ./UUPMediaCreator-lin.sh bash $ROOT/scripts/build.sh"
fi
