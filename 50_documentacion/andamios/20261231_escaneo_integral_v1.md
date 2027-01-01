# Revisión integral del proyecto `slep_normativa_convivencia`

> **Destino:** `50_documentacion/andamios/20261231_escaneo_integral_v1.md`. Reemplaza al borrador del mismo nombre entregado antes de `/apertura`.
> **Fecha:** 2026-12-31, sesión 6. **Autor:** Área de Monitoreo, con asistencia del asistente de chat.
> **Árbol revisado:** `main` en `427404a` (fuente: `git log -1`, esta sesión). Se leyó el código completo de `30_procesamiento/`, `10_utils/` y `tests/`, se corrió el pipeline en una copia limpia y se probó el sitio publicado en el navegador. No se modificó nada del producto.
> **Qué es:** el estado del proyecto al abrir la sesión 6. El propósito y la ruta se decidieron después y viven en su propia decisión.

---

## 1. Propósito

Lo definió el titular después de esta revisión, en la entrevista del mismo día: `50_documentacion/activa/decisiones/20261231_decision_proposito_alcance.md`. Ese documento manda. La revisión se hizo contra un propósito más estrecho (llegar rápido al artículo que rige, literal y citable), que sigue siendo condición del nuevo: ninguna orientación es confiable sobre un artículo mal leído, mal atribuido o vencido.

---

## 2. ¿Cumple hoy el propósito?

| Lo que promete | Lo que pasa hoy | Veredicto |
|---|---|---|
| Llegar rápido al artículo | El buscador pone la respuesta primera en 0 de 10 consultas. Las páginas de tema muestran el artículo principal en 13 de 17 (fuente: código publicado contra su índice, y los 17 HTML de tema contra la tabla §4 de la decisión de precedencia) | No por búsqueda; en buena parte sí por tema |
| Que sea la norma de hoy | Falta la Ley 21.827; la LGE es la de 2009; el Decreto 315 y el DFL 1 son versiones vencidas; la Resolución 482 quedó sin efecto (§6, H1 a H3) | No |
| Texto literal | 514 notas al margen mezcladas dentro del texto en 4 normas (H4) | No en 4 de 25 |
| Saber de qué fuente viene | En la página de cada norma, sí. En los resultados de búsqueda no aparece el tipo, ni que una norma está sustituida, ni que un texto es OCR sin revisar | A medias |
| Citar sin riesgo | Al menos 37 artículos se atribuyen a la ley que los insertó y no a la que los contiene; 31 transitorios aparecen como permanentes (H6 y H7) | No |
| Interpretación con firma | La compuerta funciona. Hay 0 piezas publicadas, y las 21 fichas y preguntas frecuentes tienen la respuesta en blanco | Protegido, pero vacío |

**Lectura de conjunto.** La maquinaria es sólida y el contenido no la acompaña. El proyecto invirtió en garantizar que el proceso no se equivoque, y el error entró por donde nadie medía: qué normas hay, de qué fecha son y a qué ley pertenece cada artículo.

---

## 3. Estructura

314 archivos versionados, en la estructura canónica de la rama A (fuente: censo del kit, reproducido en esta sesión con el mismo resultado que `/apertura`). Los 7 desvíos estructurales son estos:

| Desvío | Qué hacer |
|---|---|
| `_quarto.yml`, `package.json`, `package-lock.json` | Excepción declarada: sus herramientas los exigen en la raíz |
| `00_generar_borradores.R`, `00_ocr_documentos.R`, `00_ocr_vision.swift` | Excepción declarada: herramientas sueltas, fuera del pipeline a propósito |
| `50_documentacion/decisiones/50_equivalencia_firma.txt` | Mover a `50_documentacion/activa/decisiones/`, previa consulta al kit, que lo escribió |

Con una tabla de excepciones de seis filas y un movimiento, el censo queda en cero. La ordenación completa puede esperar.

**Lo que sí bloquea:** el `.gitignore` alineado el 2026-12-08 esconde toda norma, pieza, transcripción o JSON nuevo (H5). La propuesta que dejó el kit cubre una de las cuatro rutas.

---

## 4. Código

| Paso | Qué hace | Estado |
|---|---|---|
| 30, manifiesto | Decide qué se reprocesa por huella | Bien. Le falta la versión del código (P8) |
| 31, extracción | PDF a texto | **Defecto de fondo:** aplana las dos columnas del PDF y mezcla las notas al margen (H4) |
| 32, segmentación | Texto a artículos con ancla | **Tres defectos:** artículos que no reconoce (H4), transitorios sin marca (H7) y anclas que dependen del conteo (H8) |
| 33, relaciones | Sustitución, mismo acto, remisión, tema | Bien construido. 502 de sus 552 relaciones son «comparten tema», el tipo más débil |
| 34, páginas | JSON a sitio, y compuerta de firma | Bien. 1.355 líneas con cuatro responsabilidades; conviene separar la compuerta cuando se toque |
| 35 y 36 | Render e índice | Bien |
| Buscador | Interfaz propia sobre Pagefind | No ordena por relevancia real, no muestra tipo ni estado, resalta «de» como si fuera un término, y perdió los filtros por tipo, tema y año |

**Fortalezas comprobadas.**

- **Reproducible.** Los pasos 30 a 33, corridos desde cero en una copia limpia, en otro sistema (Linux) y con otra versión de R (4.3.3), dejaron los 28 JSON versionados sin una sola diferencia (fuente: `git status` después de `run_all(to = 33)`).
- **Compuertas que abortan y explican.** La de firma y la de coincidencia parcial nombran el archivo y el campo; la autoprueba pasa.
- **Fuente única** de parámetros, y ningún acceso que adivine nombres sobre la curaduría.

**Debilidades.**

- **La integración continua no corre `tests/`.** El inventario de anclas y la medición del buscador solo existen si alguien se acuerda.
- **Los paquetes de R no están fijados.** El workflow instala la última versión de siete paquetes; R, Quarto y Pagefind sí lo están.
- **Una regresión sin registrar.** Los filtros por tipo, tema y año son parte de la fase 1 aprobada; el reemplazo de la interfaz del buscador (encargo v10) los eliminó, y ni los traspasos ni el backlog lo dicen.
- **El tema se asigna con una sola aparición de una palabra.** «Medidas disciplinarias» marca 22 de 25 normas y «participación de la comunidad» 20: como categoría, ya no distingue.

**En pantalla.** Al abrir un enlace a un artículo, la barra superior (60 píxeles) tapa su título. En teléfono no hay desborde, pero el índice de artículos desaparece.

---

## 5. Documentación

82 documentos propios y unas 27.900 líneas, contra 24 archivos y unas 6.800 líneas de código (fuente: `wc` sobre `git ls-files`, sin normativos ni snapshots). Es detallada y honesta, y tiene cuatro problemas:

- **Nadie encuentra lo vigente.** Casi todo son andamios y encargos. No existe un documento técnico ni una guía de uso: lo más cercano es el `README.md`.
- **Premisas heredadas sin releer la fuente.** Tres traspasos seguidos describen la LGE como «consolidada al 02-JUL-2010»; el PDF dice que es el texto original de 2009.
- **La pauta de validación pide algo que no existe.** Dice que la máquina redactó 22 borradores y que el equipo debe verificarlos. Las 12 preguntas frecuentes tienen la «Respuesta breve» en blanco y las 9 fichas, el «Qué regula». No se pide validar: se pide redactar.
- **Desfase puntual:** 6 rutas rotas, 3 citas a secciones renumeradas de `CLAUDE.md`, 3 afirmaciones viejas en el `README.md`, y 11 commits de octubre a diciembre sin traspaso.

---

## 6. Hallazgos

| # | Hallazgo | Evidencia | ¿Se sabía? |
|---|---|---|---|
| H1 | **Falta la Ley 21.827**, que contradice lo que el sitio publica sobre revisión de mochilas | Publicada el 12-AGO-2026; el nuevo artículo 16 J de la LGE permite la revisión con resguardos (https://www.bcn.cl/leychile/navegar?idNorma=1226950), y la Resolución Exenta 808 (01-DIC-2026) instruye cómo hacerla. Hoy el sitio muestra primero el Dictamen 065, sustituido y sin marca | No |
| H2 | **La Resolución 852 (18-DIC-2026) deja sin efecto la 482** y da plazo hasta el 1-ABR-2027 para adecuar los reglamentos internos | Texto de la resolución, leído en una copia de terceros: https://www.innovasinapsis.cl/recursos/documentos/circular-reglamentos-internos-rex-852-supereduc.pdf. Falta confirmarlo en el PDF oficial (§9) | No |
| H3 | **LGE, Decreto 315 y DFL 1 en versiones que no rigen** | La ficha de su propio PDF: LGE «Única, 12-SEP-2009, tiene texto refundido DFL 2»; Decreto 315 «Fin Vigencia 02-MAR-2026»; DFL 1 «Fin Vigencia 30-JUN-2026» | En parte, y mal descrito |
| H4 | **Notas al margen dentro del texto y artículos sin ancla** | 514 notas en 264 segmentos (DFL 1, Decretos 453 y 315, Ley 20.845). 107 artículos sin ancla: 99 de 147 en el Decreto 453, 7 en el Decreto 315, 1 en el DFL 1 | Las notas, como ruido del derivador; no como error de cita |
| H5 | **El `.gitignore` esconde lo nuevo** | `git check-ignore` sobre cuatro rutas | El kit, una de cuatro |
| H6 | **Artículos atribuidos a la ley equivocada** | «Ley 21.809, artículo 16 B» no existe: es el artículo 16 B de la LGE, incorporado por esa ley. Al menos 37 segmentos en 6 leyes (21.809, 20.536, 21.801, 20.845, 19.979 y 21.545) | Solo una nota en la 20.536 |
| H7 | **Transitorios sin marca** | 31 en cuatro leyes: LGE 10, 21.809 12, 21.430 5, 21.545 4. En la LGE, «Artículo 1º» aparece dos veces | No |
| H8 | **Las anclas públicas dependen de un conteo** | 35 anclas llevan un sufijo que cuenta las anteriores (`art-1-21`). Simulado: agregar un solo artículo a la Ley 21.809 cambia `art-1-21` a `art-1-22` y rompe la cita ya copiada | No. Contradice el invariante de anclas estables |
| H9 | **`vigente` por defecto y sin fuente** en 24 de 25 normas | `vigencia_de()` en `32_segmentar_articulos.R` | No |

---

## 7. Itinerario

**Lo recorrido.**

| Etapa | Fechas | Qué dejó |
|---|---|---|
| Fundación (sesión 1) | 25 y 26 de agosto | Corpus, pipeline, sitio, temas, relaciones, piezas en borrador |
| Garantías (sesión 2) | 27 de agosto | Compuerta de firma, autoprueba, material de validación. El equipo de convivencia no respondió |
| Diseño del motor (sesión 3) | 1 al 9 de septiembre | Nueve documentos de diseño que no se construyeron; dos correcciones visibles |
| Buscador (sesiones 4 y 5) | 9 y 10 de septiembre | Índice lateral, alias, instrumento de medición, decisión de precedencia. El v12 no se ejecutó |
| Mantenimiento del kit | octubre a diciembre | Nada del producto cambió |

**Contra las fases aprobadas.** Fase 1: completa, menos los filtros del buscador. Fase 2: temas, relaciones e incorporación listos; preguntas frecuentes, fichas y glosario, solo la estructura. Fase 3 (semántica): diferida con umbral. Fase 4 (evidencia): sin empezar.

**Lo que enseña el recorrido.** Todo se construyó en diecisiete días y sin una persona usuaria. Cada vez que el equipo no respondió, el proyecto siguió por el lado de la máquina. Por eso hay un buscador medido con diez consultas construidas por el propio proyecto y ninguna real, y por eso una ley publicada antes de que existiera el repositorio pasó cuatro meses sin que nadie la echara de menos.

---

## 8. Hacia adelante

La ruta vigente está en la decisión de propósito, §11. De esta revisión conserva tres condiciones: que entren archivos nuevos al repositorio (H5), que las anclas publicadas se congelen antes de tocar el extractor (H8), y que el extractor se repare antes de cargar más normas (H4, H7 y H9).

**Cambio respecto de la versión anterior de este documento.** Las páginas transcritas de la Resolución 482 no se revisan a mano: pasa a ser texto histórico.

---

## 9. Archivos por descargar

Los más urgentes. La lista completa está en `50_documentacion/andamios/20261231_mapa_fuentes_corpus_v1.md`.

| Norma | Nombre propuesto | Dónde |
|---|---|---|
| Ley 21.827 | `ley_21827_seguridad_escolar.pdf` | https://www.bcn.cl/leychile/navegar?idNorma=1226950 |
| Resolución Exenta 852 | `rex_852_reglamentos_internos.pdf` | https://www.supereduc.cl/wp-content/uploads/2026/12/REX-No-0852-APRUEBA-CIRCULAR-QUE-IMPARTE-INSTRUCCIONES-SOBRE-REGLAMENTOS-INTERNOS-DE-ENSENANZA-BASICA-Y-MEDIA.pdf |
| DFL 2 de 2009 (LGE vigente) | `dfl_2_ley_general_educacion.pdf` | https://www.bcn.cl/leychile/navegar?i=1014974 |
| DFL 2 de 1998 (subvenciones, expulsión) | `dfl_2_subvenciones.pdf` | https://bcn.cl/3d1ow |
| Ley 21.128 | `ley_21128_aula_segura.pdf` | BCN, por número |
| Decreto 315 vigente | reemplaza `dfl_315_perdida_reconocimiento_oficial.pdf` | https://www.bcn.cl/leychile/navegar?idNorma=1026910 |
| DFL 1 vigente | reemplaza `dfl_1_estatuto_asistentes_educacion.pdf` | https://bcn.cl/o2ZDtA |

El nombre del archivo pasa a ser la dirección pública de la página. Dos DFL 2 comparten número: el buscador necesitará el año para distinguirlos.

---

## 10. Adopciones de las revisiones externas

- **Esperan el corpus corregido (v12):** A-06, A-08, A-09, A-13, A-15, A-20, B-03, B-04, B-05, B-09 y B-17.
- **Presentación (v13):** A-17, B-02, B-08, B-14, B-15, B-18 y B-19. B-08 y B-09 (tipo y estado en el resultado) van primero: son el invariante 1.
- **B-01 deja de depender de una persona en 17 normas:** la versión del texto está en la ficha del PDF.
- **D-A se refuerza** con H8: además del hash por segmento, hace falta congelar las anclas. D-B, D-C y D-D las resuelve o las reemplaza la decisión de propósito, §10.
- **Especificación v2** (A-01 a A-05, A-10 a A-12, A-14, B-12, B-13 y B-16): se difiere completa.

---

## 11. Método y límites

- Las cifras de H4, H6 y H7 salen de patrones sobre los JSON y de la posición de las palabras en el PDF. H6 es un mínimo. El encargo de extracción las recuenta en R antes de cambiar nada.
- La coincidencia 13 de 17 de las páginas de tema se mide contra una tabla que tiene filas por revisar.
- La Resolución 852 se leyó en una copia de terceros. Cita como vigentes las circulares 193, 586 y 812.
- No se corrió el render ni el índice en la copia, ni se consultó el historial de Actions.
- Los códigos de `marco_estrategico` en `ESTADO.md` (ENEP-1.2.1, PEL-1.2, A1-B2) se definen en `slep_area_monitoreo`, que no está conectado: la relación del propósito con el plan institucional queda sin verificar.
