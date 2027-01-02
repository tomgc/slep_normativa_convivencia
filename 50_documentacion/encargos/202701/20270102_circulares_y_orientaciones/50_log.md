---
expediente: 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones
repo: slep_normativa_convivencia
protocolo: "v1.18"
encargo_md5: "262955cedb3f56c35111fff4ca0d80d5"
origen: 50_documentacion/encargos/202701/20270101_leyes_bien_leidas
inicio: 2027-01-02T07:33:01-03:00
fin: 2027-01-02T07:54:56-03:00
hash_inicial: "f803375"
hash_final: "569d1c0"
auditoria_redaccion: {nivel: 3, puntaje: 6, rondas: 2, bloquea: 1, corregir: 28, menor: 24, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 9, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 2, reparados: 0}
invariantes: {pasa: 6, total: 6}
errores_por_origen: {ejecucion: 0, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 1, fases: [R]}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 22, espera_humana_min: 0, duracion_activa_min: 22, desvio_estimacion: 1.69}
push: "no"
---

# Log: Encargo autónomo dirigido por meta: las circulares y las orientaciones de las cuatro rutas

- **Meta:** que las cuatro rutas del piloto tengan en el sitio los documentos que les faltan y la circular sobre estudiantes embarazadas completa, cada uno con su tipo, su fuerza y quién lo emite, de modo que nadie tome una orientación por una obligación ni un punto reemplazado por uno que rige; sin perder una cita ya publicada, y listo para que el titular ordene publicarlo.
- **Repo y rama:** slep_normativa_convivencia main
- ENTORNO: la consola en la máquina con macOS del titular, en la raíz de `slep_normativa_convivencia`, rama `main`. Con red. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 12 a 19; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 6: C1, C2, C6 y C8); anexo al final
- MARCO: `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- PEDIDOS: P4 completo, salvo lo que depende de terceros (sección 7); B3 y D8 del traspaso v07; y de la sección 3 de la ruta, «Antes del encargo 5», el tercer punto
- Grafo: T1 → T2 → T3 → T4 → T5 → T6 → T7 → T8 → T9

## J. Juicio
- Meta y resultado: que las cuatro rutas del piloto tengan en el sitio los documentos que les faltan y la circular sobre estudiantes embarazadas completa, cada uno con su tipo, su fuerza y quién lo emite, de modo que nadie tome una orientación por una obligación ni un punto reemplazado por uno que rige; sin perder una cita ya publicada, y listo para que el titular ordene publicarlo. → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada; T4 completada; T5 completada; T6 completada; T7 completada; T8 completada; T9 completada
- Commits: 9 en f803375..569d1c0, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/2; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 6); rondas 2; BLOQUEA/CORREGIR/MENOR = 1/28/24; MENOR abiertos 0
- Invariantes: 6/6 PASA; FALLA: ninguno.
- Cifras críticas: intactas: el sitio construido de cero da los mismos datos byte a byte (0 / 0), 190 de 190 archivos iguales a los probados, 1836 de 1836 citas resuelven y 0 de las 1616 anteriores se perdieron; buscador 8 de 10, MRR 0.1869
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: FASE 0, El esfuerzo de la sesión es xhigh y no high: lo fijó el titular al abrirla.; T4, Desde T4 las pruebas de 50_pruebas.sh se corren por separado y a la vez, cada una con su medición, en vez de con ese guion, que las corre en fila: son las mismas, con el mismo criterio. Se hizo para que cada comando termine antes.
- Calidad del encargo: ninguno
- Dudas abiertas: ninguna
- Errores propios: ninguno
- Qué debe verificar el revisor por sí mismo: El aviso de la Circular 193, página 13, dice que el Decreto 67 derogó los Decretos 511, 112 y 83. Ese decreto no está en el repositorio y aquí no se pudo contrastar: conviene mirar su artículo segundo en Ley Chile.; Las transcripciones nuevas se contrastaron con la imagen solo en seis páginas, y ahí calzan. El resto lo revisa el equipo de convivencia: siguen como Transcripción sin revisar.
- No publicado / queda al usuario: Publicar, cuando el titular lo ordene. Primero: git fetch origin; si origin/main avanzó, unirlo antes y repetir las pruebas.; Antes de publicar, si el día no es el 2027-01-02: cambiar por ese día la fecha de incorporación de D059, D060, D076, D105, D106, D107, D120, D126, D128, D130, D133, D196 y D227 en la lista maestra, la observación de D105 y la fila de Últimos cambios de CLAUDE.md.; Al final: git push origin main. Deja publicadas 220 direcciones nuevas, que desde entonces ya no se pueden cambiar.
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 22 min (activa 22); compactaciones de contexto 1.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2027-01-02T07:33:01-03:00
dato: partida a3555d2
dato: encargo_md5 262955cedb3f56c35111fff4ca0d80d5
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
dato: La consola corre con esfuerzo xhigh, que el titular fijó al abrir la sesión; el encargo pide high. El modelo es el del encargo, y la versión de la consola, 2.1.358.
medir: `git branch --show-current; git diff --name-only a3555d2 HEAD -- $(grep -v '^#' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | sort -u) | wc -l | tr -d ' '`
esperado: main / 0
obtenido: main / 0
medir: `git status --porcelain --untracked-files=all | grep -v 50_log.md | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_0_entorno_esperado.txt 2>/dev/null | tail -1`
esperado: comparadas: 4 | difieren: 0
obtenido: comparadas: 4 | difieren: 0
medir: `Rscript -e 'cat(requireNamespace("chromote", quietly = TRUE) && file.exists(chromote::find_chrome()))' 2>/dev/null`
esperado: TRUE
obtenido: TRUE
medir: `for t in T3 T4 T5 T6 T7 T8; do Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_archivos.R --tarea=$t --comprobar 2>/dev/null; echo $?; done`
esperado: 0 / 0 / 0 / 0 / 0 / 0
obtenido: 0 / 0 / 0 / 0 / 0 / 0
medir: `Rscript -e 'cat(unname(tools::md5sum("40_salidas/intermedios/textos_por_cargar/orientacion_paec_desregulacion_2025.pdf")))' 2>/dev/null`
esperado: e107d00601868c54bfad2c1517181eae
obtenido: e107d00601868c54bfad2c1517181eae
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_lectura.R 2>/dev/null | tail -1`
esperado: lecturas: 12 | iguales: 12
obtenido: lecturas: 12 | iguales: 8
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?; bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_pruebas.sh`
esperado: 0 / 0 / anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1616 de 1616 | buscador: 8 de 10 | interfaz: 0
obtenido: 0 / 0 / anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1616 de 1616 | buscador: 8 de 10 | interfaz: 0
dato: H7: difieren cuatro lecturas de las doce, todas las que leen por celdas (circular_586_autismo, circular_707_no_discriminacion, orientacion_ley_21809 y orientacion_desregulacion_autismo). La lectura de corrido y la de palabra por palabra son iguales. Esta máquina lee con poppler 26.04.0 (pdftools 3.9.0, R 4.5.2); la copia de prueba y la publicación, con poppler 24.02. Es probable que el paso 2 de T4, T7 y T8 dé otro dato, y está previsto qué se hace.
medir: `Rscript tests/medir_buscador.R 2>/dev/null | grep '^MRR'`
esperado: MRR (sobre las 10): 0.1599
obtenido: MRR (sobre las 10): 0.1599
Estado: completada
Commits: f803375 docs(encargo): circulares y orientaciones de las cuatro rutas
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (9 mediciones, 1 con salida distinta de su esperado literal)
Alcance: 34 rutas en sus commits: 50_documentacion/andamios/registro_errores_sesion09.md, 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/50_encargo.md, 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_archivos.R, 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_archivos.txt, 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_auditoria.R, 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_deshacer.sh, 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_en_otro_orden.txt y 26 más; árbol limpio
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
dato: fin 2027-01-02T07:34:56-03:00

### FASE T1: los tipos, los avisos y el buscador
dato: inicio 2027-01-02T07:34:56-03:00
dato: partida f803375
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T1 2>/dev/null`
esperado: instalada: T1 | comparados: 43 | difieren: 0
obtenido: instalada: T1 | comparados: 43 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_pruebas.sh`
esperado: anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1616 de 1616 | buscador: 8 de 10 | interfaz: 0
obtenido: anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1616 de 1616 | buscador: 8 de 10 | interfaz: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null | grep -o 'mismo PDF.*'; Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_auditoria.R 2>/dev/null | tail -1`
esperado: mismo PDF: 34 | mismo texto: 34 / textos de artículo o página: 1564 | iguales a los de los datos: 1564
obtenido: mismo PDF: 34 | mismo texto: 34 / textos de artículo o página: 1564 | iguales a los de los datos: 1564
medir: `Rscript tests/medir_buscador.R 2>/dev/null | grep '^MRR'`
esperado: MRR (sobre las 10): 0.2668
obtenido: MRR (sobre las 10): 0.2668
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T1 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
Estado: completada
Commits: 22c7f4f feat(sitio): tipos que orientan, avisos en las transcripciones y lo que rige primero
Cambios sustantivos: Dos tipos nuevos que orientan y no obligan, con quién los escribe y su aviso; una página transcrita muestra los avisos de sus páginas; y en el buscador lo que dejó de regir va al final. No entra ningún documento.
Verificación: los tripletes de arriba (6 mediciones)
Alcance: 43 rutas en sus commits: 10_utils/10_configuracion.R, 10_utils/10_curaduria.R, 30_procesamiento/32_segmentar_articulos.R, 30_procesamiento/34_generar_paginas.R, 30_procesamiento/34_plantillas_sitio/busqueda.html, 40_salidas/datos/catalogo.json, 40_salidas/datos/normas/circular_193_estudiantes_embarazadas.json, 40_salidas/datos/normas/circular_586_tea.json y 35 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las diez pruebas pasaron (1616 citas, buscador 8 de 10, interfaz 0), el texto de las 34 normas sigue igual y el MRR subió de 0,1599 a 0,2668.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:36:32-03:00

### FASE T2: lo que cambió a otra norma
dato: inicio 2027-01-02T07:36:32-03:00
dato: partida 22c7f4f
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T2 2>/dev/null`
esperado: instalada: T2 | comparados: 20 | difieren: 0
obtenido: instalada: T2 | comparados: 20 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_pruebas.sh`
esperado: anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1616 de 1616 | buscador: 8 de 10 | interfaz: 0
obtenido: anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1616 de 1616 | buscador: 8 de 10 | interfaz: 0
medir: `for p in 'Lo que rige hoy se lee en ella: <a ' 'Es el <a [^>]*>[^<]*</a>, del que aquí hay solo una selección[.] Lo que rige hoy se lee en Ley Chile[.]<' 'Es (la|el) [^<]*, que no está aquí[.] Pudo cambiar o dejar de regir después[.]<'; do grep -hoE "Este artículo cambió otra norma[.] $p" 40_salidas/sitio/*.html | wc -l | tr -d ' '; done`
esperado: 14 / 1 / 33
obtenido: 14 / 1 / 33
medir: `grep -o 'En un Servicio Local, [^<]*' 40_salidas/sitio/dto_24_consejos_escolares.html`
esperado: En un Servicio Local, el Consejo resuelve en dos materias. / En un Servicio Local, las letras d) y e) las resuelve el Consejo.
obtenido: En un Servicio Local, el Consejo resuelve en dos materias. / En un Servicio Local, las letras d) y e) las resuelve el Consejo.
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T2 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
Estado: completada
Commits: 7faee93 feat(avisos): cada articulo que cambio otra norma lo dice, y dos avisos en el decreto 24
Cambios sustantivos: Cada artículo que cambió otra norma lo dice, con la línea que calcula el programa: 14 llevan a la otra, 1 manda a Ley Chile y 33 advierten que no está aquí. Y dos avisos en el Decreto 24 sobre los Servicios Locales.
Verificación: los tripletes de arriba (6 mediciones)
Alcance: 20 rutas en sus commits: 10_utils/10_atribucion.R, 10_utils/10_citas.R, 20_insumos/curaduria/metadatos_curados.json, 30_procesamiento/34_generar_paginas.R, 40_salidas/datos/normas/dto_24_consejos_escolares.json, 40_salidas/datos/normas/ley_19968_tribunales_familia.json, 40_salidas/datos/normas/ley_19979_jornada_escolar_completa.json, 40_salidas/datos/normas/ley_20370_general_educacion.json y 12 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las diez pruebas pasaron (1616 citas, buscador 8 de 10, interfaz 0).
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:37:39-03:00

### FASE T3: las Resoluciones 852 y 808 y el Dictamen 75
dato: inicio 2027-01-02T07:37:39-03:00
dato: partida 7faee93
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T3 2>/dev/null`
esperado: instalada: T3 | comparados: 57 | difieren: 0
obtenido: instalada: T3 | comparados: 57 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_pruebas.sh`
esperado: anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1665 de 1665 | buscador: 8 de 10 | interfaz: 0
obtenido: anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1665 de 1665 | buscador: 8 de 10 | interfaz: 0
medir: `grep -c '<strong>Hay plazo hasta el 1 de abril de 2027[.]</strong>' 40_salidas/sitio/rex_852_reglamentos_internos.html`
esperado: 1
obtenido: 1
medir: `grep -c 'La dejó sin efecto la <a href="rex_852_reglamentos_internos.html">Resolución Exenta 852</a>' 40_salidas/sitio/rex_482_reglamentos_b.html`
esperado: 1
obtenido: 1
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null`
esperado: digitales: 0 | secciones: 0 | seguidos: 0 | en otro orden: 0 | ajenos: 0 | letras de más o de menos: 0 | notas: 0 | en su sección: 0 || transcritos: 3 | páginas: 46 | distintas: 0 || mismo PDF: 34 | mismo texto: 34
obtenido: digitales: 0 | secciones: 0 | seguidos: 0 | en otro orden: 0 | ajenos: 0 | letras de más o de menos: 0 | notas: 0 | en su sección: 0 || transcritos: 3 | páginas: 46 | distintas: 0 || mismo PDF: 34 | mismo texto: 34
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T3 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
Estado: completada
Commits: 192d464 feat(corpus): resoluciones 852 y 808 y dictamen 75
Cambios sustantivos: Entran transcritos las Resoluciones Exentas 852 y 808 y el Dictamen 75, sin revisar y con su aviso. El de la 482 enlaza a la 852, y cambia lo que se acepta en C01, C05 y C07 de la evaluación.
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 57 rutas en sus commits: 10_utils/10_curaduria.R, 20_insumos/curaduria/metadatos_curados.json, 20_insumos/normativa/dictamen_075_situacion_economica.pdf, 20_insumos/normativa/rex_808_revision_mochilas.pdf, 20_insumos/normativa/rex_852_reglamentos_internos.pdf, 20_insumos/ocr/manifiesto_ocr.json, 20_insumos/ocr/rex_808_revision_mochilas/pagina_001.txt, 20_insumos/ocr/rex_808_revision_mochilas/pagina_002.txt y 49 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las diez pruebas pasaron (1665 citas, buscador 8 de 10, interfaz 0), y 46 páginas son iguales a su transcripción.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:39:04-03:00

### FASE T4: las Circulares 586 y 707
dato: inicio 2027-01-02T07:39:10-03:00
dato: partida 192d464
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T4 2>/dev/null`
esperado: instalada: T4 | comparados: 58 | difieren: 0
obtenido: instalada: T4 | comparados: 58 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript tests/inventario_anclas.R 2>&1 | sed -nE 's/^publicadas_que_resuelven: (.*)$/\1/p' | tail -1`
esperado: 1734 de 1734
obtenido: 1734 de 1734
medir: `Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1 | sed -nE 's/^.* (sin contradicciones).*$/\1/p' | tail -1`
esperado: sin contradicciones
obtenido: sin contradicciones
medir: `Rscript tests/probar_anclas.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_curaduria.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_servicio_local.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_atribucion.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/medir_interfaz.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_encabezados.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_modificaciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_secciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null`
esperado: digitales: 2 | secciones: 67 | seguidos: 62 | en otro orden: 5 | ajenos: 0 | letras de más o de menos: 0 | notas: 191 | en su sección: 191 || transcritos: 3 | páginas: 46 | distintas: 0 || mismo PDF: 34 | mismo texto: 34
obtenido: digitales: 2 | secciones: 67 | seguidos: 62 | en otro orden: 5 | ajenos: 0 | letras de más o de menos: 0 | notas: 191 | en su sección: 191 || transcritos: 3 | páginas: 46 | distintas: 0 || mismo PDF: 34 | mismo texto: 34
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T4 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript tests/medir_buscador.R 2>&1 | sed -nE 's/^resueltas: (.*)$/\1/p' | tail -1`
esperado: 8 de 10
obtenido: 8 de 10
dato: El pipeline da aquí los mismos datos que la tarea trajo, aunque la lectura por celdas de H7 salga distinta: la diferencia está en los espacios o el orden de las líneas de esa lectura, y no llega al texto publicado.
Estado: completada
Commits: 43184dc feat(corpus): circulares 586 y 707, leidas por secciones
Cambios sustantivos: Entran las Circulares 586 y 707, digitales, cortadas por las secciones que declara la curaduría, con cada nota al final de la sección que la llama. La lámina de la 586 lleva ahora a la completa.
Verificación: los tripletes de arriba (15 mediciones)
Alcance: 58 rutas en sus commits: .github/workflows/publicar.yml, 10_utils/10_citas.R, 10_utils/10_curaduria.R, 10_utils/10_secciones.R, 20_insumos/curaduria/metadatos_curados.json, 20_insumos/curaduria/secciones_documentos.json, 20_insumos/normativa/circular_586_autismo.pdf, 20_insumos/normativa/circular_707_no_discriminacion.pdf y 50 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las once pruebas pasaron (1734 citas, buscador 8 de 10, interfaz 0), y las 67 secciones y 191 notas calzan con sus PDF.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:40:58-03:00

### FASE T5: la Resolución 860 y las dos que la cambiaron
dato: inicio 2027-01-02T07:40:59-03:00
dato: partida 43184dc
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T5 2>/dev/null`
esperado: instalada: T5 | comparados: 98 | difieren: 0
obtenido: instalada: T5 | comparados: 98 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript tests/inventario_anclas.R 2>&1 | sed -nE 's/^publicadas_que_resuelven: (.*)$/\1/p' | tail -1`
esperado: 1778 de 1778
obtenido: 1778 de 1778
medir: `Rscript tests/probar_secciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_servicio_local.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1 | sed -nE 's/^.* (sin contradicciones).*$/\1/p' | tail -1`
esperado: sin contradicciones
obtenido: sin contradicciones
medir: `Rscript tests/medir_interfaz.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_anclas.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_modificaciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_atribucion.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_curaduria.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_encabezados.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/medir_buscador.R 2>&1 | sed -nE 's/^resueltas: (.*)$/\1/p' | tail -1`
esperado: 8 de 10
obtenido: 8 de 10
medir: `grep -oE 'id="ocr-pagina-0[0-9]*"|Cita una circular que ya no rige|Aquí falta el punto 2.2|El cargo del punto 8.2|El plan del punto 8.4|El punto ii cambió|El resuelvo 2 dejó de valer' 40_salidas/sitio/rex_860_reglamentos_parvularia.html | grep -B1 '^[CAE]' | grep -v '^--' | tr '\n' ' ' | sed 's/ $//'`
esperado: id="ocr-pagina-002" Cita una circular que ya no rige id="ocr-pagina-009" Cita una circular que ya no rige id="ocr-pagina-010" Aquí falta el punto 2.2 id="ocr-pagina-016" El cargo del punto 8.2 id="ocr-pagina-017" El plan del punto 8.4 id="ocr-pagina-025" El punto ii cambió id="ocr-pagina-027" El resuelvo 2 dejó de valer
obtenido: id="ocr-pagina-002" Cita una circular que ya no rige id="ocr-pagina-009" Cita una circular que ya no rige id="ocr-pagina-010" Aquí falta el punto 2.2 id="ocr-pagina-016" El cargo del punto 8.2 id="ocr-pagina-017" El plan del punto 8.4 id="ocr-pagina-025" El punto ii cambió id="ocr-pagina-027" El resuelvo 2 dejó de valer
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T5 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null`
esperado: digitales: 2 | secciones: 67 | seguidos: 62 | en otro orden: 5 | ajenos: 0 | letras de más o de menos: 0 | notas: 191 | en su sección: 191 || transcritos: 6 | páginas: 87 | distintas: 0 || mismo PDF: 34 | mismo texto: 34
obtenido: digitales: 2 | secciones: 67 | seguidos: 62 | en otro orden: 5 | ajenos: 0 | letras de más o de menos: 0 | notas: 191 | en su sección: 191 || transcritos: 6 | páginas: 87 | distintas: 0 || mismo PDF: 34 | mismo texto: 34
Estado: completada
Commits: c518959 feat(corpus): resolucion 860 con sus dos cambios, 594 y 651
Cambios sustantivos: Entra transcrita la Resolución Exenta 860, con un aviso en cada página que cambió o que se apoya en una circular que ya no rige, y las dos que la cambiaron, 594 y 651. Sus páginas se citan por el número que llevan impreso.
Verificación: los tripletes de arriba (16 mediciones)
Alcance: 98 rutas en sus commits: 10_utils/10_curaduria.R, 20_insumos/curaduria/metadatos_curados.json, 20_insumos/normativa/rex_594_salidas_pedagogicas_parvularia.pdf, 20_insumos/normativa/rex_651_baja_matricula_parvularia.pdf, 20_insumos/normativa/rex_860_reglamentos_parvularia.pdf, 20_insumos/ocr/manifiesto_ocr.json, 20_insumos/ocr/rex_594_salidas_pedagogicas_parvularia/pagina_001.txt, 20_insumos/ocr/rex_594_salidas_pedagogicas_parvularia/pagina_002.txt y 90 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las once pruebas pasaron (1778 citas, buscador 8 de 10, interfaz 0), y 87 páginas son iguales a su transcripción.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:41:57-03:00

### FASE T6: la Circular 193 completa
dato: inicio 2027-01-02T07:42:06-03:00
dato: partida c518959
dato: Corrección a una nota de T4: en qué difiere la lectura por celdas de H7 no se midió, porque de la otra biblioteca solo hay la huella. Lo medido es que el pipeline da aquí los mismos datos, byte a byte, que trajo la tarea.
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T6 2>/dev/null`
esperado: instalada: T6 | comparados: 30 | difieren: 0
obtenido: instalada: T6 | comparados: 30 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript tests/probar_anclas.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_servicio_local.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_atribucion.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_curaduria.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1 | sed -nE 's/^.* (sin contradicciones).*$/\1/p' | tail -1`
esperado: sin contradicciones
obtenido: sin contradicciones
medir: `Rscript tests/inventario_anclas.R 2>&1 | sed -nE 's/^publicadas_que_resuelven: (.*)$/\1/p' | tail -1`
esperado: 1780 de 1780
obtenido: 1780 de 1780
medir: `Rscript tests/medir_interfaz.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_encabezados.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_secciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_modificaciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T6 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null | grep -o 'transcritos: [0-9]* . páginas: [0-9]* . distintas: [0-9]*'`
esperado: transcritos: 7 | páginas: 105 | distintas: 0
obtenido: transcritos: 7 | páginas: 105 | distintas: 0
medir: `Rscript tests/medir_buscador.R 2>&1 | sed -nE 's/^resueltas: (.*)$/\1/p' | tail -1`
esperado: 8 de 10
obtenido: 8 de 10
Estado: completada
Commits: a0e6dad feat(corpus): circular 193 completa, sin mover sus citas
Cambios sustantivos: La Circular 193 pasa de 16 a 18 páginas: suma la resolución que la aprueba. Sus 16 páginas conservan su texto y su dirección, porque se citan por el número que llevan impreso.
Verificación: los tripletes de arriba (15 mediciones)
Alcance: 30 rutas en sus commits: 20_insumos/curaduria/metadatos_curados.json, 20_insumos/normativa/circular_193_estudiantes_embarazadas.pdf, 20_insumos/ocr/circular_193_estudiantes_embarazadas/pagina_001.txt, 20_insumos/ocr/circular_193_estudiantes_embarazadas/pagina_002.txt, 20_insumos/ocr/circular_193_estudiantes_embarazadas/pagina_003.txt, 20_insumos/ocr/circular_193_estudiantes_embarazadas/pagina_004.txt, 20_insumos/ocr/circular_193_estudiantes_embarazadas/pagina_005.txt, 20_insumos/ocr/circular_193_estudiantes_embarazadas/pagina_006.txt y 22 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las once pruebas pasaron (1780 citas, buscador 8 de 10, interfaz 0), y las 16 páginas que ya estaban dicen lo mismo en la misma dirección.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:43:10-03:00

### FASE T7: las orientaciones de la Ley 21.809 y las fichas de JUNJI
dato: inicio 2027-01-02T07:43:10-03:00
dato: partida a0e6dad
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T7 2>/dev/null`
esperado: instalada: T7 | comparados: 59 | difieren: 0
obtenido: instalada: T7 | comparados: 59 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript tests/medir_interfaz.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_curaduria.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_modificaciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_encabezados.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/inventario_anclas.R 2>&1 | sed -nE 's/^publicadas_que_resuelven: (.*)$/\1/p' | tail -1`
esperado: 1801 de 1801
obtenido: 1801 de 1801
medir: `Rscript tests/probar_atribucion.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_secciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1 | sed -nE 's/^.* (sin contradicciones).*$/\1/p' | tail -1`
esperado: sin contradicciones
obtenido: sin contradicciones
medir: `Rscript tests/probar_anclas.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_servicio_local.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `grep -lE '<strong>No es una norma[.]</strong>' 40_salidas/sitio/orientacion_*.html 40_salidas/sitio/protocolo_*.html | wc -l | tr -d ' '`
esperado: 3
obtenido: 3
medir: `Rscript tests/medir_buscador.R 2>&1 | sed -nE 's/^resueltas: (.*)$/\1/p' | tail -1`
esperado: 8 de 10
obtenido: 8 de 10
medir: `git diff --cached --name-only | grep -i junji`
esperado: 40_salidas/datos/normas/protocolo_junji_maltrato_infantil.json / 40_salidas/datos/normas/protocolo_junji_vulneracion_derechos.json
obtenido: 40_salidas/datos/normas/protocolo_junji_maltrato_infantil.json / 40_salidas/datos/normas/protocolo_junji_vulneracion_derechos.json
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T7 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null`
esperado: digitales: 3 | secciones: 83 | seguidos: 77 | en otro orden: 6 | ajenos: 0 | letras de más o de menos: 0 | notas: 200 | en su sección: 200 || transcritos: 7 | páginas: 105 | distintas: 0 || mismo PDF: 33 | mismo texto: 33
obtenido: digitales: 3 | secciones: 83 | seguidos: 77 | en otro orden: 6 | ajenos: 0 | letras de más o de menos: 0 | notas: 200 | en su sección: 200 || transcritos: 7 | páginas: 105 | distintas: 0 || mismo PDF: 33 | mismo texto: 33
Estado: completada
Commits: b66aed9 feat(corpus): orientaciones de la ley 21.809 y fichas de los protocolos de junji
Cambios sustantivos: Entran las orientaciones del Ministerio sobre la Ley 21.809, leídas por secciones, y los dos protocolos de JUNJI solo con su ficha y su índice, porque piden permiso escrito para reproducirlos. Los tres dicen «No es una norma».
Verificación: los tripletes de arriba (17 mediciones)
Alcance: 59 rutas en sus commits: 10_utils/10_configuracion.R, 10_utils/10_curaduria.R, 20_insumos/curaduria/metadatos_curados.json, 20_insumos/curaduria/secciones_documentos.json, 20_insumos/normativa/orientacion_ley_21809.pdf, 30_procesamiento/32_segmentar_articulos.R, 30_procesamiento/34_generar_paginas.R, 40_salidas/datos/anclas_publicadas.json y 51 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las once pruebas pasaron (1801 citas, buscador 8 de 10, interfaz 0), y de los protocolos entraron solo dos archivos de datos.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:45:09-03:00

### FASE T8: los lineamientos sobre desregulación
dato: inicio 2027-01-02T07:45:09-03:00
dato: partida b66aed9
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T8 2>/dev/null`
esperado: instalada: T8 | comparados: 10 | difieren: 0
obtenido: instalada: T8 | comparados: 10 | difieren: 0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `Rscript tests/medir_interfaz.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/inventario_anclas.R 2>&1 | sed -nE 's/^publicadas_que_resuelven: (.*)$/\1/p' | tail -1`
esperado: 1836 de 1836
obtenido: 1836 de 1836
medir: `Rscript tests/probar_anclas.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_encabezados.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_atribucion.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1 | sed -nE 's/^.* (sin contradicciones).*$/\1/p' | tail -1`
esperado: sin contradicciones
obtenido: sin contradicciones
medir: `Rscript tests/probar_servicio_local.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_modificaciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_secciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_curaduria.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_auditoria.R 2>/dev/null | grep JUNJI`
esperado: archivos de los protocolos de JUNJI: 0 | letras en sus fichas: 520 y 520 | letras en las páginas en blanco: 0
obtenido: archivos de los protocolos de JUNJI: 0 | letras en sus fichas: 520 y 520 | letras en las páginas en blanco: 0
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T8 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
medir: `Rscript tests/medir_buscador.R 2>&1 | sed -nE 's/^resueltas: (.*)$/\1/p' | tail -1`
esperado: 8 de 10
obtenido: 8 de 10
medir: `Rscript -e 'p <- pdftools::pdf_text("40_salidas/intermedios/textos_por_cargar/orientacion_paec_desregulacion_2025.pdf"); cat(nchar(gsub("[[:space:]]", "", paste(p[c(2:4, 51:62)], collapse = ""))) > 10000)' 2>/dev/null`
esperado: TRUE
obtenido: TRUE
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null`
esperado: digitales: 4 | secciones: 117 | seguidos: 111 | en otro orden: 6 | ajenos: 0 | letras de más o de menos: 0 | notas: 211 | en su sección: 211 || transcritos: 7 | páginas: 105 | distintas: 0 || mismo PDF: 33 | mismo texto: 33
obtenido: digitales: 4 | secciones: 117 | seguidos: 111 | en otro orden: 6 | ajenos: 0 | letras de más o de menos: 0 | notas: 211 | en su sección: 211 || transcritos: 7 | páginas: 105 | distintas: 0 || mismo PDF: 33 | mismo texto: 33
dato: Comprobación propia, además del 🔒 6, sobre el PDF de los lineamientos antes de commitearlo: las 15 páginas en blanco no tienen letras ni imagen (se dibujaron y salen blancas), el archivo tiene una sola versión guardada, ningún objeto suelto de los 342, y no trae metadatos ni rutas de la máquina. El oficial sí trae 30 objetos sueltos.
Estado: completada
Commits: 18b2c13 feat(corpus): lineamientos sobre desregulacion emocional
Cambios sustantivos: Entran los lineamientos del Ministerio sobre desregulación emocional, con «No es una norma». La copia del repositorio trae en blanco los créditos, el índice, el anexo y la bibliografía, y la ficha enlaza al documento oficial.
Verificación: los tripletes de arriba (17 mediciones)
Alcance: 10 rutas en sus commits: 20_insumos/curaduria/metadatos_curados.json, 20_insumos/curaduria/secciones_documentos.json, 20_insumos/normativa/orientacion_desregulacion_autismo.pdf, 30_procesamiento/34_generar_paginas.R, 40_salidas/datos/anclas_publicadas.json, 40_salidas/datos/catalogo.json, 40_salidas/datos/manifiesto_corpus.json, 40_salidas/datos/normas/orientacion_desregulacion_autismo.json y 2 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Las once pruebas pasaron (1836 citas, buscador 8 de 10, interfaz 0), y las páginas en blanco no traen ni una letra.
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:47:07-03:00

### FASE T9: la documentación
dato: inicio 2027-01-02T07:47:07-03:00
dato: partida 18b2c13
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_instalar.sh T9 2>/dev/null`
esperado: instalada: T9 | comparados: 9 | difieren: 0
obtenido: instalada: T9 | comparados: 9 | difieren: 0
medir: `Rscript tests/medir_interfaz.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/revisar_lista_maestra.R --sin-vista 2>&1 | sed -nE 's/^.* (sin contradicciones).*$/\1/p' | tail -1`
esperado: sin contradicciones
obtenido: sin contradicciones
medir: `Rscript tests/probar_atribucion.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_secciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_anclas.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_encabezados.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_servicio_local.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_modificaciones.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/probar_curaduria.R 2>&1 | sed -nE 's/^fallas: (.*)$/\1/p' | tail -1`
esperado: 0
obtenido: 0
medir: `Rscript tests/inventario_anclas.R 2>&1 | sed -nE 's/^publicadas_que_resuelven: (.*)$/\1/p' | tail -1`
esperado: 1836 de 1836
obtenido: 1836 de 1836
medir: `Rscript tests/medir_buscador.R 2>&1 | sed -nE 's/^resueltas: (.*)$/\1/p' | tail -1`
esperado: 8 de 10
obtenido: 8 de 10
medir: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T9 |' 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`
esperado: 0
obtenido: 0
dato: Los conteos que escribe la documentación se contrastaron con el repositorio: 44 PDF en la carpeta de la normativa y 46 normas en los datos.
Estado: completada
Commits: 569d1c0 docs(circulares): reglas, decisiones y ruta al dia
Cambios sustantivos: Quedan al día el contrato, el README, la ruta, las dos decisiones, las reglas de la biblioteca y la tabla de los PDF, y se corrige una afirmación sobre el Consejo Escolar.
Verificación: los tripletes de arriba (13 mediciones)
Alcance: 9 rutas en sus commits: 20_insumos/normativa/README.md, 50_documentacion/activa/50_biblioteca_documentos.md, 50_documentacion/activa/50_ruta_desarrollo.md, 50_documentacion/activa/decisiones/20270101_decision_circulares_orientaciones.md, 50_documentacion/activa/decisiones/20270101_decision_leyes_al_dia.md, 50_documentacion/andamios/20270101_brief_circulares_protocolos_v1.md, 50_documentacion/andamios/20270101_verificacion_normativa_v1.md, CLAUDE.md y 1 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: Sin cambios de código; las once pruebas pasaron igual (1836 citas, buscador 8 de 10, interfaz 0).
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-02T07:47:41-03:00

### FASE R: auditoría y reparación
dato: inicio 2027-01-02T07:47:41-03:00
dato: partida 569d1c0
medir: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`
esperado: 0 / 0
obtenido: 0 / 0
medir: `git diff a3555d2 HEAD | grep -a '^+' | grep -caF "$HOME"`
esperado: 0
obtenido: 0
medir: `git ls-files | grep -cE '[.]css$'`
esperado: 2
obtenido: 2
medir: `git diff --name-only a3555d2 HEAD -- 20_insumos | grep -vxFf <(cut -d'|' -f2 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_md5_por_tarea.txt | tr -d ' ') | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `git ls-files | grep -ciE '[.](otf|ttf|woff2?)$'`
esperado: 0
obtenido: 0
medir: `git diff --name-only a3555d2 HEAD -- 20_insumos | wc -l | tr -d ' '`
esperado: 110
obtenido: 110
medir: `printf '+%s\n' "$HOME" | grep -cF "$HOME"`
esperado: 1
obtenido: 1
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_gancho.sh`
esperado: gancho: 0
obtenido: gancho: 0
medir: `bash 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_gancho.sh --plantar`
esperado: gancho: 1
obtenido: gancho: 1
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fotos.R 40_salidas/intermedios/fotos_s09 2>/dev/null | tail -1`
esperado: imágenes: 36 | sin encontrar: 0
obtenido: imágenes: 36 | sin encontrar: 0
medir: `ls 40_salidas/sitio | grep -c '^tema-'`
esperado: 17
obtenido: 17
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 --plantar 2>/dev/null | tail -1 | grep -oE '(ajenos|menos|distintas|mismo texto): [0-9]+' | tr '\n' ' ' | sed 's/ $//'`
esperado: ajenos: 2 menos: 2 distintas: 1 mismo texto: 32
obtenido: ajenos: 2 menos: 2 distintas: 1 mismo texto: 32
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_auditoria.R 2>/dev/null | grep JUNJI`
esperado: archivos de los protocolos de JUNJI: 0 | letras en sus fichas: 520 y 520 | letras en las páginas en blanco: 0
obtenido: archivos de los protocolos de JUNJI: 0 | letras en sus fichas: 520 y 520 | letras en las páginas en blanco: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null`
esperado: digitales: 4 | secciones: 117 | seguidos: 111 | en otro orden: 6 | ajenos: 0 | letras de más o de menos: 0 | notas: 211 | en su sección: 211 || transcritos: 7 | páginas: 105 | distintas: 0 || mismo PDF: 33 | mismo texto: 33
obtenido: digitales: 4 | secciones: 117 | seguidos: 111 | en otro orden: 6 | ajenos: 0 | letras de más o de menos: 0 | notas: 211 | en su sección: 211 || transcritos: 7 | páginas: 105 | distintas: 0 || mismo PDF: 33 | mismo texto: 33
medir: `ls 40_salidas/sitio | grep -c '^pieza'`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_auditoria.R --plantar 2>/dev/null | head -1`
esperado: direcciones publicadas antes: 1616 | perdidas: 1
obtenido: direcciones publicadas antes: 1616 | perdidas: 1
medir: `Rscript tests/inventario_anclas.R 2>/dev/null | grep '^publicadas'`
esperado: publicadas_que_resuelven: 1836 de 1836
obtenido: publicadas_que_resuelven: 1836 de 1836
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_verificar.R --tarea=final 2>/dev/null | tail -1`
esperado: comparados: 190 | difieren: 0
obtenido: comparados: 190 | difieren: 0
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_auditoria.R 2>/dev/null | head -1`
esperado: direcciones publicadas antes: 1616 | perdidas: 0
obtenido: direcciones publicadas antes: 1616 | perdidas: 0
medir: `Rscript tests/medir_buscador.R --minimo 8 2>/dev/null | grep '^MRR'`
esperado: MRR (sobre las 10): 0.1869
obtenido: MRR (sobre las 10): 0.1869
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_auditoria.R 2>/dev/null`
esperado: direcciones publicadas antes: 1616 | perdidas: 0 / enlaces internos: 3994 | rotos: 0 / páginas de tema: 17 | con todos sus documentos: 17 / normas: 42 | orientan: 4 | dicen «No es una norma» y quién las publica: 4 | normas que lo dicen: 0 / avisos de un artículo o una página: 33 | a la vista en su lugar: 33 / artículos que cambiaron otra norma: 48 | con enlace: 15 | leyes: 11 / archivos de los protocolos de JUNJI: 0 | letras en sus fichas: 520 y 520 | letras en las páginas en blanco: 0 / transcripciones sin revisar: 11 | que lo dicen en todas sus páginas: 11 / textos de artículo o página: 1772 | iguales a los de los datos: 1772
obtenido: direcciones publicadas antes: 1616 | perdidas: 0 / enlaces internos: 3994 | rotos: 0 / páginas de tema: 17 | con todos sus documentos: 17 / normas: 42 | orientan: 4 | dicen «No es una norma» y quién las publica: 4 | normas que lo dicen: 0 / avisos de un artículo o una página: 33 | a la vista en su lugar: 33 / artículos que cambiaron otra norma: 48 | con enlace: 15 | leyes: 11 / archivos de los protocolos de JUNJI: 0 | letras en sus fichas: 520 y 520 | letras en las páginas en blanco: 0 / transcripciones sin revisar: 11 | que lo dicen en todas sus páginas: 11 / textos de artículo o página: 1772 | iguales a los de los datos: 1772
medir: `Rscript --no-init-file 50_documentacion/encargos/202701/20270102_circulares_y_orientaciones/anexos/50_auditoria.R --plantar 2>/dev/null | grep -oE '(perdidas|rotos|con todos sus documentos|quién las publica|a la vista en su lugar|cambiaron otra norma|iguales a los de los datos): [0-9]+' | tr '\n' ' ' | sed 's/ $//'`
esperado: perdidas: 1 rotos: 2 con todos sus documentos: 16 quién las publica: 3 a la vista en su lugar: 32 cambiaron otra norma: 47 iguales a los de los datos: 1771
obtenido: perdidas: 1 rotos: 2 con todos sus documentos: 16 quién las publica: 3 a la vista en su lugar: 32 cambiaron otra norma: 47 iguales a los de los datos: 1771
medir: `Rscript -e 'p <- pdftools::pdf_text("40_salidas/intermedios/textos_por_cargar/orientacion_paec_desregulacion_2025.pdf"); cat(nchar(gsub("[[:space:]]", "", paste(p[c(2:4, 51:62)], collapse = ""))) > 10000)' 2>/dev/null`
esperado: TRUE
obtenido: TRUE

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | Los archivos de las nueve tareas quedaron como se probaron | 50_verificar.R --tarea=final | comparados 190, difieren 0 | comparados 190, difieren 0 | ninguna | ninguna | 569d1c0 | git diff --name-only f803375..HEAD da las mismas 190 rutas |
| R-02 | El sitio de cero no cambia ningún dato versionado | run_all completo y git diff | 0 / 0 | 0 / 0 | ninguna | ninguna | 569d1c0 | las once pruebas pasaron sobre este mismo commit en T9 |
| R-03 | Las cifras del sitio son las declaradas | 50_auditoria.R sobre el HTML construido de cero | las nueve líneas del encargo | las nueve iguales | ninguna | ninguna | 569d1c0 | con casos plantados los ve todos: 1 perdida, 2 rotos, 16 de 17, 3 de 4, 32 de 33, 47 de 48 y 1771 de 1772 |
| R-04 | Entran 220 direcciones y ninguna se pierde ni cambia de nombre | código propio en R, la lista de a3555d2 contra la de HEAD | 0 perdidas | 1616 antes, 1836 ahora, 0 perdidas, 12 páginas nuevas y 0 rótulos antiguos cambiados | ninguna | ninguna | 569d1c0 | inventario_anclas.R, 1836 de 1836 |
| R-05 | El texto digital es el del PDF | código propio en R, cada palabra de los cuatro documentos contra pdf_text | ninguna palabra que el PDF no traiga | sobran 30 por forma, no por contenido: en la 707, 16 son la misma palabra con la tilde escrita de otra manera y 4 son de direcciones web con guion; las otras 10 están en las letras corridas del PDF | ninguna | ninguna | 569d1c0 | 50_fiel_al_pdf.R, 0 ajenos y 0 letras de más o de menos |
| R-06 | Los avisos de plazo, reemplazo y derogación dicen lo que dice el documento | mirada de seis páginas dibujadas del PDF: la 852 en 18 y 25, la 860 en 27, la 651 en 4, la 594 en 3 y la 193 en 13 | el hecho del aviso está en la página que cita | está en las seis | ninguna | ninguna | 569d1c0 | las mismas frases en la transcripción, con grep |
| R-07 | La lista maestra cambia solo en lo que entra, y nadie marcó una aprobación | código propio en R, celda por celda | mismas filas y 0 aprobaciones nuevas | 280 filas antes y ahora, en el mismo orden, 15 cambiadas, 0 aprobaciones nuevas y 13 con fecha de incorporación 2027-01-02 | ninguna | ninguna | 569d1c0 | revisar_lista_maestra.R, sin contradicciones |
| R-08 | De lo que ya estaba, la curaduría cambia solo en seis normas | código propio en R, campo por campo | cambios que el encargo explica | la 193, la lámina de la 586, la 812, la 482, el Dictamen 78 y el Decreto 24 | ninguna | ninguna | 569d1c0 | lectura de los parches T2 a T6 |
| R-09 | Las 36 imágenes se ven bien | mirada de las 36 | aviso antes de su texto y completo, nada apretado ni cortado, lo que orienta no se confunde con una norma | las 36 calzan | ninguna | ninguna | 569d1c0 | medir_interfaz.R, 0 fallas en T9 |
| R-10 | Nada personal entra al repositorio | código propio en R sobre los trece textos que entran o cambian, y lectura de los nombres propios de esos trece | 0 RUT, 0 correos, 0 teléfonos y solo nombres públicos | 0, 0 y 0; los nombres son de autores citados, de fallos y de quienes firman los actos | ninguna | ninguna | 569d1c0 | el gancho del envío, 0, y 1 con un archivo de datos plantado |
| R-11 | Nada sale del alcance y ningún commit lleva la firma de una herramienta | git diff, git status y git log contra la tabla de md5 | 0 fuera | 190 rutas, 0 fuera; el commit del encargo suma el registro de errores de la sesión, que el encargo pide; 0 firmas en los diez commits | ninguna | ninguna | 569d1c0 | sin el filtro cuenta 190 |
| R-12 | La documentación cuenta bien los PDF sin capa de texto | código propio en R, letras por PDF | nueve | nueve, los mismos que nombra | ninguna | ninguna | 569d1c0 | la página Acerca de dice 9 escaneos |
| R-13 | El buscador queda como se declaró | medir_buscador.R --minimo 8 | MRR 0.1869 | 0.1869, con 8 de 10 | ninguna | ninguna | 569d1c0 | la prueba del buscador en T9, 8 de 10 |
| R-14 | La lectura de los PDF es la misma que en la copia de prueba | 50_lectura.R en la FASE 0 | 12 de 12 | 8 de 12: difieren las cuatro lecturas por celdas, con otra versión de la biblioteca | ADVIERTE | ninguna, porque los datos salen iguales byte a byte | 569d1c0 | run_all y git diff, 0 / 0 |
| R-15 | Toda página que se apoya en la Resolución 381 avisa que ya no rige | código propio en R, la cita en los documentos nuevos | un aviso en cada una | lo llevan las tres páginas de la 860 donde se aplica; no lo llevan la página 1 de la resolución que aprueba la 860 ni la página 1 de la 594, que solo la nombran entre sus antecedentes | ADVIERTE | ninguna, no dicen que haya que cumplirla | 569d1c0 | lectura de las dos páginas |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (23 mediciones)
Alcance: ninguna ruta versionada; árbol limpio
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
dato: fin 2027-01-02T07:54:55-03:00

## Cierre

1. **Resumen:** meta cumplida; 9 de 9 tareas completadas; auditoría: aprobado con advertencias.
2. **Inventario de commits** (de `git log`):
   - 22c7f4f feat(sitio): tipos que orientan, avisos en las transcripciones y lo que rige primero
   - 7faee93 feat(avisos): cada articulo que cambio otra norma lo dice, y dos avisos en el decreto 24
   - 192d464 feat(corpus): resoluciones 852 y 808 y dictamen 75
   - 43184dc feat(corpus): circulares 586 y 707, leidas por secciones
   - c518959 feat(corpus): resolucion 860 con sus dos cambios, 594 y 651
   - a0e6dad feat(corpus): circular 193 completa, sin mover sus citas
   - b66aed9 feat(corpus): orientaciones de la ley 21.809 y fichas de los protocolos de junji
   - 18b2c13 feat(corpus): lineamientos sobre desregulacion emocional
   - 569d1c0 docs(circulares): reglas, decisiones y ruta al dia
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, lo que se publica es lo que dicen los documentos oficiales: PASA (0 ajenos, 0 letras de más o de menos, 0 páginas distintas, 33 PDF y 33 textos iguales; con casos plantados los ve)
   - 🔒 2, en los insumos cambia solo lo autorizado: PASA (0 fuera de la tabla; sin el filtro cuenta 110)
   - 🔒 3, toda cita publicada sigue funcionando: PASA (1836 de 1836 resuelven y 0 perdidas de las 1616 de antes; con una plantada da 1)
   - 🔒 4, nada interpretativo se publica sin firma: PASA (0 páginas de piezas; el mismo listado encuentra 17 de temas)
   - 🔒 5, nada personal ni secreto en los commits: PASA (gancho 0, y 1 con un archivo de datos plantado; tipografías 0, con 2 hojas de estilo encontradas; rutas de la máquina 0, con control 1)
   - 🔒 6, lo que no se puede reproducir o dice algo personal no está: PASA (0 archivos de JUNJI, 520 y 520 letras en sus fichas y 0 en las páginas en blanco; el PDF oficial trae más de 10.000 ahí)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: el sitio construido de cero da los mismos datos byte a byte (0 / 0), 190 de 190 archivos iguales a los probados, 1836 de 1836 citas resuelven y 0 de las 1616 anteriores se perdieron; buscador 8 de 10, MRR 0.1869
7. **Dudas y pendientes consolidados:** ninguno
8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| ninguno |  |  |  |  |  |  |  |  |  |  |  |

9. **Notas para el revisor:** El aviso de la Circular 193, página 13, dice que el Decreto 67 derogó los Decretos 511, 112 y 83. Ese decreto no está en el repositorio y aquí no se pudo contrastar: conviene mirar su artículo segundo en Ley Chile.; Las transcripciones nuevas se contrastaron con la imagen solo en seis páginas, y ahí calzan. El resto lo revisa el equipo de convivencia: siguen como Transcripción sin revisar.
10. **Estado de cierre:** Publicar, cuando el titular lo ordene. Primero: git fetch origin; si origin/main avanzó, unirlo antes y repetir las pruebas.; Antes de publicar, si el día no es el 2027-01-02: cambiar por ese día la fecha de incorporación de D059, D060, D076, D105, D106, D107, D120, D126, D128, D130, D133, D196 y D227 en la lista maestra, la observación de D105 y la fila de Últimos cambios de CLAUDE.md.; Al final: git push origin main. Deja publicadas 220 direcciones nuevas, que desde entonces ya no se pueden cambiar.
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2027-01-02T07:33:01-03:00, fin 2027-01-02T07:54:56-03:00.

dato: mediciones 144, sin medir.R 0, con resultado 144
