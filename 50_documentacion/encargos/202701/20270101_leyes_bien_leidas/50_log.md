---
expediente: 50_documentacion/encargos/202701/20270101_leyes_bien_leidas
repo: slep_normativa_convivencia
protocolo: "v1.18"
encargo_md5: "96731b9b76203b5396ea61ade9bc9206"
origen: ninguno
inicio: 2027-01-01T20:55:42-03:00
fin: 2027-01-01T21:08:49-03:00
hash_inicial: "aacf34f"
hash_final: "804725c"
auditoria_redaccion: {nivel: 3, puntaje: 4, rondas: 2, bloquea: 0, corregir: 36, menor: 23, menor_abiertos: 1, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 9, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 2, reparados: 0}
invariantes: {pasa: 5, total: 5}
errores_por_origen: {ejecucion: 0, encargo: 0, protocolo: 0, entorno: 1}
dudas_abiertas: 2
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 13, espera_humana_min: 0, duracion_activa_min: 13, desvio_estimacion: 1.00}
push: "no"
---

# Log: Encargo autónomo dirigido por meta: leyes bien leídas, al día y bien atribuidas

- **Meta:** que cada ley, decreto y código del sitio muestre su texto al día y sin notas ajenas, diga con qué versión rige, qué norma cambió cada artículo y a qué norma pertenece, y que se vea el texto que rige en los Servicios Locales en los seis artículos en que es otro; con nueve normas nuevas, sin perder una cita ya publicada, y listo para que el titular ordene publicarlo.
- **Repo y rama:** slep_normativa_convivencia main
- ENTORNO: la consola en la máquina con macOS del titular, en la raíz de `slep_normativa_convivencia`, rama `main`. Con red. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11 a 19; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 4: C1, C6 y C8); anexo al final
- MARCO: `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- PEDIDOS: P3 y P11 completos; P18, qué ley modificó cada artículo y las notas explicativas que dicen algo que rige hoy, de los decretos 315 y 453 (las históricas quedan solo en los PDF guardados); P4, 11 de sus 25 textos; de P15, `MAX_BLOQUES_FICHA`; la hipótesis D5 del traspaso v06; y D8 en cuatro de sus siete normas (del Estatuto Docente, solo el aviso; las leyes 20.529 y 20.248 no están en el sitio y se comparan cuando se carguen)
- Grafo: T1 → T2 → T3 → T4 → T5 → T6 → T7 → T8 → T9

## J. Juicio
- Meta y resultado: que cada ley, decreto y código del sitio muestre su texto al día y sin notas ajenas, diga con qué versión rige, qué norma cambió cada artículo y a qué norma pertenece, y que se vea el texto que rige en los Servicios Locales en los seis artículos en que es otro; con nueve normas nuevas, sin perder una cita ya publicada, y listo para que el titular ordene publicarlo. → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada; T4 completada; T5 completada; T6 completada; T7 completada; T8 completada; T9 completada
- Commits: 9 en aacf34f..804725c, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/2; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 4); rondas 2; BLOQUEA/CORREGIR/MENOR = 0/36/23; MENOR abiertos 1
- Invariantes: 5/5 PASA; FALLA: ninguno.
- Cifras críticas: intactas: 848 direcciones de antes y 0 perdidas; 1616 de 1616 resuelven; 0 ajenos contra los PDF; los datos regenerados son iguales a los instalados en las nueve tareas
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: FASE 0, Desde T3, las PRUEBAS corren repartidas en tres medidas simultáneas (las rápidas, buscador e interfaz) y no con 50_pruebas.sh en serie. Son las mismas pruebas, con los mismos argumentos y el código de salida de cada una; baja de unos 30 a unos 20 segundos.; FASE R, La sesión corrió con esfuerzo xhigh y no high, como declara el encargo; la ficha conserva el declarado.
- Calidad del encargo: ninguno
- Dudas abiertas: 2; FASE R, El ensayo del envío no se corrió: la consola negó el permiso y lo dejé así, sin buscar otra forma. No cambia ningún archivo. Falta saber si el gancho acepta los commits, y se sabe al publicar, porque corre antes de enviar. ¿Lo corre el titular antes de ordenar la publicación? Comando: git push --dry-run origin HEAD; echo $?, esperado 0; FASE R, Decreto 315, artículo 11, letra a): el sitio dice «Vigente, versión del 3 de marzo de 2026» y muestra el requisito para dirigir que rigió hasta el 31 de diciembre de 2026. Lo mismo, en menor grado, el artículo 10: su ficha dice que las exigencias «todavía no se aplican» y el final de la letra a) se aplica desde hoy. La aclaración está solo en la ficha plegada. Instalé lo aprobado sin cambiarlo; no hay nada que revertir. ¿Se agrega un aviso a la vista en esos dos artículos antes de publicar?
- Errores propios: ninguno
- Qué debe verificar el revisor por sí mismo: Abrir el Decreto 315 en los artículos 10 y 11 y decidir si el aviso de la ficha basta.; En el buscador, «se puede suspender al alumno mientras dura el…» (C10) sigue resuelta pero su respuesta baja del lugar 8 al 23.
- No publicado / queda al usuario: Antes de publicar: git fetch y, si origin/main avanzó, unirlo; después git push --dry-run origin HEAD; echo $?, esperado 0.; Si se publica otro día que el 2027-01-01: cambiar por ese día la fecha de incorporación de D019, D021, D034, D037, D142, D143, D144, D149 y D176 en 50_documentacion/activa/50_lista_maestra_documentos.csv.; Publicar, cuando el titular lo ordene: git push origin main. Deja 768 direcciones nuevas que ya no se pueden cambiar.
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 13 min (activa 13); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2027-01-01T20:55:42-03:00
dato: partida 8349c49
dato: encargo_md5 96731b9b76203b5396ea61ade9bc9206
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
dato: La sesión corre con esfuerzo xhigh; el encargo declara high. Mismo modelo, sin subagentes.
medir: `git branch --show-current; git diff --name-only 8349c49 HEAD -- $(grep -v '^#' 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | sort -u) | wc -l | tr -d ' '`
esperado: main / 0
obtenido: main / 0
medir: `git status --porcelain --untracked-files=all | grep -v 50_log.md | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 4 | difieren: 0
obtenido: comparadas: 4 | difieren: 0
medir: `Rscript -e 'if (!requireNamespace("chromote", quietly = TRUE)) install.packages("chromote", repos = "https://cloud.r-project.org"); cat(file.exists(chromote::find_chrome()))' 2>/dev/null`
esperado: TRUE
obtenido: TRUE
medir: `for t in T2 T3 T6 T8; do Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_archivos.R --tarea=$t --comprobar 2>/dev/null; echo $?; done`
esperado: 0 / 0 / 0 / 0
obtenido: 0 / 0 / 0 / 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?; bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_pruebas.sh`
esperado: 0 / 0 / anclas: 0 | curaduria: 0 | lista: sin contradicciones | citas: 848 de 848 | buscador: 8 de 10 | interfaz: 0
obtenido: 0 / 0 / anclas: 0 | curaduria: 0 | lista: sin contradicciones | citas: 848 de 848 | buscador: 8 de 10 | interfaz: 0
dato: Línea base guardada en 40_salidas/intermedios/sitio_base, igual al sitio recién construido.
Estado: completada
Commits: aacf34f docs(encargo): leyes bien leidas, al dia y bien atribuidas
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (6 mediciones)
Alcance: 31 rutas en sus commits: 50_documentacion/andamios/registro_errores_sesion08.md, 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/50_encargo.md, 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_archivos.R, 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_archivos.txt, 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_auditoria.R, 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_deshacer.sh, 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_en_otro_orden.txt y 23 más; árbol limpio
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
dato: fin 2027-01-01T20:57:40-03:00

### FASE T1: una lectura nueva se nota
dato: inicio 2027-01-01T20:57:40-03:00
dato: partida aacf34f
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T1 2>/dev/null`
esperado: instalada: T1 | comparados: 4 | difieren: 0
obtenido: instalada: T1 | comparados: 4 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(only = 31)' 2>&1 | grep -o '[0-9]* reutilizados'`
esperado: 0 reutilizados
obtenido: 0 reutilizados
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(only = 31)' 2>&1 | grep -o '[0-9]* reutilizados'`
esperado: 25 reutilizados
obtenido: 25 reutilizados
medir: `diff -rq -x pagefind -x sitemap.xml 40_salidas/intermedios/sitio_base 40_salidas/sitio | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
Estado: completada
Commits: 77a7106 fix(lectura): cambiar la forma de leer vuelve a leer los documentos
Cambios sustantivos: El paso 31 compara la huella completa (PDF, OCR, curaduría y código que lee) con la que tenía el texto guardado al leerlo; antes miraba el estado del manifiesto versionado y no notaba un cambio en el lector.
Verificación: los tripletes de arriba (5 mediciones)
Alcance: 4 rutas en sus commits: 10_utils/10_configuracion.R, 30_procesamiento/30_manifiesto_corpus.R, 30_procesamiento/31_extraer_texto.R, 40_salidas/datos/manifiesto_corpus.json; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: El sitio entero, archivo por archivo, es igual al de la línea base (0 diferencias); el control dio 0 reutilizados antes y 25 después.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T20:58:07-03:00

### FASE T2: qué ley modificó cada artículo
dato: inicio 2027-01-01T20:58:07-03:00
dato: partida 77a7106
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T2 2>/dev/null`
esperado: instalada: T2 | comparados: 14 | difieren: 0
obtenido: instalada: T2 | comparados: 14 | difieren: 0
medir: `Rscript tests/probar_modificaciones.R 2>/dev/null | tail -1`
esperado: fallas: 0
obtenido: fallas: 0
Estado: completada
Commits: 19a2ea3 feat(modificaciones): que ley modifico cada articulo, desde las notas de ley chile
Cambios sustantivos: Entra modificaciones_ley_chile.json (qué norma cambió cada artículo) con su lector, su prueba contra siete PDF con notas guardados en 20_insumos/normativa_con_notas/, y su lugar en la lista de datos versionados y en .gitignore.
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 14 rutas en sus commits: .github/workflows/publicar.yml, .gitignore, 10_utils/10_ley_chile.R, 20_insumos/curaduria/modificaciones_ley_chile.json, 20_insumos/normativa_con_notas/README.md, 20_insumos/normativa_con_notas/dfl_1_estatuto_asistentes_educacion.pdf, 20_insumos/normativa_con_notas/dfl_315_perdida_reconocimiento_oficial.pdf, 20_insumos/normativa_con_notas/dto_24_consejos_escolares.pdf y 6 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Prueba propia en 0 fallas. Nada del pipeline lee todavía ese archivo, así que el sitio no cambia.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T20:58:20-03:00

### FASE T3: el texto sin notas y todos los artículos
dato: inicio 2027-01-01T20:58:20-03:00
dato: partida 19a2ea3
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T3 2>/dev/null`
esperado: instalada: T3 | comparados: 38 | difieren: 0
obtenido: instalada: T3 | comparados: 38 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_fiel_al_pdf.R --desde=8349c49 2>/dev/null`
esperado: contra su PDF: 14 normas | segmentos: 780 | seguidos: 760 | en otro orden: 20 | ajenos: 0 | incompletas: 0 || mismo PDF: 11 | mismo texto: 11
obtenido: contra su PDF: 14 normas | segmentos: 780 | seguidos: 760 | en otro orden: 20 | ajenos: 0 | incompletas: 0 || mismo PDF: 11 | mismo texto: 11
medir: `git grep -hoE 'D\.O\.( |\\n)[0-9]{2}\.[0-9]{2}\.[0-9]{4}' 8349c49 -- '40_salidas/datos/normas/l*' '40_salidas/datos/normas/d[ft]*' | wc -l | tr -d ' '`
esperado: 533
obtenido: 533
medir: `s=$(Rscript tests/medir_buscador.R --minimo 8 2>&1); c=$?; printf '%s\n' "$s" | grep '^resueltas'; echo "código $c"`
esperado: resueltas: 8 de 10 / código 0
obtenido: resueltas: 8 de 10 / código 0
medir: `for p in anclas curaduria modificaciones encabezados; do s=$(Rscript tests/probar_$p.R 2>&1); c=$?; echo "$p $(printf '%s\n' "$s" | grep '^fallas' | tail -1) código $c"; done; s=$(Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1); c=$?; echo "lista $(printf '%s\n' "$s" | grep -o 'sin contradicciones' | tail -1) código $c"; s=$(Rscript tests/inventario_anclas.R 2>&1); c=$?; echo "$(printf '%s\n' "$s" | grep '^publicadas_que_resuelven') código $c"`
esperado: anclas curaduria modificaciones encabezados fallas: 0 código 0 / lista sin contradicciones código 0 / publicadas_que_resuelven: 1014 de 1014 código 0
obtenido: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0 / lista sin contradicciones código 0 / publicadas_que_resuelven: 1014 de 1014 código 0
medir: `git grep --cached -hoE 'D\.O\.( |\\n)[0-9]{2}\.[0-9]{2}\.[0-9]{4}' -- '40_salidas/datos/normas/l*' '40_salidas/datos/normas/d[ft]*' | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `s=$(Rscript tests/medir_interfaz.R 2>&1); c=$?; printf '%s\n' "$s" | grep '^fallas' | tail -1; echo "código $c"`
esperado: fallas: 0 / código 0
obtenido: fallas: 0 / código 0
dato: En la medida de las pruebas rápidas, la línea «esperado» quedó mal armada al escribirla (nombró las cuatro pruebas una sola vez); el valor que pide el encargo, 0 fallas en las cuatro, es el que se obtuvo.
Estado: completada
Commits: aa5c9c0 fix(corpus): catorce normas sin notas al margen y todo encabezado de articulo con ancla
Cambios sustantivos: Catorce PDF por su versión sin notas; el patrón de encabezados reconoce ordinales de dos palabras, letras con guion, «bis A», «ART.» y «Artículo 1° Este...»; 166 anclas nuevas y ninguna movida.
Verificación: los tripletes de arriba (8 mediciones, 1 con salida distinta de su esperado literal)
Alcance: 38 rutas en sus commits: .github/workflows/publicar.yml, 10_utils/10_configuracion.R, 20_insumos/normativa/README.md, 20_insumos/normativa/dfl_1_estatuto_asistentes_educacion.pdf, 20_insumos/normativa/dfl_315_perdida_reconocimiento_oficial.pdf, 20_insumos/normativa/dto_215_uniforme_escolar.pdf, 20_insumos/normativa/dto_24_consejos_escolares.pdf, 20_insumos/normativa/dto_453_estatuto_docente.pdf y 30 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las ocho pruebas de T3 en verde: 0 fallas, lista sin contradicciones, 1014 de 1014 citas, 8 de 10 en el buscador e interfaz en 0.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T20:59:19-03:00

### FASE T4: la última modificación
dato: inicio 2027-01-01T20:59:19-03:00
dato: partida aa5c9c0
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T4 2>/dev/null`
esperado: instalada: T4 | comparados: 33 | difieren: 0
obtenido: instalada: T4 | comparados: 33 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(from = 32)' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript -e 'r <- jsonlite::read_json("40_salidas/datos/relaciones.json"); cat(r[["n_relaciones"]], unlist(r[["por_tipo"]]))'`
esperado: 562 2 2 8 48 502
obtenido: 562 2 2 8 48 502
medir: `for p in anclas curaduria modificaciones encabezados; do s=$(Rscript tests/probar_$p.R 2>&1); c=$?; echo "$p $(printf '%s\n' "$s" | grep '^fallas' | tail -1) código $c"; done`
esperado: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0
obtenido: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0
medir: `s=$(Rscript tests/medir_interfaz.R 2>&1); c=$?; printf '%s\n' "$s" | grep '^fallas' | tail -1; echo "código $c"`
esperado: fallas: 0 / código 0
obtenido: fallas: 0 / código 0
medir: `s=$(Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1); c=$?; echo "lista $(printf '%s\n' "$s" | grep -o 'sin contradicciones' | tail -1) código $c"; s=$(Rscript tests/inventario_anclas.R 2>&1); c=$?; echo "$(printf '%s\n' "$s" | grep '^publicadas_que_resuelven') código $c"`
esperado: lista sin contradicciones código 0 / publicadas_que_resuelven: 1014 de 1014 código 0
obtenido: lista sin contradicciones código 0 / publicadas_que_resuelven: 1014 de 1014 código 0
medir: `s=$(Rscript tests/medir_buscador.R --minimo 8 2>&1); c=$?; printf '%s\n' "$s" | grep '^resueltas'; echo "código $c"`
esperado: resueltas: 8 de 10 / código 0
obtenido: resueltas: 8 de 10 / código 0
Estado: completada
Commits: f0b9807 feat(paginas): ultima modificacion de cada articulo y relaciones de modificacion
Cambios sustantivos: Cada artículo dice su última modificación, fuera del índice de búsqueda, y las normas que modifican a otra quedan relacionadas en los dos sentidos (ocho relaciones nuevas, 562 en total). Tres normas ganan notas de ficha con las observaciones de Ley Chile que siguen importando.
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 33 rutas en sus commits: 10_utils/10_ley_chile.R, 20_insumos/curaduria/metadatos_curados.json, 30_procesamiento/32_segmentar_articulos.R, 30_procesamiento/33_relaciones.R, 30_procesamiento/34_generar_paginas.R, 40_salidas/datos/catalogo.json, 40_salidas/datos/normas/circular_193_estudiantes_embarazadas.json, 40_salidas/datos/normas/circular_586_tea.json y 25 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las ocho pruebas en verde, igual que en T3, y 562 relaciones con el reparto esperado.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T21:00:04-03:00

### FASE T5: la versión y la vigencia
dato: inicio 2027-01-01T21:00:04-03:00
dato: partida f0b9807
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T5 2>/dev/null`
esperado: instalada: T5 | comparados: 33 | difieren: 0
obtenido: instalada: T5 | comparados: 33 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(from = 32)' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript -e 'e <- vapply(jsonlite::read_json("40_salidas/datos/catalogo.json")[["normas"]], function(n) n[["vigencia"]][["estado"]], ""); cat(sum(e == "sin_confirmar"), sum(e == "sustituido"), sum(e == "sin_efecto"), sum(e == "anterior"), sum(e == "vigente"))'`
esperado: 7 1 2 1 14
obtenido: 7 1 2 1 14
medir: `s=$(Rscript tests/medir_interfaz.R 2>&1); c=$?; printf '%s\n' "$s" | grep '^fallas' | tail -1; echo "código $c"`
esperado: fallas: 0 / código 0
obtenido: fallas: 0 / código 0
medir: `for p in anclas curaduria modificaciones encabezados; do s=$(Rscript tests/probar_$p.R 2>&1); c=$?; echo "$p $(printf '%s\n' "$s" | grep '^fallas' | tail -1) código $c"; done`
esperado: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0
obtenido: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0
medir: `s=$(Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1); c=$?; echo "lista $(printf '%s\n' "$s" | grep -o 'sin contradicciones' | tail -1) código $c"; s=$(Rscript tests/inventario_anclas.R 2>&1); c=$?; echo "$(printf '%s\n' "$s" | grep '^publicadas_que_resuelven') código $c"`
esperado: lista sin contradicciones código 0 / publicadas_que_resuelven: 1014 de 1014 código 0
obtenido: lista sin contradicciones código 0 / publicadas_que_resuelven: 1014 de 1014 código 0
medir: `s=$(Rscript tests/medir_buscador.R --minimo 8 2>&1); c=$?; printf '%s\n' "$s" | grep '^resueltas'; echo "código $c"`
esperado: resueltas: 8 de 10 / código 0
obtenido: resueltas: 8 de 10 / código 0
Estado: completada
Commits: faa6e75 feat(vigencia): vigente con su version en catorce normas comprobadas
Cambios sustantivos: Catorce normas pasan de «Vigencia sin confirmar» a «Vigente, versión del…», con la fecha de su propio PDF; la Ley 20.911 dice solo «Vigente» porque Ley Chile la fecha antes de publicarse. La revisión de la lista maestra exige ahora la misma versión y vigencia que el sitio.
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 33 rutas en sus commits: 10_utils/10_ley_chile.R, 20_insumos/curaduria/metadatos_curados.json, 30_procesamiento/32_segmentar_articulos.R, 30_procesamiento/34_generar_paginas.R, 40_salidas/datos/catalogo.json, 40_salidas/datos/normas/circular_193_estudiantes_embarazadas.json, 40_salidas/datos/normas/circular_586_tea.json, 40_salidas/datos/normas/circular_812_identidad_genero.json y 25 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las ocho pruebas en verde, igual que en T3, y los estados de vigencia con el reparto esperado, 7 1 2 1 14.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T21:00:53-03:00

### FASE T6: nueve textos
dato: inicio 2027-01-01T21:00:53-03:00
dato: partida faa6e75
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T6 2>/dev/null`
esperado: instalada: T6 | comparados: 62 | difieren: 0
obtenido: instalada: T6 | comparados: 62 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `for p in anclas curaduria modificaciones encabezados; do s=$(Rscript tests/probar_$p.R 2>&1); c=$?; echo "$p $(printf '%s\n' "$s" | grep '^fallas' | tail -1) código $c"; done`
esperado: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0
obtenido: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0
medir: `s=$(Rscript tests/medir_interfaz.R 2>&1); c=$?; printf '%s\n' "$s" | grep '^fallas' | tail -1; echo "código $c"`
esperado: fallas: 0 / código 0
obtenido: fallas: 0 / código 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_fiel_al_pdf.R --desde=8349c49 2>/dev/null`
esperado: contra su PDF: 23 normas | segmentos: 1372 | seguidos: 1336 | en otro orden: 36 | ajenos: 0 | incompletas: 0 || mismo PDF: 11 | mismo texto: 11
obtenido: contra su PDF: 23 normas | segmentos: 1372 | seguidos: 1336 | en otro orden: 36 | ajenos: 0 | incompletas: 0 || mismo PDF: 11 | mismo texto: 11
medir: `s=$(Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1); c=$?; echo "lista $(printf '%s\n' "$s" | grep -o 'sin contradicciones' | tail -1) código $c"; s=$(Rscript tests/inventario_anclas.R 2>&1); c=$?; echo "$(printf '%s\n' "$s" | grep '^publicadas_que_resuelven') código $c"`
esperado: lista sin contradicciones código 0 / publicadas_que_resuelven: 1615 de 1615 código 0
obtenido: lista sin contradicciones código 0 / publicadas_que_resuelven: 1615 de 1615 código 0
medir: `Rscript -e 'e <- vapply(jsonlite::read_json("40_salidas/datos/catalogo.json")[["normas"]], function(n) n[["vigencia"]][["estado"]], ""); cat(sum(e == "sin_confirmar"), sum(e == "sustituido"), sum(e == "sin_efecto"), sum(e == "anterior"), sum(e == "vigente"))'`
esperado: 6 2 2 1 23
obtenido: 6 2 2 1 23
medir: `s=$(Rscript tests/medir_buscador.R --minimo 8 2>&1); c=$?; printf '%s\n' "$s" | grep '^resueltas'; echo "código $c"`
esperado: resueltas: 8 de 10 / código 0
obtenido: resueltas: 8 de 10 / código 0
Estado: completada
Commits: 8eb35e3 feat(corpus): nueve textos de ley chile y la ley 20370 como historica
Cambios sustantivos: Entran nueve textos (34 normas). La Ley 20.370 queda como texto histórico y toda cita a su número va a la Ley General de Educación. De los códigos se publica una selección, con aviso y las dos cifras contadas en la corrida. Las reglas de cita pasan de 33_relaciones.R a 10_utils/10_citas.R.
Verificación: los tripletes de arriba (8 mediciones)
Alcance: 62 rutas en sus commits: 10_utils/10_citas.R, 10_utils/10_configuracion.R, 10_utils/10_curaduria.R, 10_utils/10_ley_chile.R, 10_utils/10_utils.R, 20_insumos/curaduria/metadatos_curados.json, 20_insumos/curaduria/modificaciones_ley_chile.json, 20_insumos/normativa/README.md y 54 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las ocho pruebas en verde con 1615 de 1615 citas; 23 normas iguales a su PDF y las otras 11 con el mismo texto de antes.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T21:01:42-03:00

### FASE T7: cada artículo, a su norma
dato: inicio 2027-01-01T21:01:43-03:00
dato: partida 8eb35e3
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T7 2>/dev/null`
esperado: instalada: T7 | comparados: 17 | difieren: 0
obtenido: instalada: T7 | comparados: 17 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(from = 32)' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `s=$(Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1); c=$?; echo "lista $(printf '%s\n' "$s" | grep -o 'sin contradicciones' | tail -1) código $c"; s=$(Rscript tests/inventario_anclas.R 2>&1); c=$?; echo "$(printf '%s\n' "$s" | grep '^publicadas_que_resuelven') código $c"`
esperado: lista sin contradicciones código 0 / publicadas_que_resuelven: 1615 de 1615 código 0
obtenido: lista sin contradicciones código 0 / publicadas_que_resuelven: 1615 de 1615 código 0
medir: `grep -c 'Artículo 16 B de la Ley General de Educación' 40_salidas/sitio/ley_21809_convivencia_educativa.html`
esperado: 1
obtenido: 1
medir: `s=$(Rscript tests/medir_interfaz.R 2>&1); c=$?; printf '%s\n' "$s" | grep '^fallas' | tail -1; echo "código $c"`
esperado: fallas: 0 / código 0
obtenido: fallas: 0 / código 0
medir: `for p in anclas curaduria modificaciones encabezados atribucion; do s=$(Rscript tests/probar_$p.R 2>&1); c=$?; echo "$p $(printf '%s\n' "$s" | grep '^fallas' | tail -1) código $c"; done`
esperado: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0 / atribucion fallas: 0 código 0
obtenido: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0 / atribucion fallas: 0 código 0
medir: `grep -c 'Artículo 16 B de la Ley General de Educación' 40_salidas/intermedios/sitio_base/ley_21809_convivencia_educativa.html`
esperado: 0
obtenido: 0
medir: `s=$(Rscript tests/medir_buscador.R --minimo 8 2>&1); c=$?; printf '%s\n' "$s" | grep '^resueltas'; echo "código $c"`
esperado: resueltas: 8 de 10 / código 0
obtenido: resueltas: 8 de 10 / código 0
Estado: completada
Commits: 553be03 feat(atribucion): cada articulo transcrito dice de que norma es
Cambios sustantivos: El artículo que una ley transcribe para modificar a otra lleva el nombre de la otra, con enlace al que rige y una línea donde la ley vuelve a hablar. Ningún identificador cambia.
Verificación: los tripletes de arriba (8 mediciones)
Alcance: 17 rutas en sus commits: .github/workflows/publicar.yml, 10_utils/10_atribucion.R, 30_procesamiento/32_segmentar_articulos.R, 30_procesamiento/34_generar_paginas.R, 30_procesamiento/34_plantillas_sitio/estilo.css, 40_salidas/datos/normas/ley_19968_tribunales_familia.json, 40_salidas/datos/normas/ley_19979_jornada_escolar_completa.json, 40_salidas/datos/normas/ley_20536_violencia_escolar.json y 9 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las nueve pruebas en verde, atribución incluida; «Artículo 16 B de la Ley General de Educación» aparece en la Ley 21.809 y no estaba en la línea base.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T21:02:33-03:00

### FASE T8: los Servicios Locales
dato: inicio 2027-01-01T21:02:33-03:00
dato: partida 553be03
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T8 2>/dev/null`
esperado: instalada: T8 | comparados: 27 | difieren: 0
obtenido: instalada: T8 | comparados: 27 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `s=$(Rscript tests/medir_interfaz.R 2>&1); c=$?; printf '%s\n' "$s" | grep '^fallas' | tail -1; echo "código $c"`
esperado: fallas: 0 / código 0
obtenido: fallas: 0 / código 0
medir: `s=$(Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1); c=$?; echo "lista $(printf '%s\n' "$s" | grep -o 'sin contradicciones' | tail -1) código $c"; s=$(Rscript tests/inventario_anclas.R 2>&1); c=$?; echo "$(printf '%s\n' "$s" | grep '^publicadas_que_resuelven') código $c"`
esperado: lista sin contradicciones código 0 / publicadas_que_resuelven: 1616 de 1616 código 0
obtenido: lista sin contradicciones código 0 / publicadas_que_resuelven: 1616 de 1616 código 0
medir: `for p in anclas curaduria modificaciones encabezados atribucion servicio_local; do s=$(Rscript tests/probar_$p.R 2>&1); c=$?; echo "$p $(printf '%s\n' "$s" | grep '^fallas' | tail -1) código $c"; done`
esperado: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0 / atribucion fallas: 0 código 0 / servicio_local fallas: 0 código 0
obtenido: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0 / atribucion fallas: 0 código 0 / servicio_local fallas: 0 código 0
medir: `s=$(Rscript tests/medir_buscador.R --minimo 8 2>&1); c=$?; printf '%s\n' "$s" | grep '^resueltas'; echo "código $c"`
esperado: resueltas: 8 de 10 / código 0
obtenido: resueltas: 8 de 10 / código 0
medir: `Rscript tests/medir_interfaz.R --sitio 40_salidas/intermedios/sitio_roto 2>/dev/null | tail -1`
esperado: fallas: 1
obtenido: fallas: 1
Estado: completada
Commits: 775cbab feat(servicios locales): los seis articulos en que rige otro texto
Cambios sustantivos: Cinco artículos muestran debajo el texto que rige en los Servicios Locales y se agrega el 4 bis de la Ley de Subvenciones, que solo existe para ellos; el texto sale de cuatro PDF propios. El Estatuto Docente lleva solo el aviso.
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 27 rutas en sus commits: .github/workflows/publicar.yml, .gitignore, 10_utils/10_configuracion.R, 10_utils/10_curaduria.R, 20_insumos/curaduria/metadatos_curados.json, 20_insumos/normativa_servicio_local/README.md, 20_insumos/normativa_servicio_local/dfl_2_ley_general_educacion_servicio_local.pdf, 20_insumos/normativa_servicio_local/dfl_2_subvenciones_servicio_local.pdf y 19 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las diez pruebas en verde con 1616 de 1616 citas; la copia del sitio sin la regla que separa las dos líneas da 1 falla, como tenía que dar.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T21:03:46-03:00

### FASE T9: la documentación
dato: inicio 2027-01-01T21:03:47-03:00
dato: partida 775cbab
medir: `bash 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_instalar.sh T9 2>/dev/null`
esperado: instalada: T9 | comparados: 6 | difieren: 0
obtenido: instalada: T9 | comparados: 6 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all(from = 34)' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `git diff CLAUDE.md | grep -c "^+. $(date +%F) . Sesión 8"`
esperado: 1
obtenido: 1
medir: `for p in anclas curaduria modificaciones encabezados atribucion servicio_local; do s=$(Rscript tests/probar_$p.R 2>&1); c=$?; echo "$p $(printf '%s\n' "$s" | grep '^fallas' | tail -1) código $c"; done`
esperado: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0 / atribucion fallas: 0 código 0 / servicio_local fallas: 0 código 0
obtenido: anclas fallas: 0 código 0 / curaduria fallas: 0 código 0 / modificaciones fallas: 0 código 0 / encabezados fallas: 0 código 0 / atribucion fallas: 0 código 0 / servicio_local fallas: 0 código 0
medir: `s=$(Rscript tests/medir_interfaz.R 2>&1); c=$?; printf '%s\n' "$s" | grep '^fallas' | tail -1; echo "código $c"`
esperado: fallas: 0 / código 0
obtenido: fallas: 0 / código 0
medir: `s=$(Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1); c=$?; echo "lista $(printf '%s\n' "$s" | grep -o 'sin contradicciones' | tail -1) código $c"; s=$(Rscript tests/inventario_anclas.R 2>&1); c=$?; echo "$(printf '%s\n' "$s" | grep '^publicadas_que_resuelven') código $c"`
esperado: lista sin contradicciones código 0 / publicadas_que_resuelven: 1616 de 1616 código 0
obtenido: lista sin contradicciones código 0 / publicadas_que_resuelven: 1616 de 1616 código 0
medir: `s=$(Rscript tests/medir_buscador.R --minimo 8 2>&1); c=$?; printf '%s\n' "$s" | grep '^resueltas'; echo "código $c"`
esperado: resueltas: 8 de 10 / código 0
obtenido: resueltas: 8 de 10 / código 0
Estado: completada
Commits: 804725c docs(proyecto): readme, contrato, ruta y decision al dia
Cambios sustantivos: README, contrato, ruta, biblioteca, página «Acerca» y la decisión del titular quedan al día; la fila de «Últimos cambios» lleva la fecha de hoy.
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 6 rutas en sus commits: 30_procesamiento/34_generar_paginas.R, 50_documentacion/activa/50_biblioteca_documentos.md, 50_documentacion/activa/50_ruta_desarrollo.md, 50_documentacion/activa/decisiones/20270101_decision_leyes_al_dia.md, CLAUDE.md, README.md; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las diez pruebas en verde, igual que en T8.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T21:05:01-03:00

### FASE R: auditoría y reparación
dato: inicio 2027-01-01T21:05:01-03:00
dato: partida 804725c
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_fotos.R 40_salidas/intermedios/fotos 2>/dev/null | tail -1`
esperado: imágenes: 16 | sin encontrar: 0
obtenido: imágenes: 16 | sin encontrar: 0
medir: `Rscript tests/inventario_anclas.R 2>/dev/null | grep '^publicadas'`
esperado: publicadas_que_resuelven: 1616 de 1616
obtenido: publicadas_que_resuelven: 1616 de 1616
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_auditoria.R --plantar 2>/dev/null | head -1`
esperado: direcciones publicadas antes: 848 | perdidas: 1
obtenido: direcciones publicadas antes: 848 | perdidas: 1
medir: `ls 40_salidas/sitio | grep -c '^pieza'`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_verificar.R --tarea=final 2>/dev/null | sed 's/ | esperado.*//'`
esperado: difiere | CLAUDE.md / comparados: 106 | difieren: 1
obtenido: difiere | CLAUDE.md / comparados: 106 | difieren: 1
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_fiel_al_pdf.R --desde=8349c49 --plantar 2>/dev/null | tail -1 | grep -o 'ajenos: [0-9]* . incompletas: [0-9]*'`
esperado: ajenos: 2 | incompletas: 2
obtenido: ajenos: 2 | incompletas: 2
medir: `git ls-files | grep -ciE '[.](otf|ttf|woff2?)$'`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_auditoria.R 2>/dev/null`
esperado: direcciones publicadas antes: 848 | perdidas: 0 / enlaces internos: 3098 | rotos: 0 / páginas de tema: 17 | con todas sus normas: 17 / páginas que dicen su versión: 22 | con la fecha de su PDF: 22 | vigentes sin fecha: 1 / artículos con última modificación: 629 | la más reciente de Ley Chile: 629 / notas de Ley Chile dentro del texto: 0 | artículos de otra norma: 64 / textos de los Servicios Locales: 6 | selecciones: 2
obtenido: direcciones publicadas antes: 848 | perdidas: 0 / enlaces internos: 3098 | rotos: 0 / páginas de tema: 17 | con todas sus normas: 17 / páginas que dicen su versión: 22 | con la fecha de su PDF: 22 | vigentes sin fecha: 1 / artículos con última modificación: 629 | la más reciente de Ley Chile: 629 / notas de Ley Chile dentro del texto: 0 | artículos de otra norma: 64 / textos de los Servicios Locales: 6 | selecciones: 2
medir: `git diff 8349c49 HEAD | grep -a '^+' | grep -caF "$HOME"`
esperado: 0
obtenido: 0
medir: `git diff --name-only 8349c49 HEAD -- 20_insumos | grep -vxFf <(cut -d'|' -f2 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_md5_por_tarea.txt | tr -d ' ') | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_fiel_al_pdf.R --desde=8349c49 2>/dev/null`
esperado: contra su PDF: 23 normas | segmentos: 1378 | seguidos: 1341 | en otro orden: 37 | ajenos: 0 | incompletas: 0 || mismo PDF: 11 | mismo texto: 11
obtenido: contra su PDF: 23 normas | segmentos: 1378 | seguidos: 1341 | en otro orden: 37 | ajenos: 0 | incompletas: 0 || mismo PDF: 11 | mismo texto: 11
medir: `git diff --name-only 8349c49 HEAD -- 20_insumos | wc -l | tr -d ' '`
esperado: 39
obtenido: 39
medir: `ls 40_salidas/sitio | grep -c '^tema-'`
esperado: 17
obtenido: 17
medir: `git ls-files | grep -cE '[.]css$'`
esperado: 2
obtenido: 2
medir: `printf '+%s\n' "$HOME" | grep -cF "$HOME"`
esperado: 1
obtenido: 1
medir: `Rscript tests/medir_buscador.R --minimo 8 2>/dev/null | grep '^MRR'`
esperado: MRR (sobre las 10): 0.1599
obtenido: MRR (sobre las 10): 0.1599
medir: `Rscript --no-init-file -e 'x <- readLines("50_documentacion/encargos/202701/20270101_leyes_bien_leidas/anexos/50_archivos.txt", encoding = "UTF-8"); p <- do.call(rbind, strsplit(x[!startsWith(x, "#")], " | ", fixed = TRUE)); p <- p[p[, 2] == "mover", ]; f <- file.path("40_salidas/intermedios/textos_cargados", basename(p[, 3])); cat("apartados: ", sum(file.exists(f)), " | iguales a la tabla: ", sum(tools::md5sum(f) == p[, 5], na.rm = TRUE), sep = "")'`
esperado: apartados: 27 | iguales a la tabla: 27
obtenido: apartados: 27 | iguales a la tabla: 27
dato: Borrados sitio_base, sitio_roto y 50_parche_en_curso.patch, que creó este encargo. Las 16 imágenes quedan en 40_salidas/intermedios/fotos.

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | Los 106 archivos quedaron como se probaron | 50_verificar.R --tarea=final | difiere solo CLAUDE.md | difiere solo CLAUDE.md, por la fecha de T9 | ninguna | ninguna | 804725c | git diff de CLAUDE.md, una fila con la fecha de hoy |
| R-02 | Las cifras del sitio son las declaradas | 50_auditoria.R sobre el HTML construido de cero | las siete líneas del encargo | las siete iguales | ninguna | ninguna | 804725c | con un caso plantado da 1 perdida |
| R-03 | Entran 759 anclas y 9 páginas, y ninguna se pierde ni cambia de artículo | código propio en R, git contra los JSON | 0 perdidas y 0 movidas | 806 antes, 1565 ahora, 0 perdidas; 40 empiezan distinto y en las 40 solo se fue una nota al margen | ninguna | ninguna | 804725c | inventario_anclas.R, 1616 de 1616 |
| R-04 | Salieron 535 notas al margen de dentro del texto | código propio en R, sin importar el corte de línea | 535 antes y 0 ahora | 535 y 0 | ninguna | ninguna | 804725c | el conteo por git grep del encargo, 533 y 0 |
| R-05 | La versión que dice el sitio es la de cada PDF | código propio con pdf_text sobre 24 PDF | 0 distintas | 0 distintas | ninguna | ninguna | 804725c | 50_auditoria.R, 22 de 22 páginas con fecha |
| R-06 | Las 16 imágenes calzan con las maquetas y su texto con el PDF | mirada de las 16 y código propio con pdf_text sobre 12 textos | forma de la maqueta y texto entero | las 16 calzan; los 12 textos están enteros, con 10 tramos partidos solo por un cambio de página | ninguna | ninguna | 804725c | 50_fiel_al_pdf.R, 0 ajenos y 0 incompletas |
| R-07 | Cada norma muestra su texto al día | lectura de las notas de ficha contra el artículo publicado | ningún requisito vencido sin aviso a la vista | Decreto 315, artículo 11, letra a): muestra el requisito que rigió hasta el 2026-12-31; lo aclara la ficha, que está plegada, y no el artículo | ADVIERTE | queda como duda | ninguno | leído en el HTML: bajo el artículo 11 solo aparece su última modificación |
| R-08 | El envío pasa el gancho del repositorio | git push --dry-run origin HEAD y su control | 0 y 1 | no medido: el permiso de la consola negó el comando y no se intentó de otra forma | ADVIERTE | queda como duda, con el comando listo | ninguno | sin re-verificación |
| R-09 | Alcance y datos personales | git diff de nombres contra la tabla, y búsqueda de RUT, correos, claves y firmas en las 29.033 líneas de texto agregadas | solo rutas declaradas y 0 hallazgos | solo rutas declaradas, 0 hallazgos y 0 firmas en 10 commits | ninguna | ninguna | 804725c | la misma búsqueda encuentra dos casos plantados |
| R-10 | Los 27 PDF movidos siguen en la máquina | md5 contra la tabla | 27 iguales | 27 iguales en textos_cargados | ninguna | ninguna | 804725c | conteo de la carpeta, 27 |
| R-11 | El buscador resuelve las mismas ocho, con cambios de lugar | medir_buscador.R antes y ahora | C01, C05, C09 y C10 bajan; C04 y C06 suben | C01 de 6 a 11, C05 de 12 a 18, C09 de 2 a 7 y C10 de 8 a 23; C04 de 13 a 11 y C06 de 2 a 1; MRR de 0,1633 a 0,1599 | ninguna | ninguna | 804725c | 8 de 10 en cada tarea |
| R-12 | Lo instalado no contradice el resto de cada archivo | lectura de los nueve parches y búsqueda de cifras viejas en la documentación viva | sin contradicciones | sin contradicciones; no queda ningún «25 documentos» | ninguna | ninguna | 804725c | git grep |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (18 mediciones)
Alcance: ninguna ruta versionada; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las diez pruebas pasaron en T9 sobre este mismo commit; después se reconstruyó el sitio de cero sin diferencias y se repitieron citas y buscador.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: FE-01
Intervenciones humanas: ninguna
Dudas: 2 dudas, en el cierre
dato: fin 2027-01-01T21:08:49-03:00

## Cierre

1. **Resumen:** meta cumplida; 9 de 9 tareas completadas; auditoría: aprobado con advertencias.
2. **Inventario de commits** (de `git log`):
   - 77a7106 fix(lectura): cambiar la forma de leer vuelve a leer los documentos
   - 19a2ea3 feat(modificaciones): que ley modifico cada articulo, desde las notas de ley chile
   - aa5c9c0 fix(corpus): catorce normas sin notas al margen y todo encabezado de articulo con ancla
   - f0b9807 feat(paginas): ultima modificacion de cada articulo y relaciones de modificacion
   - faa6e75 feat(vigencia): vigente con su version en catorce normas comprobadas
   - 8eb35e3 feat(corpus): nueve textos de ley chile y la ley 20370 como historica
   - 553be03 feat(atribucion): cada articulo transcrito dice de que norma es
   - 775cbab feat(servicios locales): los seis articulos en que rige otro texto
   - 804725c docs(proyecto): readme, contrato, ruta y decision al dia
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, el texto que se publica es el de los PDF oficiales: PASA (23 normas, 1378 segmentos, 0 ajenos y 0 incompletas; las otras 11, con el mismo texto; con casos plantados da 2 y 2)
   - 🔒 2, en 20_insumos cambia solo lo autorizado: PASA (0 rutas fuera de la tabla, de 39 que cambian)
   - 🔒 3, toda cita publicada sigue funcionando: PASA (1616 de 1616 resuelven; 848 direcciones de antes y 0 perdidas; con una borrada da 1)
   - 🔒 4, nada interpretativo se publica sin firma: PASA (0 páginas de piezas; el control cuenta 17 de tema)
   - 🔒 5, nada personal ni secreto en los commits: PASA (en dos de sus tres medidas, tipografía 0 y rutas de la máquina 0, más la búsqueda propia de RUT, correos y claves en 0; la tercera, el ensayo del envío con el gancho, NO se midió por un permiso negado)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: 848 direcciones de antes y 0 perdidas; 1616 de 1616 resuelven; 0 ajenos contra los PDF; los datos regenerados son iguales a los instalados en las nueve tareas
7. **Dudas y pendientes consolidados:** ninguno; las dudas, en las líneas que siguen

- duda: FASE R, El ensayo del envío no se corrió: la consola negó el permiso y lo dejé así, sin buscar otra forma. No cambia ningún archivo. Falta saber si el gancho acepta los commits, y se sabe al publicar, porque corre antes de enviar. ¿Lo corre el titular antes de ordenar la publicación? Comando: git push --dry-run origin HEAD; echo $?, esperado 0
- duda: FASE R, Decreto 315, artículo 11, letra a): el sitio dice «Vigente, versión del 3 de marzo de 2026» y muestra el requisito para dirigir que rigió hasta el 31 de diciembre de 2026. Lo mismo, en menor grado, el artículo 10: su ficha dice que las exigencias «todavía no se aplican» y el final de la letra a) se aplica desde hoy. La aclaración está solo en la ficha plegada. Instalé lo aprobado sin cambiarlo; no hay nada que revertir. ¿Se agrega un aviso a la vista en esos dos artículos antes de publicar?

8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| FE-01 | entorno | permiso_negado | FASE R | sin cita | La consola negó un bloque que incluía el ensayo git push --dry-run, y no corrió nada de él | El ensayo del envío, que no publica, debía poder correr sin una persona mirando | llamadas_extra 1 | no_aplica | otro | Un comando git push, aunque sea de ensayo, dentro de un encargo sin nadie que apruebe | Permitir en la consola el ensayo del envío, o dejarlo como paso del titular en los encargos que no publican |

9. **Notas para el revisor:** Abrir el Decreto 315 en los artículos 10 y 11 y decidir si el aviso de la ficha basta.; En el buscador, «se puede suspender al alumno mientras dura el…» (C10) sigue resuelta pero su respuesta baja del lugar 8 al 23.
10. **Estado de cierre:** Antes de publicar: git fetch y, si origin/main avanzó, unirlo; después git push --dry-run origin HEAD; echo $?, esperado 0.; Si se publica otro día que el 2027-01-01: cambiar por ese día la fecha de incorporación de D019, D021, D034, D037, D142, D143, D144, D149 y D176 en 50_documentacion/activa/50_lista_maestra_documentos.csv.; Publicar, cuando el titular lo ordene: git push origin main. Deja 768 direcciones nuevas que ya no se pueden cambiar.
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2027-01-01T20:55:42-03:00, fin 2027-01-01T21:08:49-03:00.

dato: mediciones 83, sin medir.R 0, con resultado 83
