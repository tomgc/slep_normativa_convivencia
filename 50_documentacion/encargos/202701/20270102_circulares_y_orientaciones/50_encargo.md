# Encargo autónomo dirigido por meta: las circulares y las orientaciones de las cuatro rutas

> Lo que quedaba del encargo 4 de la ruta. El código, los textos y los datos ya están
> escritos y probados: viajan como nueve tareas que se instalan una por una, se comprueban
> en esta máquina y quedan listas para publicar.

## 0. Contrato

- **Meta:** que las cuatro rutas del piloto tengan en el sitio los documentos que les faltan y la circular sobre estudiantes embarazadas completa, cada uno con su tipo, su fuerza y quién lo emite, de modo que nadie tome una orientación por una obligación ni un punto reemplazado por uno que rige; sin perder una cita ya publicada, y listo para que el titular ordene publicarlo.
- **EXPEDIENTE:** `50_documentacion/encargos/202701/20270102_circulares_y_orientaciones`; ORIGEN: `50_documentacion/encargos/202701/20270101_leyes_bien_leidas`
- **MARCO:** `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con macOS del titular, en la raíz de `slep_normativa_convivencia`, rama `main`. Con red. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 12 a 19; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 6: C1, C2, C6 y C8); anexo al final
- **PUSH:** no. Lo ordena el titular después de la evaluación: publicar deja 220 direcciones nuevas que otras personas podrán citar y que ya no se pueden cambiar. Los commits quedan en `main`, sin publicar
- **Grafo:** T1 → T2 → T3 → T4 → T5 → T6 → T7 → T8 → T9
- **PEDIDOS:** P4 completo, salvo lo que depende de terceros (sección 7); B3 y D8 del traspaso v07; y de la sección 3 de la ruta, «Antes del encargo 5», el tercer punto

En lo que sigue, `<EXP>` es el expediente, `<A>`, `<EXP>/anexos` e `<I>`,
`40_salidas/intermedios` (git la ignora).

**INSUMOS,** todos en `<A>`, salvo los PDF:

| archivo | qué es |
|---|---|
| `50_t1_….patch` a `50_t9_….patch` | el código, la curaduría, las transcripciones y los documentos de cada tarea, sobre el commit `a3555d2`, en cadena |
| `50_t<n>_datos.patch.gz` | los datos de `40_salidas/datos/` que genera esa tarea, comprimidos. T9 no trae |
| `50_archivos.txt` | los 11 PDF que se mueven: su origen, su destino y su md5. Diez están en `<I>/textos_por_cargar/`, y el de los lineamientos sobre desregulación, en `<I>/preparados_sesion09/`. El original de cada uno se guarda en `<I>/textos_cargados/`. Aparte, `<I>/textos_por_cargar/orientacion_paec_desregulacion_2025.pdf`, que no se mueve, sirve de control del 🔒 6 |
| `50_md5_por_tarea.txt` | el md5 de cada archivo cuando su tarea queda instalada |
| `50_instalar.sh`, `50_archivos.R` y `50_verificar.R` | instalan una tarea en el índice y la comparan con esa tabla |
| `50_deshacer.sh` | quita del índice y del disco una tarea instalada que se congela, y ninguna otra cosa |
| `50_pruebas.sh` | las pruebas del proyecto, en una línea |
| `50_gancho.sh` | corre el gancho del envío sobre los commits, sin conectarse ni enviar nada |
| `50_lectura.R` y `50_lectura_esperada.txt` | comparan cómo lee los cuatro PDF que se cortan por secciones la biblioteca de esta máquina |
| `50_fiel_al_pdf.R` y `50_en_otro_orden.txt` | comparan lo que se publica con los documentos oficiales, sin usar el código del proyecto. La lista nombra las seis secciones que no van seguidas en el PDF, casi todas por una tabla |
| `50_auditoria.R` | la segunda vía de las cifras, sobre el HTML construido |
| `50_fotos.R` | una imagen de cada lugar que la FASE R pide mirar |
| `50_0_entorno_esperado.txt` | lo que la sonda del entorno tiene que dar |

**ALCANCE.** Cada tarea toca solo las rutas de sus filas en `50_md5_por_tarea.txt` y, si
mueve PDF, su origen y `<I>/textos_cargados/`. De todas, además: `<EXP>/` (menos este
archivo) y `50_documentacion/encargos/50_indice_encargos.md`. En la FASE 0,
`50_documentacion/andamios/registro_errores_sesion09.md`, que se commitea con el encargo.

**PRUEBAS.** `bash <A>/50_pruebas.sh`, con `medir.R --timeout=600`. Corre las que ya
existen, y cada tarea dice el resultado esperado. Miran `40_salidas/sitio`, así que el
pipeline va primero.

**Condiciones de detención.** Solo estas congelan algo:

1. Las dos cifras de `citas` dejan de ser iguales y la causa no es la instalación → se congela esa tarea y las que siguen. Razón: publicado así, se rompen enlaces que otras personas ya copiaron, y eso no se arregla después.
2. `50_fiel_al_pdf.R` da un ajeno, una letra de más o de menos, una nota fuera de su sección, una página distinta o un texto cambiado, y `50_verificar.R --tarea=T<n>` dice que los datos difieren de los de la tabla de md5 → se congela esa tarea y las que siguen. Razón: el sitio mostraría como texto de un documento algo que el documento no dice.
3. Falta uno de los PDF que una tarea mueve, o tiene otro md5 → se congela esa tarea y las que siguen. Razón: no se baja otro, porque podría no ser el comprobado, y el de los lineamientos sobre desregulación podría traer la página que dice algo personal de quienes participaron.
4. En T8, la medida del 🔒 6 no da `0` letras en las páginas en blanco → se deshace T8 y se congelan T8 y T9. Razón: es un dato sensible, y el repositorio es público.

Si `50_fiel_al_pdf.R` marca algo y los datos sí son los de la tabla (`50_verificar.R
--tarea=T<n>` da `difieren: 0`), lo distinto es cómo lee el PDF la biblioteca de esta
máquina: es una duda, no detiene. Lo mismo vale para `secciones`, que también vuelve a leer los PDF: si es lo único que falla y los datos son los de la tabla, es una duda. Esos mismos datos dieron cero con la biblioteca que usa
la publicación.

Una tarea que se congela después de instalarla se quita con
`bash <A>/50_deshacer.sh T<n>`, esperado `quedan: 0` al final de su última línea. Después se
corre `run_all()`, para que el sitio vuelva a la última tarea completa. En la FASE R, los
esperados de esa última tarea son los de su propia sección, y lo que solo se escribió para el
estado final (`50_verificar.R --tarea=final`, `50_auditoria.R`, el MRR, las imágenes y los
controles de los 🔒 1 y 2) se mide y se anota con su valor, sin contarlo como falla: en su lugar,
`50_verificar.R --tarea=T<n>` de la última tarea completa tiene que dar `difieren: 0`.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo:

- escribir en `20_insumos/` las rutas que trae la tabla de md5 y ninguna otra, entre ellas el reemplazo de `circular_193_estudiantes_embarazadas.pdf` por la resolución completa;
- mover 11 PDF a `<I>/textos_cargados/`, que es lo que hace `50_instalar.sh`; ninguno se borra;
- agregar `20_insumos/curaduria/secciones_documentos.json` a la lista de datos que se versionan (`50_documentacion/activa/50_datos_versionados_autorizados.md`), en T4. Solo dice dónde empieza cada sección de una circular larga;
- devolver con `git restore -- <ruta>` un archivo de `40_salidas/datos/` que el pipeline acaba de regenerar y, con `50_deshacer.sh`, las rutas de una tarea que se congela;
- instalar en la biblioteca de R del usuario los paquetes que las pruebas pidan, y correr `npm ci`;
- borrar `<I>/50_parche_en_curso.patch`, que crea este mismo encargo.

Nada más de esta clase.

## 1. Estado de partida

- El repositorio está en `a3555d2`, igual a `origin/main`, con dos cosas sin seguimiento: este expediente y el registro de errores de la sesión (hipótesis, se mide en FASE 0 con H1 y H2).
- Los 11 PDF están en su lugar con el md5 de la tabla (hipótesis, se mide en FASE 0 con H6).
- El pipeline completo corre y no cambia ningún dato versionado (hipótesis, se mide en FASE 0 con H5). En la copia de prueba, en Linux con R 4.5.2, Quarto 1.9.38 y la misma biblioteca de lectura de PDF que usa la publicación (poppler 24.02), cada tarea se instaló sobre la anterior y los datos regenerados salieron iguales byte a byte.
- El sitio tiene 34 normas y 1616 direcciones que alguien pudo citar, y el buscador resuelve 8 de las 10 consultas de evaluación (hipótesis, se mide en FASE 0 con H5).

## 2. Contexto

El sitio se construye con `00_run_all.R`, un script por paso en `30_procesamiento/`:
huella (`30_…`) → PDF a texto (`31_…`) → JSON por norma (`32_…`) → relaciones (`33_…`) →
páginas (`34_…`) → Quarto (`35_…`) → índice del buscador (`36_…`). `run_all()` corre todo;
`run_all(from = 34)`, desde las páginas. `40_salidas/datos/` se versiona; lo demás de
`40_salidas/`, no.

Lo que hace cada tarea, para poder explicar un resultado distinto:

- **T1.** Dos tipos nuevos, «Orientación» y «Protocolo», que llevan quién los escribió y el aviso «No es una norma»; una página transcrita muestra también los avisos de sus páginas, que antes se perdían sin decirlo; y en el buscador, lo que dejó de regir va al final, salvo que sea lo primero que se encuentra. Todavía no entra ningún documento (fuente: `50_t1_tipos_avisos_y_buscador.patch`).
- **T2.** Un artículo que cambió otra norma lo dice: son 48. Si la otra está en el sitio, enlaza a ella (14); si de ella hay solo una selección, manda a Ley Chile (1); si no está, advierte que pudo cambiar o dejar de regir (33). Y dos avisos en el Decreto 24 (fuente: `50_t2_articulos_que_cambian_otra_norma.patch`).
- **T3.** Las Resoluciones Exentas 852 y 808 y el Dictamen 75, transcritos. Cambia lo que se acepta en tres consultas de evaluación. La de C01 era el Dictamen 65, sustituido, y ahora es la 808; con la anterior, el resultado final sería 7 de 10. En C05 entra la Circular 193 y sale la Ley 20.370, que es un texto histórico, y C07 acepta una más: las dos siguen sin encontrarse (fuente: `50_t3_rex_852_808_y_dictamen_75.patch`).
- **T4.** Las Circulares 586 y 707, digitales, leídas por las secciones que declara `20_insumos/curaduria/secciones_documentos.json`, con cada nota al pie al final de la sección que la llama y la llamada en números altos. La lámina de la 586, que ya estaba, pasa a llamarse así y lleva a la completa (fuente: `50_t4_circulares_586_y_707.patch`).
- **T5.** La Resolución Exenta 860 con un aviso en cada página que cambió o que se apoya en una circular que ya no rige, y las dos que la cambiaron, 594 y 651. Sus páginas se citan por el número que llevan impreso: las cinco primeras son de la resolución que la aprueba (fuente: `50_t5_rex_860_594_y_651.patch`).
- **T6.** La Circular 193 pasa de 16 a 18 páginas: suma la resolución que la aprueba. Sus 16 páginas son las mismas y conservan su dirección, porque se citan por el número que llevan impreso (fuente: `50_t6_circular_193_completa.patch`).
- **T7.** Las orientaciones del Ministerio sobre la Ley 21.809, y los dos protocolos de JUNJI solo con su ficha, porque piden permiso escrito para reproducirlos (fuente: `50_t7_orientacion_21809_y_fichas_junji.patch`).
- **T8.** Los lineamientos del Ministerio sobre desregulación emocional. Sus créditos dicen algo personal de quienes participaron: la copia del PDF que entra al repositorio trae en blanco esa página, el índice, el anexo y la bibliografía, y la ficha enlaza al documento oficial (fuente: `50_t8_lineamientos_desregulacion.patch`).
- **T9.** La documentación.

## 3. Decisiones del titular que rigen

| decisión | dónde se aplica |
|---|---|
| Este encargo parte cuando se evaluó el de las leyes (2027-01-01) | ya se evaluó: `50_evaluacion.md` de ese expediente |
| Una orientación tiene su tipo, dice quién la emite y empieza con «No es una norma»; las tres maquetas de ese aviso (2027-01-01) | T1, T7 y T8. Se cambió solo la puntuación, porque la guía pide mayúscula después de dos puntos |
| Una circular que cambió después lo dice arriba y en cada punto; la 594 entra con la 860 (2027-01-01) | T5. El aviso de arriba ya no dice «todo lo demás sigue igual», porque no es cierto: nombra lo que cambió la Ley 21.809 |
| Cada uno de los 48 artículos dice que cambió otra norma, con la línea calculada por el programa (2027-01-01) | T2. La línea aprobada va en 14. En los 33 que cambiaron una norma que no está en el sitio no se sabe si rige, y la línea lo dice. El que cambió el Código Procesal Penal, que está en selección, manda a Ley Chile |
| Los avisos del Decreto 24, con el texto que aprobó el 2027-01-02 | T2 |
| Los demás avisos y los textos nuevos los muestra la entrega de este encargo, y los aprueba al lanzarlo (2027-01-02) | T3 a T8 |
| Los dictámenes y las circulares que ya estaban siguen como están (2027-01-01) | la 812 y la 181 siguen «sin confirmar». La 193 ya estaba y pasa a «Vigente», con su fuente, porque se vuelve a cargar: **se aprueba al lanzar** |
| **Se aprueban al lanzar** (2027-01-02), y la entrega las muestra: los documentos nuevos dicen «Vigente», con su fuente | T3 a T5 |
| Lo mismo: de los protocolos de JUNJI va solo la ficha, y el permiso lo pide el titular | T7 |
| Lo mismo: las páginas que dicen algo personal de alguien van en blanco. Los nombres de quienes escribieron un libro que el documento cita se conservan | T8 |
| Lo mismo: lo que dejó de regir va al final de los resultados | T1 |
| Lo mismo: en una circular larga, las notas van al final de su sección y las tablas se leen celda por celda. Cambia el lugar, nunca las letras | T4, T7, T8 y la regla de fidelidad de `CLAUDE.md`, en T9 |
| Lo mismo: la respuesta que se espera en C01 | T3 |
| Lo mismo: la regla 12 de la biblioteca (qué se mira antes de cargar un documento) | T9 |
| Publicar lo ordena el titular al final | `PUSH:` |
| Primero la lista maestra: la fila de un documento cambia en el mismo momento que el documento, y ningún script la escribe | T3 a T8 |
| La aprobación de una transcripción es del equipo de convivencia | todas entran como `ocr_pendiente_revision` y «Pendiente» |
| El texto legal no se corrige ni se resume; lo interpretativo no se publica sin firma | 🔒 1 y 4 |
| Un ancla publicada no cambia nunca | 🔒 3 |
| Nada irreversible dentro de un megaencargo | nada se publica, ningún PDF se borra y cada tarea se puede deshacer |
| El código que queda en el proyecto es R, sin rutas fijas | T1 a T8: ya viene escrito así; quien ejecuta no escribe código nuevo en el proyecto |
| Para toda interfaz, la guía de estilo gráfico es obligatoria; que respire y dé paz | la comprueba `interfaz` |
| Los textos del sitio van sin rayas largas ni punto medio | todos los avisos nuevos |
| La dirección del sitio y quién autoriza publicar no se tocan ni se mencionan | todo el encargo |
| El repositorio es público: ni datos personales, ni credenciales, ni rutas de la máquina, ni los archivos de la tipografía gobCL | 🔒 5 y 6 |
| Todo lo que firma el Área va a su nombre, sin nombrar a la herramienta | commits, log y anexos |
| `ESTADO.md` lo escribe el cierre de la sesión | T9 no lo toca |

## 4. Invariantes (🔒)

Se miden en la FASE R, cada uno con su control, que también se corre. En esta tabla, `\|` es la barra vertical.

| 🔒 | por qué | comando y valor |
|---|---|---|
| 1. Lo que se publica es lo que dicen los documentos oficiales | El sitio los cita; una letra distinta es un riesgo jurídico | `Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null`, `digitales: 4 \| secciones: 117 \| seguidos: 111 \| en otro orden: 6 \| ajenos: 0 \| letras de más o de menos: 0 \| notas: 211 \| en su sección: 211 \|\| transcritos: 7 \| páginas: 105 \| distintas: 0 \|\| mismo PDF: 33 \| mismo texto: 33`. Lo digital se compara con su PDF; lo transcrito, con su transcripción, que sigue sin revisar y lo dice. Control: `Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=a3555d2 --plantar 2>/dev/null \| tail -1 \| grep -oE '(ajenos\|menos\|distintas\|mismo texto): [0-9]+' \| tr '\n' ' ' \| sed 's/ $//'` da `ajenos: 2 menos: 2 distintas: 1 mismo texto: 32`. Si marca algo y los datos son los de la tabla de md5, es la duda de la sección 0 |
| 2. En `20_insumos/` cambia solo lo autorizado | Es la fuente legal y trabajo de personas | `git diff --name-only a3555d2 HEAD -- 20_insumos \| grep -vxFf <(cut -d'\|' -f2 <A>/50_md5_por_tarea.txt \| tr -d ' ') \| wc -l \| tr -d ' '`, `0`. Control: `git diff --name-only a3555d2 HEAD -- 20_insumos \| wc -l \| tr -d ' '` da `110` |
| 3. Toda cita publicada sigue funcionando | Otras personas las copiaron en sus documentos | dos medidas. `Rscript tests/inventario_anclas.R 2>/dev/null \| grep '^publicadas'`, `publicadas_que_resuelven: 1836 de 1836`. Y las de antes, una por una, en el HTML: `Rscript --no-init-file <A>/50_auditoria.R 2>/dev/null \| head -1`, `direcciones publicadas antes: 1616 \| perdidas: 0`. Control: `Rscript --no-init-file <A>/50_auditoria.R --plantar 2>/dev/null \| head -1` da `direcciones publicadas antes: 1616 \| perdidas: 1` |
| 4. Nada interpretativo se publica sin firma | Invariante del proyecto | `ls 40_salidas/sitio \| grep -c '^pieza'`, `0`. Control: `ls 40_salidas/sitio \| grep -c '^tema-'` da `17` |
| 5. Nada personal ni secreto queda en los commits | Ley de datos personales y credenciales | tres medidas. El gancho del envío, `bash <A>/50_gancho.sh`, `gancho: 0`; control, el mismo con un archivo de datos plantado en un commit suelto, que no toca la rama ni el disco: `bash <A>/50_gancho.sh --plantar` da `gancho: 1`. Los archivos de tipografía, `git ls-files \| grep -ciE '[.](otf\|ttf\|woff2?)$'`, `0`; control: `git ls-files \| grep -cE '[.]css$'` da `2`. Las rutas de la máquina en lo que se agrega, `git diff a3555d2 HEAD \| grep -a '^+' \| grep -caF "$HOME"`, `0`; control: `printf '+%s\n' "$HOME" \| grep -cF "$HOME"` da `1` |
| 6. Lo que no se puede reproducir, o dice algo personal de alguien, no está en el repositorio | JUNJI pide permiso escrito, y la salud o la condición de una persona es un dato sensible | `Rscript --no-init-file <A>/50_auditoria.R 2>/dev/null \| grep JUNJI`, `archivos de los protocolos de JUNJI: 0 \| letras en sus fichas: 520 y 520 \| letras en las páginas en blanco: 0`. Las 520 letras son el índice de cada uno. Control: en el PDF oficial, `Rscript -e 'p <- pdftools::pdf_text("40_salidas/intermedios/textos_por_cargar/orientacion_paec_desregulacion_2025.pdf"); cat(nchar(gsub("[[:space:]]", "", paste(p[c(2:4, 51:62)], collapse = ""))) > 10000)' 2>/dev/null` da `TRUE` |

## 5. FASE 0

Los pasos del marco, sección 5. En el paso 3 entra también
`50_documentacion/andamios/registro_errores_sesion09.md`. En el paso 4, con `medir.R` y en el orden en que están escritas:

- **H1:** `git branch --show-current; git diff --name-only a3555d2 HEAD -- $(grep -v '^#' <A>/50_md5_por_tarea.txt | cut -d'|' -f2 | sort -u) | wc -l | tr -d ' '`, esperado `main / 0`: nadie cambió lo que las tareas tocan. Si no es `0`, se instala igual; donde un parche no calce, `50_instalar.sh` no cambia nada y deja el parche en `<I>/50_parche_en_curso.patch`. Se resuelve con `git apply --3way --index <I>/50_parche_en_curso.patch`, `Rscript --no-init-file <A>/50_archivos.R --tarea=T<n> --instalar` y `git add` de las rutas que esa línea imprime, y queda como duda.
- **H2:** `git status --porcelain --untracked-files=all | grep -v 50_log.md | wc -l | tr -d ' '`, esperado `0`, después del commit del paso 3.
- **H3:** la sonda: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt 2>/dev/null | tail -1`, esperado `comparadas: 4 | difieren: 0`. La sonda imprime también la versión de la consola. La mínima para este modelo es la 2.1.354: si es menor, se anota y se sigue.
- **H4:** `Rscript -e 'cat(requireNamespace("chromote", quietly = TRUE) && file.exists(chromote::find_chrome()))' 2>/dev/null`, esperado `TRUE`. Sin Chrome, la prueba de la interfaz no corre aquí: queda como «no medible», con una duda, y el resto sigue, porque la publicación la corre antes de reemplazar el sitio.
- **H5:** la línea base, con `--timeout=600`. Si falta `node_modules/`, antes `npm ci`. `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?; bash <A>/50_pruebas.sh`, esperado `0 / 0 / anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1616 de 1616 | buscador: 8 de 10 | interfaz: 0`. Si el segundo valor es `1`, el pipeline da otro dato en esta máquina antes de tocar nada: se lee `git diff`, queda como duda, y se sigue como dice el paso 2 de la sección 6. Y el punto de partida del buscador, `Rscript tests/medir_buscador.R 2>/dev/null | grep '^MRR'`, esperado `MRR (sobre las 10): 0.1599`.
- **H6:** `for t in T3 T4 T5 T6 T7 T8; do Rscript --no-init-file <A>/50_archivos.R --tarea=$t --comprobar 2>/dev/null; echo $?; done`, esperado `0 / 0 / 0 / 0 / 0 / 0`. Con un `1`, la detención 3. Y el PDF que sirve de control, `Rscript -e 'cat(unname(tools::md5sum("<I>/textos_por_cargar/orientacion_paec_desregulacion_2025.pdf")))' 2>/dev/null`, esperado `e107d00601868c54bfad2c1517181eae`. Si falta, el control del 🔒 6 queda como no medible, con una duda, y su medida vale igual.
- **H7:** `Rscript --no-init-file <A>/50_lectura.R 2>/dev/null | tail -1`, esperado `lecturas: 12 | iguales: 12`. Si alguna difiere, la biblioteca de esta máquina lee esos PDF de otra forma: se anota su versión (`Rscript -e 'cat(pdftools::poppler_config()$version)'`) y cuáles son, y es probable que el paso 2 de T4, T7 o T8 dé otro dato. No detiene: está dicho ahí qué se hace.

## 6. Tareas

Todas siguen el mismo orden, y cada una deja el sitio funcionando:

1. `bash <A>/50_instalar.sh T<n> 2>/dev/null`, esperado `instalada: T<n> | comparados: <n> | difieren: 0`, con el número de la tabla.
2. El pipeline, con `medir.R --timeout=600`, `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?`, esperado `0`; y `git diff --quiet; echo $?`, esperado `0`: lo regenerado es igual a lo que trajo la tarea. Si no se da:
   - Con `0 / 1`, el pipeline da otro dato en esta máquina: se lee `git diff`, se diagnostica la causa y queda como duda.
   - Con un código distinto de `0`, se detuvo: se lee su mensaje (`… 2>&1 | tail -20`) y queda como duda. Lo más probable es que haya sido al leer un PDF (pasos 30 a 32).
   - En los dos casos vale lo que trajo la tarea, que es lo que la publicación va a comparar: `git restore -- <ruta>` de cada archivo de `40_salidas/datos/` que cambió, y `run_all(from = 34)`, que construye el sitio desde esos datos sin volver a leer los PDF. Desde ahí, ese es el comando del pipeline en las tareas que siguen y en la FASE R.
3. Las PRUEBAS, con el resultado de la tabla de abajo, y las comprobaciones propias de la tarea.
4. Que el índice es la lista de la tabla: `diff <(git diff --cached --name-only --no-renames | sort) <(grep '^T<n> |' <A>/50_md5_por_tarea.txt | cut -d'|' -f2 | tr -d ' ' | sort) > /dev/null; echo $?`, esperado `0`. Y su commit, con `git commit -m '<asunto>'`, sin `-- <rutas>`, porque el índice ya es exactamente esa lista.

T9 no corre el pipeline: pasa del 1 al 3.

| tarea | archivos | pipeline | asunto del commit |
|---|---|---|---|
| T1 | 43 | `run_all()` | feat(sitio): tipos que orientan, avisos en las transcripciones y lo que rige primero |
| T2 | 20 | `run_all()` | feat(avisos): cada articulo que cambio otra norma lo dice, y dos avisos en el decreto 24 |
| T3 | 57 | `run_all()` | feat(corpus): resoluciones 852 y 808 y dictamen 75 |
| T4 | 58 | `run_all()` | feat(corpus): circulares 586 y 707, leidas por secciones |
| T5 | 98 | `run_all()` | feat(corpus): resolucion 860 con sus dos cambios, 594 y 651 |
| T6 | 30 | `run_all()` | feat(corpus): circular 193 completa, sin mover sus citas |
| T7 | 59 | `run_all()` | feat(corpus): orientaciones de la ley 21.809 y fichas de los protocolos de junji |
| T8 | 10 | `run_all()` | feat(corpus): lineamientos sobre desregulacion emocional |
| T9 | 9 | ninguno: no cambia nada que el sitio lea | docs(circulares): reglas, decisiones y ruta al dia |

El resultado de las PRUEBAS en cada tarea es
`anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: <c> de <c> | buscador: 8 de 10 | interfaz: 0`,
con `secciones: 0` después de `locales` desde T4, y este número de citas:

| tarea | T1 | T2 | T3 | T4 | T5 | T6 | T7 | T8 | T9 |
|---|---|---|---|---|---|---|---|---|---|
| `<c>` | 1616 | 1616 | 1665 | 1734 | 1778 | 1780 | 1801 | 1836 | 1836 |

### T1: los tipos, los avisos y el buscador

ALCANCE: las rutas de T1 en la tabla de md5.

- Que el texto de lo que ya estaba publicado sigue igual, en los datos y en las páginas: `Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null | grep -o 'mismo PDF.*'; Rscript --no-init-file <A>/50_auditoria.R 2>/dev/null | tail -1`, esperado `mismo PDF: 34 | mismo texto: 34 / textos de artículo o página: 1564 | iguales a los de los datos: 1564`.
- `Rscript tests/medir_buscador.R 2>/dev/null | grep '^MRR'`, esperado `MRR (sobre las 10): 0.2668`; en la FASE 0 era `0.1599`. Las mismas ocho consultas encuentran su respuesta, más arriba.

### T2: lo que cambió a otra norma

ALCANCE: las rutas de T2 en la tabla de md5.

- `for p in 'Lo que rige hoy se lee en ella: <a ' 'Es el <a [^>]*>[^<]*</a>, del que aquí hay solo una selección[.] Lo que rige hoy se lee en Ley Chile[.]<' 'Es (la|el) [^<]*, que no está aquí[.] Pudo cambiar o dejar de regir después[.]<'; do grep -hoE "Este artículo cambió otra norma[.] $p" 40_salidas/sitio/*.html | wc -l | tr -d ' '; done`, esperado `14 / 1 / 33`; antes de esta tarea da `0 / 0 / 0`.
- `grep -o 'En un Servicio Local, [^<]*' 40_salidas/sitio/dto_24_consejos_escolares.html`, esperado `En un Servicio Local, el Consejo resuelve en dos materias. / En un Servicio Local, las letras d) y e) las resuelve el Consejo.`.

### T3: las Resoluciones 852 y 808 y el Dictamen 75

ALCANCE: las rutas de T3 en la tabla de md5 y sus tres PDF de origen.

- `grep -c '<strong>Hay plazo hasta el 1 de abril de 2027[.]</strong>' 40_salidas/sitio/rex_852_reglamentos_internos.html`, esperado `1`. El aviso de la Resolución 482, que quedó sin efecto, ahora enlaza a la 852: `grep -c 'La dejó sin efecto la <a href="rex_852_reglamentos_internos.html">Resolución Exenta 852</a>' 40_salidas/sitio/rex_482_reglamentos_b.html`, esperado `1`.
- El comando de 🔒 1, esperado `digitales: 0 | secciones: 0 | seguidos: 0 | en otro orden: 0 | ajenos: 0 | letras de más o de menos: 0 | notas: 0 | en su sección: 0 || transcritos: 3 | páginas: 46 | distintas: 0 || mismo PDF: 34 | mismo texto: 34`.

### T4: las Circulares 586 y 707

ALCANCE: las rutas de T4 en la tabla de md5 y sus dos PDF de origen.

- El comando de 🔒 1, esperado `digitales: 2 | secciones: 67 | seguidos: 62 | en otro orden: 5 | ajenos: 0 | letras de más o de menos: 0 | notas: 191 | en su sección: 191 || transcritos: 3 | páginas: 46 | distintas: 0 || mismo PDF: 34 | mismo texto: 34`.

### T5: la Resolución 860 y las dos que la cambiaron

ALCANCE: las rutas de T5 en la tabla de md5 y sus tres PDF de origen.

- `grep -oE 'id="ocr-pagina-0[0-9]*"|Cita una circular que ya no rige|Aquí falta el punto 2.2|El cargo del punto 8.2|El plan del punto 8.4|El punto ii cambió|El resuelvo 2 dejó de valer' 40_salidas/sitio/rex_860_reglamentos_parvularia.html | grep -B1 '^[CAE]' | grep -v '^--' | tr '\n' ' ' | sed 's/ $//'`, esperado `id="ocr-pagina-002" Cita una circular que ya no rige id="ocr-pagina-009" Cita una circular que ya no rige id="ocr-pagina-010" Aquí falta el punto 2.2 id="ocr-pagina-016" El cargo del punto 8.2 id="ocr-pagina-017" El plan del punto 8.4 id="ocr-pagina-025" El punto ii cambió id="ocr-pagina-027" El resuelvo 2 dejó de valer`.
- El comando de 🔒 1, esperado `digitales: 2 | secciones: 67 | seguidos: 62 | en otro orden: 5 | ajenos: 0 | letras de más o de menos: 0 | notas: 191 | en su sección: 191 || transcritos: 6 | páginas: 87 | distintas: 0 || mismo PDF: 34 | mismo texto: 34`.

### T6: la Circular 193 completa

ALCANCE: las rutas de T6 en la tabla de md5 y su PDF de origen.

- Que las 16 páginas que ya estaban dicen lo mismo en la misma dirección: `Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=a3555d2 2>/dev/null | grep -o 'transcritos: [0-9]* . páginas: [0-9]* . distintas: [0-9]*'`, esperado `transcritos: 7 | páginas: 105 | distintas: 0`. Compara cada una con la de `a3555d2`.

### T7: las orientaciones de la Ley 21.809 y las fichas de JUNJI

ALCANCE: las rutas de T7 en la tabla de md5 y su PDF de origen.

- `grep -lE '<strong>No es una norma[.]</strong>' 40_salidas/sitio/orientacion_*.html 40_salidas/sitio/protocolo_*.html | wc -l | tr -d ' '`, esperado `3`.
- Que de los protocolos solo entró la ficha: `git diff --cached --name-only | grep -i junji`, esperado `40_salidas/datos/normas/protocolo_junji_maltrato_infantil.json / 40_salidas/datos/normas/protocolo_junji_vulneracion_derechos.json`.
- El comando de 🔒 1, esperado `digitales: 3 | secciones: 83 | seguidos: 77 | en otro orden: 6 | ajenos: 0 | letras de más o de menos: 0 | notas: 200 | en su sección: 200 || transcritos: 7 | páginas: 105 | distintas: 0 || mismo PDF: 33 | mismo texto: 33`.

### T8: los lineamientos sobre desregulación

ALCANCE: las rutas de T8 en la tabla de md5 y su PDF de origen.

- El comando de 🔒 6 y su control. Si no da `0` letras, la detención 4.
- El comando de 🔒 1, esperado el de la sección 4.

### T9: la documentación

ALCANCE: las rutas de T9 en la tabla de md5.

- La fila nueva de «Últimos cambios» de `CLAUDE.md` lleva el 2027-01-02. El protocolo pide la fecha en que se ejecuta; aquí es una excepción, porque es la misma que llevan la decisión, las transcripciones y las filas de la lista, y todas se cambian juntas al publicar si hace falta (sección 7).
- `50_documentacion/activa/ESTADO.md`, el registro de pendientes y `50_documentacion/estructura/estructura_actual.md` no se tocan: los actualiza el cierre de la sesión.

## 7. Cierre

FASE R completa y FASE L, como dice el marco. La FASE R parte con el sitio construido de
cero sobre el commit final, porque lo demás lo lee: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`, esperado `0 / 0`. Después:

- La segunda vía de la instalación: `Rscript --no-init-file <A>/50_verificar.R --tarea=final 2>/dev/null | tail -1`, esperado `comparados: 190 | difieren: 0`.
- La segunda vía de las cifras, que lee el HTML construido: `Rscript --no-init-file <A>/50_auditoria.R 2>/dev/null`, esperado `direcciones publicadas antes: 1616 | perdidas: 0 / enlaces internos: 3994 | rotos: 0 / páginas de tema: 17 | con todos sus documentos: 17 / normas: 42 | orientan: 4 | dicen «No es una norma» y quién las publica: 4 | normas que lo dicen: 0 / avisos de un artículo o una página: 33 | a la vista en su lugar: 33 / artículos que cambiaron otra norma: 48 | con enlace: 15 | leyes: 11 / archivos de los protocolos de JUNJI: 0 | letras en sus fichas: 520 y 520 | letras en las páginas en blanco: 0 / transcripciones sin revisar: 11 | que lo dicen en todas sus páginas: 11 / textos de artículo o página: 1772 | iguales a los de los datos: 1772`.
- El caso plantado que pide el marco, en memoria y sin copia: `Rscript --no-init-file <A>/50_auditoria.R --plantar 2>/dev/null | grep -oE '(perdidas|rotos|con todos sus documentos|quién las publica|a la vista en su lugar|cambiaron otra norma|iguales a los de los datos): [0-9]+' | tr '\n' ' ' | sed 's/ $//'`, esperado `perdidas: 1 rotos: 2 con todos sus documentos: 16 quién las publica: 3 a la vista en su lugar: 32 cambiaron otra norma: 47 iguales a los de los datos: 1771`.
- El lugar de las respuestas del buscador: `Rscript tests/medir_buscador.R --minimo 8 2>/dev/null | grep '^MRR'`, esperado `MRR (sobre las 10): 0.1869`. Baja desde T1 porque hay doce documentos más entre los que elegir; el orden es del encargo 5.
- **Lo que se vuelve a publicar se mira entero.** Con `--timeout=300`, `Rscript --no-init-file <A>/50_fotos.R <I>/fotos_s09 2>/dev/null | tail -1`, esperado `imágenes: 36 | sin encontrar: 0`. Se abren las 36. Cada aviso se ve antes de su texto y completo; nada queda apretado ni cortado; una orientación no se confunde con una norma. Lo que no calce va como duda, con el nombre de la página. La carpeta se deja: git la ignora, y la evaluación la mira.
- Al terminar, `rm -f <I>/50_parche_en_curso.patch`.
- En el log, como `pendiente`, lo que falta para publicar, cuando el titular lo ordene: `git fetch` y, si `origin/main` avanzó, unirlo antes; cambiar por el día de la publicación, si no es el 2027-01-02, la fecha de incorporación de D059, D060, D076, D105, D106, D107, D120, D126, D128, D130, D133, D196 y D227 en la lista maestra, la observación de D105 y la fila de «Últimos cambios»; y `git push origin main`.

**Fuera de este encargo, y por qué:** el protocolo de Integra, que no está publicado; el
texto digital de la 812 y el de los demás escaneos, que se piden a la Superintendencia; el
texto de los dos protocolos de JUNJI, que necesita su permiso escrito; la revisión de las
transcripciones, que es del equipo de convivencia; las reglas de orden que apuntan a la Ley
20.370 y al Dictamen 78, que el titular aprueba de a una; y el orden de los resultados, que
es del encargo 5.

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 6: C1, C2, C6 y C8)
- Rondas: 2 de 3 (1: dos revisores independientes, uno de conformidad y simulación y otro técnico adversarial; 2: uno nuevo, que cumplió los tres papeles y no vio la primera)
- Capa 1: resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0; --simular código 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 3
- Ronda 1: BLOQUEA 1, CORREGIR 20, MENOR 15
- Ronda 2: BLOQUEA 0, CORREGIR 8, MENOR 9
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 13
- Límite declarado: no se pudo correr en macOS ni con bash 3.2; lo miden H1 a H7 y el paso 1 de cada tarea. Lo transcrito se completó comparando con un segundo reconocimiento y mirando la imagen, y nadie de convivencia lo ha revisado. Los PDF de JUNJI y el Decreto 67 los leyó solo la sesión que redacta: los revisores no los tuvieron. Lo que se corrigió después de la ronda 2 no lo vio otro revisor: lo comprobó el ensayo completo, de la FASE 0 a la FASE R, que se repitió sobre la versión que se entrega y no dio ninguna diferencia
- Condición de la sesión: completa

El BLOQUEA de la ronda 1 preguntaba qué nombres propios quedan en los documentos que entran. Quedan los públicos: las firmas de un acto y la autoría de un libro que el documento cita. Los textos que lo explicaban se corrigieron, y el titular lo aprueba al lanzar (sección 3).

Controles positivos, medidos en la copia de prueba:

| comprobación | qué se plantó | qué dio |
|---|---|---|
| 🔒 1, `50_fiel_al_pdf.R` | una palabra cambiada, una sección borrada, una página transcrita con dos palabras de más y una ley con una letra de más | `ajenos: 2`, `letras de más o de menos: 2`, `distintas: 1`, `mismo texto: 32`, código 1 |
| 🔒 2, lo que cambia en `20_insumos/` | sin el filtro | `110` |
| 🔒 3 y FASE R, `50_auditoria.R` | un identificador borrado, un documento escondido en un tema, un aviso de orientación, una línea y un aviso de página quitados, y un artículo con dos palabras de más | `perdidas: 1`, `rotos: 2`, `16` de 17, `3` de 4, `47` de 48, `32` de 33 y `1771` de 1772, código 1 |
| 🔒 5, `50_gancho.sh` | un `.csv` en un commit suelto | `gancho: 1` |
| 🔒 6, las páginas en blanco | el PDF oficial, con esas páginas | `TRUE`: más de 10.000 letras |
| H7, `50_lectura.R` | una huella cambiada en la lista esperada | `iguales: 11`, código 1 |
| T4, `probar_secciones.R` | una nota que nadie llama, una llamada que no está y un título que no está en su página | las tres detienen la corrida y lo dicen |
| Instalar | un PDF ajeno o ausente, y la misma tarea dos veces | se detiene antes de tocar nada (ronda 1) |
| Deshacer | T5, T6 y T8 instaladas sin commit | `quedan: 0`, y los PDF vuelven a su origen (rondas 1 y 2) |
