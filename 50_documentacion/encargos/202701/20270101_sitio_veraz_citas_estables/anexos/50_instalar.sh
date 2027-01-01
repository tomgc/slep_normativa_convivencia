#!/usr/bin/env bash
# =============================================================================
# 50_instalar.sh - instala el parche de una tarea y comprueba que quedó como se probó.
# Uso, desde la raíz del repositorio:  bash <A>/50_instalar.sh T3
# No corre el pipeline ni commitea: deja los cambios en el índice.
# Salida: `instalada: T3 | comparados: <n> | difieren: 0`, o la causa y código 1.
# =============================================================================
set -u
aqui="$(dirname "$0")"; tarea="${1:-}"; numero="${tarea#T}"
parche="$(ls "$aqui"/50_t"${numero}"_*.patch 2>/dev/null)"
[ -n "$numero" ] && [ -f "$parche" ] || { echo "no hay un parche para «${tarea}»"; exit 1; }
# Un cambio sin guardar en lo que el parche toca se mezclaría con él.
sucios="$(git diff --name-only HEAD -- $(git apply --numstat "$parche" | cut -f3))"
[ -z "$sucios" ] || { echo "hay cambios sin guardar en: $sucios"; exit 1; }
git apply --index --check "$parche" || { echo "el parche no calza: nada se cambió"; exit 1; }
git apply --index --whitespace=nowarn "$parche" || exit 1
resultado="$(Rscript --no-init-file "$aqui/50_verificar.R" --tarea="$tarea")"; codigo=$?
[ "$codigo" -eq 0 ] || printf '%s\n' "$resultado"
echo "instalada: $tarea | $(printf '%s\n' "$resultado" | tail -1)"
exit "$codigo"
