#!/usr/bin/env bash
# =============================================================================
# 50_pruebas.sh - corre las pruebas del proyecto sobre el sitio ya construido.
# Uso, desde la raíz del repositorio:  bash <A>/50_pruebas.sh
# Salida: una línea con el resultado de cada prueba que ya existe (`secciones` llega con T4).
# Código 0 si todas pasan. Lo que falla se lee corriendo esa prueba sola; la salida completa
# queda en 40_salidas/intermedios/50_pruebas.txt.
# =============================================================================
set -u
salida="40_salidas/intermedios/50_pruebas.txt"; : > "$salida"; mal=0; linea=""
correr() {   # nombre, qué parte de su salida se muestra, script y argumentos
  local nombre="$1" patron="$2"; shift 2
  [ -f "$1" ] || return 0
  local texto codigo; texto="$(Rscript "$@" 2>&1)"; codigo=$?
  printf '== %s (código %s)\n%s\n' "$nombre" "$codigo" "$texto" >> "$salida"
  [ "$codigo" -eq 0 ] || mal=1
  linea="$linea | $nombre: $(printf '%s\n' "$texto" | sed -nE "s/$patron/\\1/p" | tail -1)"
}
correr anclas         '^fallas: (.*)$'                       tests/probar_anclas.R
correr curaduria      '^fallas: (.*)$'                       tests/probar_curaduria.R
correr modificaciones '^fallas: (.*)$'                       tests/probar_modificaciones.R
correr encabezados    '^fallas: (.*)$'                       tests/probar_encabezados.R
correr atribucion     '^fallas: (.*)$'                       tests/probar_atribucion.R
correr locales        '^fallas: (.*)$'                       tests/probar_servicio_local.R
correr secciones      '^fallas: (.*)$'                       tests/probar_secciones.R
correr lista          '^.* (sin contradicciones).*$'         tests/revisar_lista_maestra.R --sin-vista
correr citas          '^publicadas_que_resuelven: (.*)$'     tests/inventario_anclas.R
correr buscador       '^resueltas: (.*)$'                    tests/medir_buscador.R
correr interfaz       '^fallas: (.*)$'                       tests/medir_interfaz.R
echo "${linea# | }"
exit "$mal"
