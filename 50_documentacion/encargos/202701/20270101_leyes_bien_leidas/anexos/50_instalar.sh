#!/usr/bin/env bash
# =============================================================================
# 50_instalar.sh - instala una tarea y comprueba que quedó como se probó.
# Uso, desde la raíz del repositorio:  bash <A>/50_instalar.sh T3
# Aplica el parche del código y el de los datos, pone los PDF en su lugar y compara el md5
# de cada archivo. No corre el pipeline ni commitea: deja los cambios en el índice.
# Salida: `instalada: T3 | comparados: <n> | difieren: 0`, o la causa y código 1. Si algo
# no calza antes de empezar, no cambia nada.
# =============================================================================
set -u
aqui="$(dirname "$0")"; tarea="${1:-}"; numero="${tarea#T}"
parche="$(ls "$aqui"/50_t"${numero}"_*.patch 2>/dev/null)"
datos="$(ls "$aqui"/50_t"${numero}"_datos.patch.gz 2>/dev/null)"
[ -n "$numero" ] && [ -f "$parche" ] || { echo "no hay un parche para «${tarea}»"; exit 1; }
junto="40_salidas/intermedios/50_parche_en_curso.patch"; mkdir -p 40_salidas/intermedios
cp "$parche" "$junto"; [ -z "$datos" ] || gzip -dc "$datos" >> "$junto"
# Un cambio sin guardar en lo que la tarea toca se mezclaría con ella.
rutas="$(grep "^$tarea |" "$aqui/50_md5_por_tarea.txt" | cut -d'|' -f2 | tr -d ' ')"
sucios="$(git status --porcelain -- $rutas | cut -c4-)"
[ -z "$sucios" ] || { echo "hay cambios sin guardar en: $sucios"; exit 1; }
Rscript --no-init-file "$aqui/50_archivos.R" --tarea="$tarea" --comprobar || exit 1
git apply --index --check "$junto" || { echo "el parche no calza: nada se cambió"; exit 1; }
git apply --index --whitespace=nowarn "$junto" || exit 1
Rscript --no-init-file "$aqui/50_archivos.R" --tarea="$tarea" --instalar | while IFS= read -r ruta; do
  git add -- "$ruta" || echo "no se pudo agregar: $ruta"
done
resultado="$(Rscript --no-init-file "$aqui/50_verificar.R" --tarea="$tarea")"; codigo=$?
[ "$codigo" -eq 0 ] || printf '%s\n' "$resultado"
echo "instalada: $tarea | $(printf '%s\n' "$resultado" | tail -1)"
exit "$codigo"
