#!/usr/bin/env bash
# =============================================================================
# 50_deshacer.sh - deja el repositorio como estaba antes de instalar una tarea que no se
# commiteó. Se usa solo si la tarea se congela después de instalarla.
# Uso, desde la raíz del repositorio:  bash <A>/50_deshacer.sh T3
# Devuelve al último commit las rutas de esa tarea en la tabla de md5, y ninguna otra, y los
# PDF a la carpeta de los textos por cargar. Si la tarea ya tiene su commit, no hace nada.
# Salida: `deshecha: T3 | rutas: <n> | quedan: 0`, o la causa y código 1.
# =============================================================================
set -u
aqui="$(dirname "$0")"; tarea="${1:-}"
rutas="$(grep "^$tarea |" "$aqui/50_md5_por_tarea.txt" | cut -d'|' -f2 | tr -d ' ')"
[ -n "$tarea" ] && [ -n "$rutas" ] || { echo "no hay una tarea «${tarea}»"; exit 1; }
cambiadas="$(git diff --cached --name-only -- $rutas)"
[ -n "$cambiadas" ] || { echo "la tarea $tarea no está instalada sin commit"; exit 1; }
echo "vuelven al último commit:"; printf '  %s\n' $cambiadas
git restore --source=HEAD --staged --worktree -- $cambiadas || exit 1
Rscript --no-init-file "$aqui/50_archivos.R" --tarea="$tarea" --devolver || exit 1
quedan="$(git status --porcelain -- $rutas | wc -l | tr -d ' ')"
echo "deshecha: $tarea | rutas: $(printf '%s\n' $cambiadas | wc -l | tr -d ' ') | quedan: $quedan"
[ "$quedan" -eq 0 ]
