#!/usr/bin/env bash
# 50_gancho.sh: corre el gancho del envio (pre-push) sobre los commits que faltan publicar,
# tal como lo correria git, sin conectarse y sin enviar nada.
#   bash <este archivo>             -> "gancho: 0" si dejaria publicar
#   bash <este archivo> --plantar   -> lo mismo con un archivo de datos plantado en un commit
#                                      suelto: da "gancho: 1". La rama, el indice y el disco
#                                      quedan como estaban.
# Lo que dice el gancho queda en 40_salidas/intermedios/50_gancho.txt, que git ignora.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
G="$(git config core.hooksPath)/pre-push"
[ -f "$G" ] || { echo "sin gancho: $G"; exit 2; }
PUNTA=$(git rev-parse HEAD)
if [ "${1:-}" = "--plantar" ]; then
  export GIT_INDEX_FILE="$(mktemp)"
  git read-tree HEAD
  BLOB=$(printf 'a;b\n1;2\n' | git hash-object -w --stdin)
  git update-index --add --cacheinfo "100644,$BLOB,40_salidas/plantado.csv"
  PUNTA=$(git commit-tree "$(git write-tree)" -p HEAD -m "caso plantado")
  rm -f "$GIT_INDEX_FILE"; unset GIT_INDEX_FILE
fi
mkdir -p 40_salidas/intermedios
printf 'refs/heads/main %s refs/heads/main %s\n' "$PUNTA" "$(git rev-parse origin/main)" |
  bash "$G" origin "$(git remote get-url origin)" > 40_salidas/intermedios/50_gancho.txt 2>&1
echo "gancho: $?"
