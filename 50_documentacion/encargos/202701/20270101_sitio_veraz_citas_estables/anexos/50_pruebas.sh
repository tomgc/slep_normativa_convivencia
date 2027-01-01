#!/usr/bin/env bash
# =============================================================================
# 50_pruebas.sh - corre las cinco pruebas del proyecto sobre el sitio ya construido.
# Uso, desde la raíz del repositorio:  bash <A>/50_pruebas.sh
# Salida: una línea con el resultado de cada una. Código 0 si todas pasan. Lo que
# falla se lee corriendo esa prueba sola.
# =============================================================================
set -u
salida="40_salidas/intermedios/50_pruebas.txt"; : > "$salida"; mal=0; linea=""
correr() {   # nombre, qué línea de su salida se muestra, comando
  local nombre="$1" patron="$2"; shift 2
  local texto codigo; texto="$("$@" 2>&1)"; codigo=$?
  printf '== %s (código %s)\n%s\n' "$nombre" "$codigo" "$texto" >> "$salida"
  [ "$codigo" -eq 0 ] || mal=1
  linea="$linea | $nombre: $(printf '%s\n' "$texto" | grep -E "$patron" | tail -1 | sed -E "s/$patron//")"
}
correr anclas    '^fallas: '                   Rscript tests/probar_anclas.R
correr curaduria '^fallas: '                   Rscript tests/probar_curaduria.R
correr citas     '^publicadas_que_resuelven: ' Rscript tests/inventario_anclas.R
correr buscador  '^resueltas: '                Rscript tests/medir_buscador.R --minimo 8
correr interfaz  '^fallas: '                   Rscript tests/medir_interfaz.R
echo "${linea# | }"
exit "$mal"
