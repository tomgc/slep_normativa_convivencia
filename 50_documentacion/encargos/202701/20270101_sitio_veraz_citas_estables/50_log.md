---
expediente: 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables
repo: slep_normativa_convivencia
protocolo: "v1.18"
encargo_md5: "337a52ab6973128ce62bf0c31f1d72d2"
origen: ninguno
inicio: 2027-01-01T08:17:49-03:00
fin: 2027-01-01T08:24:51-03:00
hash_inicial: "4df808c"
hash_final: "eac60e3"
auditoria_redaccion: {nivel: 3, puntaje: 6, rondas: 2, bloquea: 1, corregir: 33, menor: 25, menor_abiertos: 1, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 9, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 1, reparados: 0}
invariantes: {pasa: 5, total: 5}
errores_por_origen: {ejecucion: 0, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-COD, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 25, duracion_min: 7, espera_humana_min: 0, duracion_activa_min: 7, desvio_estimacion: 0.28}
push: "autorizado"
---

# Log: Encargo autónomo dirigido por meta: el sitio dice la verdad y ninguna cita se rompe

- **Meta:** que quien busca vea el tipo, el estado y los avisos de cada norma antes de usarla, que una cita ya copiada siga llevando a su artículo aunque el corpus crezca, y que el sitio completo siga la guía de estilo gráfico del Área; publicado.
- **Repo y rama:** slep_normativa_convivencia main
- ENTORNO: la consola en la máquina con macOS del titular, en la raíz de `slep_normativa_convivencia`, rama `main`. Con red. Nadie está mirando
- EJECUCIÓN: celda C-COD; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 25 min (rango 15 a 60; celda C-COD con `claude-opus-5-6`, n = 5 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 6: C1, C4, C6 y C8); anexo al final
- MARCO: `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- PEDIDOS: P12 y los encargos 1 y 2 de `50_documentacion/activa/50_ruta_desarrollo.md`
- Grafo: T1 → T2 → T3 → T4 → T5 → T6 → T7 → T8 → T9

## J. Juicio
- Meta y resultado: que quien busca vea el tipo, el estado y los avisos de cada norma antes de usarla, que una cita ya copiada siga llevando a su artículo aunque el corpus crezca, y que el sitio completo siga la guía de estilo gráfico del Área; publicado. → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada; T4 completada; T5 completada; T6 completada; T7 completada; T8 completada; T9 completada
- Commits: 9 en 4df808c..eac60e3, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/1; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 6); rondas 2; BLOQUEA/CORREGIR/MENOR = 1/33/25; MENOR abiertos 1
- Invariantes: 5/5 PASA; FALLA: ninguno.
- Cifras críticas: intactas: 806 segmentos sin distintos, 848 citas de 848, buscador 8 de 10; relaciones 552 a 557 por el Decreto 315, como estaba previsto
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: ninguna
- Calidad del encargo: ninguno
- Dudas abiertas: ninguna
- Errores propios: ninguno
- Qué debe verificar el revisor por sí mismo: abrir en un navegador el enlace a la Ley 21.827 en Ley Chile (idNorma 1226950): a un pedido automático respondió 401, así que no se comprobó que lleve a esa ley; la primera publicación en GitHub Actions: sus pasos nuevos (paquetes de fecha fija, Chrome del servidor) no se pueden correr desde aquí
- No publicado / queda al usuario: nada
- Ejecución: celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 25; duración 7 min (activa 7); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2027-01-01T08:17:49-03:00
dato: partida efc338d
dato: encargo_md5 337a52ab6973128ce62bf0c31f1d72d2
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git branch --show-current; git diff --name-only efc338d HEAD -- $(grep -v '^#' 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | sort -u) | wc -l | tr -d ' '`
esperado: main / 0
obtenido: main / 0
medir: `git status --porcelain --untracked-files=all | grep -v 50_log.md | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 4 | difieren: 0
obtenido: comparadas: 4 | difieren: 0
medir: `Rscript -e 'if (!requireNamespace("chromote", quietly = TRUE)) install.packages("chromote", repos = "https://cloud.r-project.org"); cat(file.exists(chromote::find_chrome()))' 2>/dev/null`
esperado: TRUE
obtenido: TRUE
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?; Rscript tests/medir_buscador.R 2>/dev/null | grep '^resueltas'`
esperado: 0 / 0 / resueltas: 8 de 10
obtenido: 0 / 0 / resueltas: 8 de 10
dato: H1 a H5 dieron lo esperado; la consola es la 2.1.358 y la línea base quedó copiada en 40_salidas/intermedios/sitio_base
Estado: completada
Commits: 4df808c docs(encargo): sitio veraz y citas estables
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (5 mediciones)
Alcance: 18 rutas en sus commits: 50_documentacion/andamios/registro_errores_sesion07.md, 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/50_encargo.md, 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh, 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_md5_por_tarea.txt, 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_pruebas.sh, 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_t1_puerta_abierta.patch, 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_t2_anclas_congeladas.patch y 10 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:18:38-03:00

### FASE T1: los archivos nuevos se ven
dato: inicio 2027-01-01T08:18:38-03:00
dato: partida 4df808c
medir: `git check-ignore --no-index 20_insumos/normativa/ley_99999_prueba.pdf 20_insumos/curaduria/piezas/borradores/faq_prueba.md 20_insumos/ocr/ley_99999_prueba/pagina_001.txt 40_salidas/datos/normas/ley_99999_prueba.json | wc -l | tr -d ' '`
esperado: 4
obtenido: 4
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T1`
esperado: instalada: T1 | comparados: 2 | difieren: 0
obtenido: instalada: T1 | comparados: 2 | difieren: 0
medir: `git check-ignore --no-index 20_insumos/normativa/ley_99999_prueba.pdf 20_insumos/curaduria/piezas/borradores/faq_prueba.md 20_insumos/ocr/ley_99999_prueba/pagina_001.txt 40_salidas/datos/normas/ley_99999_prueba.json | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `git check-ignore --no-index 40_salidas/sitio/index.html 40_salidas/sitio_src/index.qmd 40_salidas/intermedios/extraccion.json 20_insumos/normativa/datos.csv .Renviron | wc -l | tr -d ' '`
esperado: 5
obtenido: 5
dato: el hallazgo que dejó el kit para este proyecto (diagnóstico 202612_fundacional, derivados) queda resuelto aquí: su propuesta cubría una de las cuatro rutas. En el kit no se escribió nada
Estado: completada
Commits: 5f7a496 chore(gitignore): los archivos nuevos del corpus dejan de quedar ocultos
Cambios sustantivos: las cuatro rutas por donde entra una norma, una pieza, una transcripción o un JSON dejan de estar ignoradas; CLAUDE.md declara los dos componentes futuros en JavaScript y la carpeta de datos del piloto
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 2 rutas en sus commits: .gitignore, CLAUDE.md; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin cambio de conducta: no se tocó código del pipeline
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:18:50-03:00

### FASE T2: las citas congeladas
dato: inicio 2027-01-01T08:18:50-03:00
dato: partida 5f7a496
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T2`
esperado: instalada: T2 | comparados: 7 | difieren: 0
obtenido: instalada: T2 | comparados: 7 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --quiet; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_anclas.R | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
medir: `Rscript tests/inventario_anclas.R | grep '^publicadas'`
esperado: publicadas_que_resuelven: 848 de 848
obtenido: publicadas_que_resuelven: 848 de 848
medir: `diff -rq -x pagefind -x sitemap.xml 40_salidas/intermedios/sitio_base 40_salidas/sitio | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
Estado: completada
Commits: 6f10f0e feat(anclas): las citas publicadas no cambian aunque el corpus crezca
Cambios sustantivos: cada artículo recupera el identificador con que ya se publicó, desde anclas_publicadas.json; si uno se perdiera, el paso 32 se detiene antes de escribir
Verificación: los tripletes de arriba (6 mediciones)
Alcance: 7 rutas en sus commits: 10_utils/10_anclas.R, 10_utils/10_utils.R, 30_procesamiento/32_segmentar_articulos.R, 30_procesamiento/34_generar_paginas.R, 40_salidas/datos/anclas_publicadas.json, tests/inventario_anclas.R, tests/probar_anclas.R; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: anclas 0 fallas, citas 848 de 848 y ninguna página distinta de la línea base; el buscador no cambia porque el sitio es idéntico
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:19:18-03:00

### FASE T3: la vigencia y los avisos, en los datos
dato: inicio 2027-01-01T08:19:18-03:00
dato: partida 6f10f0e
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T3`
esperado: instalada: T3 | comparados: 34 | difieren: 0
obtenido: instalada: T3 | comparados: 34 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(only = c(32, 33))' > /dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --quiet; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript -e 'e <- vapply(jsonlite::fromJSON("40_salidas/datos/catalogo.json", simplifyVector = FALSE)[["normas"]], function(n) n[["vigencia"]][["estado"]], ""); cat(sum(e == "sin_confirmar"), sum(e == "sustituido"), sum(e == "sin_efecto"), sum(e == "anterior"), sum(e == "vigente"))'`
esperado: 21 1 2 1 0
obtenido: 21 1 2 1 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_texto_intacto.R --desde=efc338d`
esperado: normas: 25 | segmentos: 806 | distintos: 0
obtenido: normas: 25 | segmentos: 806 | distintos: 0
medir: `Rscript tests/probar_curaduria.R | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
Estado: completada
Commits: c883e1f feat(vigencia): sin confirmar por defecto, con avisos y fuente
Cambios sustantivos: toda norma sin declaración queda sin_confirmar; los avisos y sus fuentes viven en la curaduría; el Decreto 315 pasa a tipo dto sin cambiar la dirección de su página
Verificación: los tripletes de arriba (6 mediciones)
Alcance: 34 rutas en sus commits: 00_generar_borradores.R, 10_utils/10_configuracion.R, 10_utils/10_curaduria.R, 10_utils/10_utils.R, 20_insumos/curaduria/metadatos_curados.json, 30_procesamiento/32_segmentar_articulos.R, 40_salidas/datos/catalogo.json, 40_salidas/datos/normas/circular_193_estudiantes_embarazadas.json y 26 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: curaduría 0 fallas y 806 segmentos sin una letra distinta; anclas y citas corren de nuevo en T4, sobre el sitio construido
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:19:30-03:00

### FASE T4: los avisos, en las páginas
dato: inicio 2027-01-01T08:19:30-03:00
dato: partida c883e1f
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T4`
esperado: instalada: T4 | comparados: 1 | difieren: 0
obtenido: instalada: T4 | comparados: 1 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(from = 34)' > /dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --quiet; echo $?`
esperado: 0
obtenido: 0
medir: `grep -l 'Consta en:' 40_salidas/sitio/*.html | wc -l | tr -d ' '`
esperado: 6
obtenido: 6
medir: `Rscript tests/medir_buscador.R 2>/dev/null | grep '^resueltas'`
esperado: resueltas: 8 de 10
obtenido: resueltas: 8 de 10
medir: `Rscript tests/probar_anclas.R | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
medir: `Rscript tests/probar_curaduria.R | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
medir: `Rscript tests/inventario_anclas.R | grep '^publicadas'`
esperado: publicadas_que_resuelven: 848 de 848
obtenido: publicadas_que_resuelven: 848 de 848
medir: `grep -l 'Consta en:' 40_salidas/intermedios/sitio_base/*.html | wc -l | tr -d ' '`
esperado: 1
obtenido: 1
Estado: completada
Commits: a1e3740 feat(paginas): avisos de vigencia y de alcance en cada norma
Cambios sustantivos: los avisos van arriba de la ficha y se componen desde la curaduría; los listados muestran el aviso corto y el estado de la vigencia
Verificación: los tripletes de arriba (9 mediciones)
Alcance: 1 ruta en sus commits: 30_procesamiento/34_generar_paginas.R; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: anclas 0, curaduría 0, citas 848 de 848, buscador 8 de 10
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:19:59-03:00

### FASE T5: la guía de estilo gráfico en todo el sitio
dato: inicio 2027-01-01T08:20:00-03:00
dato: partida a1e3740
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T5`
esperado: instalada: T5 | comparados: 10 | difieren: 0
obtenido: instalada: T5 | comparados: 10 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(from = 33)' > /dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --quiet; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_anclas.R | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
medir: `Rscript tests/inventario_anclas.R | grep '^publicadas'`
esperado: publicadas_que_resuelven: 848 de 848
obtenido: publicadas_que_resuelven: 848 de 848
medir: `Rscript tests/probar_curaduria.R | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
medir: `cmp 30_procesamiento/34_plantillas_sitio/variables_color.css "$HERRAMIENTAS_DEV_PATH/../slep_guia_estilo_grafico/40_salidas/linea_editorial/33_variables_color.css"; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript tests/medir_buscador.R 2>/dev/null | grep '^resueltas'`
esperado: resueltas: 8 de 10
obtenido: resueltas: 8 de 10
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_texto_intacto.R --desde=efc338d`
esperado: normas: 25 | segmentos: 806 | distintos: 0
obtenido: normas: 25 | segmentos: 806 | distintos: 0
Estado: completada
Commits: a50ff9e feat(sitio): guia de estilo grafico en todo el sitio
Cambios sustantivos: cabecera propia en vez de la barra de Quarto, hoja de estilo según la guía del Área con sus colores copiados idénticos, y cada norma se presenta igual en índices, temas y relacionadas; relaciones.json cambia solo en la redacción de las explicaciones
Verificación: los tripletes de arriba (9 mediciones)
Alcance: 10 rutas en sus commits: 10_utils/10_configuracion.R, 10_utils/10_utils.R, 30_procesamiento/33_relaciones.R, 30_procesamiento/34_generar_paginas.R, 30_procesamiento/34_plantillas_sitio/busqueda.html, 30_procesamiento/34_plantillas_sitio/cabecera.html, 30_procesamiento/34_plantillas_sitio/estilo.css, 30_procesamiento/34_plantillas_sitio/variables_color.css y 2 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: anclas 0, curaduría 0, citas 848 de 848, buscador 8 de 10, texto legal sin distintos
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:20:39-03:00

### FASE T6: lo que dice cada resultado
dato: inicio 2027-01-01T08:20:39-03:00
dato: partida a50ff9e
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T6`
esperado: instalada: T6 | comparados: 3 | difieren: 0
obtenido: instalada: T6 | comparados: 3 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(from = 34)' > /dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --quiet; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript tests/inventario_anclas.R | grep '^publicadas'`
esperado: publicadas_que_resuelven: 848 de 848
obtenido: publicadas_que_resuelven: 848 de 848
medir: `Rscript tests/medir_buscador.R 2>/dev/null | grep '^resueltas'`
esperado: resueltas: 8 de 10
obtenido: resueltas: 8 de 10
medir: `Rscript tests/probar_anclas.R | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
medir: `Rscript tests/probar_curaduria.R | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
Estado: completada
Commits: ad3395c feat(buscador): tipo, estado y aviso en cada resultado
Cambios sustantivos: cada norma deja en el índice su línea de tipo y sus avisos, en atributos que no entran al texto buscado, y el resultado los muestra
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 3 rutas en sus commits: 30_procesamiento/34_generar_paginas.R, 30_procesamiento/34_plantillas_sitio/busqueda.html, 30_procesamiento/34_plantillas_sitio/estilo.css; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: anclas 0, curaduría 0, citas 848 de 848, buscador 8 de 10: el orden de los resultados no cambió
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:21:17-03:00

### FASE T7: los filtros y la prueba de la interfaz
dato: inicio 2027-01-01T08:21:17-03:00
dato: partida ad3395c
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T7`
esperado: instalada: T7 | comparados: 6 | difieren: 0
obtenido: instalada: T7 | comparados: 6 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(from = 34)' > /dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --quiet; echo $?`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_pruebas.sh`
esperado: anclas: 0 | curaduria: 0 | citas: 848 de 848 | buscador: 8 de 10 | interfaz: 0
obtenido: anclas: 0 | curaduria: 0 | citas: 848 de 848 | buscador: 8 de 10 | interfaz: 0
medir: `Rscript tests/medir_interfaz.R --sitio 40_salidas/intermedios/sitio_roto 2>/dev/null | tail -1`
esperado: fallas: 1
obtenido: fallas: 1
dato: se miraron resultados_dark_1280, index_light_1280 y resultados_light_390: calzan con la maqueta en tamaños, aire y contenido de cada resultado; nada encimado, cortado ni oscuro. El extracto y la página citada difieren del ejemplo de la maqueta, como el encargo admite
Estado: completada
Commits: 5017d6a feat(buscador): filtros por tipo, tema y anio, y prueba de la interfaz
Cambios sustantivos: tres filtros que se suman, el botón que los quita y una prueba que mide el sitio en Chrome, en claro y oscuro, a 1280 y 390 px
Verificación: los tripletes de arriba (5 mediciones)
Alcance: 6 rutas en sus commits: 30_procesamiento/34_generar_paginas.R, 30_procesamiento/34_plantillas_sitio/busqueda.html, 30_procesamiento/34_plantillas_sitio/estilo.css, tests/medir_buscador.R, tests/medir_interfaz.R, tests/servidor_local.R; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: las cinco PRUEBAS en verde: anclas 0, curaduría 0, citas 848 de 848, buscador 8 de 10, interfaz 0; la copia rota da 1 falla
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:23:10-03:00

### FASE T8: las pruebas en cada publicación
dato: inicio 2027-01-01T08:23:11-03:00
dato: partida 5017d6a
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T8`
esperado: instalada: T8 | comparados: 1 | difieren: 0
obtenido: instalada: T8 | comparados: 1 | difieren: 0
medir: `Rscript -e 'cat(length(yaml::read_yaml(".github/workflows/publicar.yml")[["jobs"]][["construir"]][["steps"]]))'`
esperado: 18
obtenido: 18
Estado: completada
Commits: 9c499ef ci(publicar): pruebas antes de publicar y paquetes de fecha fija
Cambios sustantivos: la publicación corre las pruebas antes de reemplazar el sitio, compara los datos regenerados con los versionados y usa paquetes de R de fecha fija
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 1 ruta en sus commits: .github/workflows/publicar.yml; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin cambio de conducta: las PRUEBAS no miran el flujo de publicación; vuelven a correr en la FASE R
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:23:12-03:00

### FASE T9: la documentación
dato: inicio 2027-01-01T08:23:12-03:00
dato: partida 9c499ef
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_instalar.sh T9`
esperado: instalada: T9 | comparados: 7 | difieren: 0
obtenido: instalada: T9 | comparados: 7 | difieren: 0
medir: `perl -pi -e "s/^\| AAAA-MM-DD \| Ses/| $(date +%F) | Ses/" CLAUDE.md; grep -c "^| $(date +%F) | Ses" CLAUDE.md`
esperado: 1
obtenido: 1
Estado: completada
Commits: eac60e3 docs(proyecto): readme, contrato y rutas al dia
Cambios sustantivos: README, contrato, ruta y documentos que los citan quedan al día; la fila de Últimos cambios lleva la fecha de hoy
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 7 rutas en sus commits: 50_documentacion/activa/50_datos_versionados_autorizados.md, 50_documentacion/activa/50_locale_utf8.md, 50_documentacion/activa/50_ruta_desarrollo.md, 50_documentacion/activa/backlog_acumulativo.md, 50_documentacion/activa/decisiones/20260910_decision_precedencia_buscador.md, CLAUDE.md, README.md; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin cambio de conducta: solo documentación
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:23:13-03:00

### FASE R: auditoría y reparación
dato: inicio 2027-01-01T08:23:24-03:00
dato: partida eac60e3
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --quiet; echo $?`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_pruebas.sh`
esperado: anclas: 0 | curaduria: 0 | citas: 848 de 848 | buscador: 8 de 10 | interfaz: 0
obtenido: anclas: 0 | curaduria: 0 | citas: 848 de 848 | buscador: 8 de 10 | interfaz: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_auditoria.R | sed -n 1p`
esperado: direcciones: 848 | perdidas: 0 | textos comparados: 806 | vacios: 0 | distintos: 0
obtenido: direcciones: 848 | perdidas: 0 | textos comparados: 806 | vacios: 0 | distintos: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_auditoria.R | sed -n 2p`
esperado: relaciones: 552 a 557 | remision: 46 a 51
obtenido: relaciones: 552 a 557 | remision: 46 a 51
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_auditoria.R --plantar | sed -n 1p`
esperado: direcciones: 848 | perdidas: 1 | textos comparados: 806 | vacios: 0 | distintos: 1
obtenido: direcciones: 848 | perdidas: 1 | textos comparados: 806 | vacios: 0 | distintos: 1
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_verificar.R --tarea=final | tail -1`
esperado: comparados: 57 | difieren: 1
obtenido: comparados: 57 | difieren: 1
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_verificar.R --tarea=final | grep '^difiere' | cut -d'|' -f2 | tr -d ' '`
esperado: CLAUDE.md
obtenido: CLAUDE.md
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_texto_intacto.R --desde=efc338d`
esperado: normas: 25 | segmentos: 806 | distintos: 0
obtenido: normas: 25 | segmentos: 806 | distintos: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/anexos/50_texto_intacto.R --desde=efc338d --plantar`
esperado: normas: 25 | segmentos: 806 | distintos: 1
obtenido: normas: 25 | segmentos: 806 | distintos: 1
medir: `git diff --name-only efc338d HEAD -- 20_insumos ':!20_insumos/curaduria/metadatos_curados.json' | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `git diff --name-only efc338d HEAD -- 20_insumos | wc -l | tr -d ' '`
esperado: 1
obtenido: 1
medir: `ls 40_salidas/sitio | grep -c '^pieza'`
esperado: 0
obtenido: 0
medir: `ls 40_salidas/sitio | grep -c '^tema-'`
esperado: 17
obtenido: 17
medir: `git ls-files | grep -ciE '[.](otf|ttf|woff2?)$'`
esperado: 0
obtenido: 0
medir: `git ls-files | grep -cE '[.]css$'`
esperado: 2
obtenido: 2
medir: `git diff efc338d HEAD | grep '^+' | grep -cF "$HOME"`
esperado: 0
obtenido: 0
medir: `printf '+%s\n' "$HOME" | grep -cF "$HOME"`
esperado: 1
obtenido: 1
medir: `git push --dry-run origin HEAD >/dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
dato: 50_auditoria.R queda en los anexos: es la segunda vía de las cifras y solo lee. Su primera versión no leía las 84 páginas transcritas (daba vacíos 84); se corrigió antes de medir
dato: se borraron sitio_base, sitio_roto y fotos, creados por este encargo

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | las citas y el texto de cada artículo son los de antes | 50_auditoria.R, que lee el HTML de la línea base y el de hoy | 848 direcciones, 0 perdidas, 806 textos, 0 distintos | lo mismo | ninguna | ninguna | no aplica | con --plantar ve 1 perdida y 1 distinto |
| R-02 | los archivos quedaron como se probaron | 50_verificar.R --tarea=final | comparados 57, difieren 1 | lo mismo, y la distinta es CLAUDE.md por la fecha | ninguna | ninguna | no aplica | no aplica |
| R-03 | las relaciones pasan de 552 a 557 y las remisiones de 46 a 51 | 50_auditoria.R | 552 a 557 y 46 a 51 | lo mismo | ninguna | ninguna | no aplica | no aplica |
| R-04 | en la curaduría solo cambió lo autorizado | 50_auditoria.R, hoja por hoja | avisos, vigencia, tipo del 315, cinco fuentes de años y notas del contrato | 14 campos, todos del parche de T3 | ninguna | ninguna | no aplica | lectura del diff |
| R-05 | los avisos de tres páginas son los de la curaduría | lectura del Dictamen 78, la Resolución 482 y la 181 construidas | texto y fuentes iguales a la tabla | lo mismo | ninguna | ninguna | no aplica | no aplica |
| R-06 | el sitio del commit final pasa las PRUEBAS | run_all() completo y 50_pruebas.sh | 0, 0, 848 de 848, 8 de 10, 0 | lo mismo | ninguna | ninguna | no aplica | la copia rota da 1 falla de interfaz |
| R-07 | alcance, autoría y datos personales | git diff --name-only, git log y búsqueda de RUT, correos y rutas en lo agregado | solo rutas del ALCANCE, sin firma de herramienta, 0 hallazgos | lo mismo | ninguna | ninguna | no aplica | lectura del diff |
| R-08 | los enlaces de los avisos abren | curl a las tres direcciones | 200 en las tres | 200 en las dos de la Superintendencia y 401 en Ley Chile, que no contesta a programas | ADVIERTE | se deja el enlace | no aplica | abrirlo en un navegador |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (19 mediciones)
Alcance: ninguna ruta versionada; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: las cinco PRUEBAS en verde sobre el sitio construido completo del commit final
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T08:24:51-03:00

## Cierre

1. **Resumen:** meta cumplida; 9 de 9 tareas completadas; auditoría: aprobado con advertencias.
2. **Inventario de commits** (de `git log`):
   - 5f7a496 chore(gitignore): los archivos nuevos del corpus dejan de quedar ocultos
   - 6f10f0e feat(anclas): las citas publicadas no cambian aunque el corpus crezca
   - c883e1f feat(vigencia): sin confirmar por defecto, con avisos y fuente
   - a1e3740 feat(paginas): avisos de vigencia y de alcance en cada norma
   - a50ff9e feat(sitio): guia de estilo grafico en todo el sitio
   - ad3395c feat(buscador): tipo, estado y aviso en cada resultado
   - 5017d6a feat(buscador): filtros por tipo, tema y anio, y prueba de la interfaz
   - 9c499ef ci(publicar): pruebas antes de publicar y paquetes de fecha fija
   - eac60e3 docs(proyecto): readme, contrato y rutas al dia
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, ningún texto legal cambia: PASA (25 normas, 806 segmentos, 0 distintos; el control plantado da 1)
   - 🔒 2, el corpus y las transcripciones no se tocan: PASA (0 rutas; sin la exclusión da 1, la curaduría autorizada)
   - 🔒 3, toda cita publicada sigue funcionando: PASA (848 de 848; por segunda vía, 848 direcciones y 0 perdidas)
   - 🔒 4, nada interpretativo se publica sin firma: PASA (0 páginas de pieza; el control da 17 páginas de tema)
   - 🔒 5, nada personal ni secreto sale al repositorio público: PASA (ensayo del push 0, tipografías 0, rutas de la máquina 0; controles 2 y 1)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: 806 segmentos sin distintos, 848 citas de 848, buscador 8 de 10; relaciones 552 a 557 por el Decreto 315, como estaba previsto
7. **Dudas y pendientes consolidados:** ninguno
8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| ninguno |  |  |  |  |  |  |  |  |  |  |  |

9. **Notas para el revisor:** abrir en un navegador el enlace a la Ley 21.827 en Ley Chile (idNorma 1226950): a un pedido automático respondió 401, así que no se comprobó que lleve a esa ley; la primera publicación en GitHub Actions: sus pasos nuevos (paquetes de fecha fija, Chrome del servidor) no se pueden correr desde aquí
10. **Estado de cierre:** ninguno
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2027-01-01T08:17:49-03:00, fin 2027-01-01T08:24:51-03:00.

dato: mediciones 74, sin medir.R 0, con resultado 74
