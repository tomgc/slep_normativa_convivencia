# Encargo autónomo dirigido por meta: leyes bien leídas, al día y bien atribuidas

> El encargo 3 de la ruta, junto con la parte del 4 que viene de Ley Chile. El código y
> los datos ya están escritos y probados: viajan como nueve tareas que se instalan una
> por una, se comprueban en esta máquina y quedan listas para publicar.

## 0. Contrato

- **Meta:** que cada ley, decreto y código del sitio muestre su texto al día y sin notas ajenas, diga con qué versión rige, qué norma cambió cada artículo y a qué norma pertenece, y que se vea el texto que rige en los Servicios Locales en los seis artículos en que es otro; con nueve normas nuevas, sin perder una cita ya publicada, y listo para que el titular ordene publicarlo.
- **EXPEDIENTE:** `50_documentacion/encargos/202701/20270101_leyes_bien_leidas`; ORIGEN: ninguno
- **MARCO:** `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con macOS del titular, en la raíz de `slep_normativa_convivencia`, rama `main`. Con red. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11 a 19; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 4: C1, C6 y C8); anexo al final
- **PUSH:** no. Lo ordena el titular después de la evaluación: publicar deja 768 direcciones nuevas que otras personas podrán citar y que ya no se pueden cambiar. Los commits quedan en `main`, sin publicar, y la FASE R ensaya el envío
- **Grafo:** T1 → T2 → T3 → T4 → T5 → T6 → T7 → T8 → T9
- **PEDIDOS:** P3 y P11 completos; P18, qué ley modificó cada artículo y las notas explicativas que dicen algo que rige hoy, de los decretos 315 y 453 (las históricas quedan solo en los PDF guardados); P4, 11 de sus 25 textos; de P15, `MAX_BLOQUES_FICHA`; la hipótesis D5 del traspaso v06; y D8 en cuatro de sus siete normas (del Estatuto Docente, solo el aviso; las leyes 20.529 y 20.248 no están en el sitio y se comparan cuando se carguen)

En lo que sigue, `<EXP>` es el expediente, `<A>`, `<EXP>/anexos` e `<I>`,
`40_salidas/intermedios` (git la ignora).

**INSUMOS,** todos en `<A>`, salvo los PDF:

| archivo | qué es |
|---|---|
| `50_t1_….patch` a `50_t9_….patch` | el código, la curaduría y los documentos de cada tarea, sobre el commit `8349c49`, en cadena |
| `50_t<n>_datos.patch.gz` | los datos de `40_salidas/datos/` que genera esa tarea, comprimidos. T2 y T9 no traen |
| `50_archivos.txt` | los 34 PDF: su origen, su destino y su md5. Siete se copian de la misma carpeta del corpus; 27 se mueven desde `<I>/textos_por_cargar/`, donde los dejó la sesión anterior. El original de cada uno se guarda en `<I>/textos_cargados/` |
| `50_md5_por_tarea.txt` | el md5 de cada archivo cuando su tarea queda instalada |
| `50_instalar.sh`, `50_archivos.R` y `50_verificar.R` | instalan una tarea en el índice y la comparan con esa tabla |
| `50_deshacer.sh` | quita del índice y del disco una tarea instalada que se congela, y ninguna otra cosa |
| `50_pruebas.sh` | las pruebas del proyecto, en una línea |
| `50_fiel_al_pdf.R` y `50_en_otro_orden.txt` | comparan el texto que se publica con el de los PDF, sin usar el código del proyecto. La lista nombra los 37 textos con una tabla o un título que el PDF trae en columnas |
| `50_auditoria.R` | la segunda vía de las cifras, sobre el HTML construido |
| `50_fotos.R` | una imagen de cada lugar que la FASE R pide mirar |
| `50_0_entorno_esperado.txt` | lo que la sonda del entorno tiene que dar |
| `maquetas.html` | las cuatro maquetas que aprobó el titular |

**ALCANCE.** Cada tarea toca solo las rutas de sus filas en `50_md5_por_tarea.txt` y, si
mueve PDF, su origen en `<I>/textos_por_cargar/` y `<I>/textos_cargados/`. De todas, además: `<EXP>/` (menos este
archivo) y `50_documentacion/encargos/50_indice_encargos.md`. En la FASE 0, si existe,
`50_documentacion/andamios/registro_errores_sesion08.md`, que se commitea con el encargo.

**PRUEBAS.** `bash <A>/50_pruebas.sh`, con `medir.R --timeout=600`. Corre las que ya
existen, y cada tarea dice el resultado esperado. Miran `40_salidas/sitio`, así que el
pipeline va primero.

**Condiciones de detención.** Solo estas congelan algo:

1. Desde T3, las dos cifras de `citas` dejan de ser iguales y la causa no es la instalación → se congela esa tarea y las que siguen. Razón: publicado así, se rompen enlaces que otras personas ya copiaron, y eso no se arregla después.
2. `50_fiel_al_pdf.R` da un ajeno, una incompleta o un texto cambiado, y `50_verificar.R --tarea=T<n>` dice que los datos difieren de los de la tabla de md5 → se congela esa tarea y las que siguen. Razón: el sitio mostraría como texto de una norma algo que la norma no dice.
3. Falta uno de los PDF que una tarea mueve, o tiene otro md5 → se congela esa tarea y las que siguen. Razón: no se baja otro, porque Ley Chile rechaza programas y la versión podría no ser la comprobada.

Si `50_fiel_al_pdf.R` marca algo y los datos sí son los de la tabla (`50_verificar.R
--tarea=T<n>` da `difieren: 0`), lo distinto es cómo lee el PDF la biblioteca de esta
máquina: es una duda, no detiene. Esos mismos datos dieron cero con la biblioteca que usa
la publicación.

Una tarea que se congela después de instalarla se quita con
`bash <A>/50_deshacer.sh T<n>`, esperado `quedan: 0` al final de su última línea.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo:

- escribir en `20_insumos/` las rutas que trae la tabla de md5 y ninguna otra, entre ellas el reemplazo de 14 PDF por su versión sin notas;
- mover 27 PDF desde `<I>/textos_por_cargar/`, que es lo que hace `50_instalar.sh`; ninguno se borra;
- agregar `20_insumos/curaduria/modificaciones_ley_chile.json` a la lista de datos que se versionan (`50_documentacion/activa/50_datos_versionados_autorizados.md`) y su línea en `.gitignore`. Solo dice qué ley cambió cada artículo;
- devolver con `git restore -- <ruta>` un archivo de `40_salidas/datos/` que el pipeline acaba de regenerar y, con `50_deshacer.sh`, las rutas de una tarea que se congela;
- instalar en la biblioteca de R del usuario los paquetes que las pruebas pidan, y correr `npm ci`;
- borrar `<I>/sitio_base`, `<I>/sitio_roto` e `<I>/50_parche_en_curso.patch`, que crea este mismo encargo.

Nada más de esta clase.

## 1. Estado de partida

- El repositorio está en `8349c49`, igual a `origin/main`, con un solo archivo sin seguimiento, el registro de errores de la sesión (hipótesis, se mide en FASE 0 con H1 y H2).
- Los 27 PDF que se mueven están en `<I>/textos_por_cargar/` con el md5 de la tabla (hipótesis, se mide en FASE 0 con H6).
- El pipeline completo corre y no cambia ningún dato versionado (hipótesis, se mide en FASE 0 con H5). En la copia de prueba, en Linux con R 4.5.2, Quarto 1.9.38 y la misma biblioteca de lectura de PDF que usa la publicación (poppler 24.02), cada tarea se instaló sobre la anterior y los datos regenerados salieron iguales byte a byte.
- El sitio tiene 25 normas y 848 direcciones que alguien pudo citar, y el buscador resuelve 8 de las 10 consultas de evaluación (hipótesis, se mide en FASE 0 con H5).

## 2. Contexto

El sitio se construye con `00_run_all.R`, un script por paso en `30_procesamiento/`:
huella (`30_…`) → PDF a texto (`31_…`) → JSON por norma (`32_…`) → relaciones (`33_…`) →
páginas (`34_…`) → Quarto (`35_…`) → índice del buscador (`36_…`). `run_all()` corre todo;
`run_all(from = 34)`, desde las páginas. `40_salidas/datos/` se versiona; lo demás de
`40_salidas/`, no.

Lo que hace cada tarea, para poder explicar un resultado distinto:

- **T1.** El paso 31 reutilizaba el texto guardado en la máquina si el PDF no había cambiado, aunque hubiera cambiado la forma de leerlo. Ahora compara la huella completa con la que tenía al leerlo.
- **T2.** Las notas al margen de Ley Chile dicen qué ley cambió cada artículo. Se guardan como dato, leídas en Ley Chile el 2027-01-01, antes de que T3 quite los PDF que las traen. Siete de esos PDF se conservan en `20_insumos/normativa_con_notas/`, y una prueba compara con ellos lo guardado, nota por nota. Las demás normas no tienen un PDF con notas: lo suyo se leyó en el sitio (límite declarado).
- **T3.** Cambia 14 PDF por su versión sin notas y reconoce los encabezados de artículo que se perdían. Entran 166 anclas y ninguna se mueve. Los artículos que las leyes 19.979 y 20.845 transcriben a mitad de un párrafo siguen dentro del artículo que los trae (límite declarado). Se pierden tres relaciones que solo decían las notas; vuelven en T4 (hipótesis, se mide en T3 y T4).
- **T4.** Cada artículo dice su última modificación, y las normas que modifican a otra quedan relacionadas.
- **T5.** Catorce normas pasan de «Vigencia sin confirmar» a «Vigente, versión del…». La fecha sale del PDF, y la lista maestra tiene que decir la misma. La Ley 20.911 dice solo «Vigente», porque Ley Chile fecha su versión antes de su publicación (fuente: `50_t5_version_y_vigencia.patch`).
- **T6.** Entran nueve textos. La Ley 20.370 queda como histórica: rige su texto refundido, la Ley General de Educación. De los dos códigos se publica una selección (fuente: `50_t6_nueve_textos.patch`). Cambian las respuestas que se aceptan en cuatro consultas de evaluación, C01, C04, C05 y C10, porque el artículo que rige ahora está en la Ley General de Educación. El buscador resuelve las mismas ocho, con más normas entre las que elegir: entre el inicio y el final, C01, C05, C09 y C10 bajan de lugar y C04 y C06 suben (hipótesis, verificar con: `Rscript tests/medir_buscador.R --minimo 8`). El orden es del encargo 5.
- **T7.** El artículo que una ley transcribe para modificar a otra lleva el nombre de la otra, con un enlace al que rige. Donde termina lo transcrito y la ley sigue con sus propias órdenes, una línea lo dice.
- **T8.** Cinco artículos muestran también el texto que rige en los Servicios Locales, y se agrega uno que solo existe para ellos, el 4 bis de la Ley de Subvenciones (fuente: `50_t8_servicios_locales.patch`).
- **T9.** La documentación.

## 3. Decisiones del titular que rigen

| decisión | dónde se aplica |
|---|---|
| El encargo 3 reemplaza 14 PDF del corpus por su versión sin notas y guarda aparte los siete que las traen (2027-01-01) | T2 y T3 |
| Este encargo, con el de las circulares y los protocolos en fila, que parte cuando este se haya evaluado (2027-01-01) | el alcance |
| Los dos textos: el general y, debajo, el de los Servicios Locales con su rótulo; el Estatuto Docente, solo con un aviso (2027-01-01) | T8 |
| Del Código Penal, 73 artículos; del Procesal Penal, los artículos 173 a 178; la página lo dice y enlaza el código completo. Convivencia puede sumar otros después (2027-01-01) | T6; sumar uno es agregar su identificador a la curaduría |
| Las cuatro maquetas, y que leyes, decretos y códigos comprobados en Ley Chile digan «Vigente, versión del…»; los dictámenes y las circulares siguen como están (2027-01-01) | T4 a T8 |
| Publicar lo ordena el titular al final | `PUSH:` |
| Primero la lista maestra: la fila de un documento cambia en el mismo momento que el documento, y ningún script la escribe | T3, T6 y T8 |
| El texto legal no se corrige ni se resume; lo interpretativo no se publica sin firma | 🔒 1 y 4 |
| Un ancla publicada no cambia nunca | 🔒 3 |
| Nada irreversible dentro de un megaencargo | nada se publica, ningún PDF se borra y cada tarea se puede deshacer |
| El código que queda en el proyecto es R, sin rutas fijas | T1 a T9: ya viene escrito así; quien ejecuta no escribe código nuevo en el proyecto |
| Para toda interfaz, la guía de estilo gráfico es obligatoria; que respire y dé paz | T4 a T8: la comprueba `interfaz` |
| La dirección del sitio y quién autoriza publicar no se tocan ni se mencionan | todo el encargo |
| El repositorio es público: ni datos personales, ni credenciales, ni rutas de la máquina, ni los archivos de la tipografía gobCL | 🔒 5 |
| Todo lo que firma el Área va a su nombre, sin nombrar a la herramienta | commits, log y anexos |
| La carpeta `Claude outputs/` no se usa | no aplica: lo de trabajo va en `<I>` |

## 4. Invariantes (🔒)

Se miden en la FASE R, cada uno con su control, que también se corre. En esta tabla, `\|` es la barra vertical.

| 🔒 | por qué | comando y valor |
|---|---|---|
| 1. El texto que se publica es el de los PDF oficiales | El sitio cita normas; una letra distinta es un riesgo jurídico | `Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=8349c49 2>/dev/null`, `contra su PDF: 23 normas \| segmentos: 1378 \| seguidos: 1341 \| en otro orden: 37 \| ajenos: 0 \| incompletas: 0 \|\| mismo PDF: 11 \| mismo texto: 11`. Control: `Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=8349c49 --plantar 2>/dev/null \| tail -1 \| grep -o 'ajenos: [0-9]* . incompletas: [0-9]*'` da `ajenos: 2 \| incompletas: 2`. Si marca algo y los datos son los de la tabla de md5, es la duda de la sección 0 |
| 2. En `20_insumos/` cambia solo lo autorizado | Es la fuente legal y trabajo de personas | `git diff --name-only 8349c49 HEAD -- 20_insumos \| grep -vxFf <(cut -d'\|' -f2 <A>/50_md5_por_tarea.txt \| tr -d ' ') \| wc -l \| tr -d ' '`, `0`. Control: `git diff --name-only 8349c49 HEAD -- 20_insumos \| wc -l \| tr -d ' '` da `39` |
| 3. Toda cita publicada sigue funcionando | Otras personas las copiaron en sus documentos | dos medidas. `Rscript tests/inventario_anclas.R 2>/dev/null \| grep '^publicadas'`, `publicadas_que_resuelven: 1616 de 1616`. Y las de antes, una por una, en el HTML: `Rscript --no-init-file <A>/50_auditoria.R 2>/dev/null \| head -1`, `direcciones publicadas antes: 848 \| perdidas: 0`. Control: `Rscript --no-init-file <A>/50_auditoria.R --plantar 2>/dev/null \| head -1` da `direcciones publicadas antes: 848 \| perdidas: 1` |
| 4. Nada interpretativo se publica sin firma | Invariante del proyecto | `ls 40_salidas/sitio \| grep -c '^pieza'`, `0`. Control: `ls 40_salidas/sitio \| grep -c '^tema-'` da `17` |
| 5. Nada personal ni secreto queda en los commits | Ley de datos personales y credenciales | tres medidas. El ensayo del envío con el gancho, `git push --dry-run origin HEAD >/dev/null 2>&1; echo $?`, `0`; control, el mismo ensayo con un archivo de datos plantado en un commit suelto, que no toca la rama ni el disco: `b=$(echo 'a,b' \| git hash-object -w --stdin); t=$( (git ls-tree HEAD; printf '100644 blob %s\tplantado.csv\n' "$b") \| git mktree); c=$(git commit-tree "$t" -p HEAD -m control); git push --dry-run origin "$c:refs/heads/main" >/dev/null 2>&1; echo $?` da `1`. Los archivos de tipografía, `git ls-files \| grep -ciE '[.](otf\|ttf\|woff2?)$'`, `0`; control: `git ls-files \| grep -cE '[.]css$'` da `2`. Las rutas de la máquina en lo que se agrega, `git diff 8349c49 HEAD \| grep -a '^+' \| grep -caF "$HOME"`, `0`; control: `printf '+%s\n' "$HOME" \| grep -cF "$HOME"` da `1` |

## 5. FASE 0

Los pasos del marco, sección 5. En el paso 3 entra también
`50_documentacion/andamios/registro_errores_sesion08.md`, si existe. En el paso 4, con `medir.R` y en el orden en que están escritas:

- **H1:** `git branch --show-current; git diff --name-only 8349c49 HEAD -- $(grep -v '^#' <A>/50_md5_por_tarea.txt | cut -d'|' -f2 | sort -u) | wc -l | tr -d ' '`, esperado `main / 0`: nadie cambió lo que las tareas tocan. Si no es `0`, se instala igual; donde un parche no calce, `50_instalar.sh` no cambia nada y deja el parche en `<I>/50_parche_en_curso.patch`. Se resuelve con `git apply --3way --index <I>/50_parche_en_curso.patch`, `Rscript --no-init-file <A>/50_archivos.R --tarea=T<n> --instalar` y `git add` de las rutas que esa línea imprime, y queda como duda.
- **H2:** `git status --porcelain --untracked-files=all | grep -v 50_log.md | wc -l | tr -d ' '`, esperado `0`, después del commit del paso 3.
- **H3:** la sonda: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt | tail -1`, esperado `comparadas: 4 | difieren: 0`. La versión mínima de la consola para este modelo es la 2.1.354.
- **H4:** `Rscript -e 'if (!requireNamespace("chromote", quietly = TRUE)) install.packages("chromote", repos = "https://cloud.r-project.org"); cat(file.exists(chromote::find_chrome()))' 2>/dev/null`, esperado `TRUE`, antes de la línea base. Sin Chrome, la prueba de la interfaz no corre aquí: queda como «no medible», con una duda, y el resto sigue, porque la publicación la corre antes de reemplazar el sitio.
- **H5:** la línea base, con `--timeout=600`. Si falta `node_modules/`, antes `npm ci`. `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?; bash <A>/50_pruebas.sh`, esperado `0 / 0 / anclas: 0 | curaduria: 0 | lista: sin contradicciones | citas: 848 de 848 | buscador: 8 de 10 | interfaz: 0`. Después, `rm -rf <I>/sitio_base; cp -R 40_salidas/sitio <I>/sitio_base`.
- **H6:** `for t in T2 T3 T6 T8; do Rscript --no-init-file <A>/50_archivos.R --tarea=$t --comprobar 2>/dev/null; echo $?; done`, esperado `0 / 0 / 0 / 0`. Con un `1`, la detención 3.

## 6. Tareas

Todas siguen el mismo orden, y cada una deja el sitio funcionando:

1. `bash <A>/50_instalar.sh T<n> 2>/dev/null`, esperado `instalada: T<n> | comparados: <n> | difieren: 0`, con el número de la tabla.
2. El pipeline que dice la tabla, con `medir.R --timeout=600`, `Rscript -e 'source("00_run_all.R"); run_all(<…>)' > /dev/null 2>&1; echo $?`, esperado `0`; y `git diff --quiet; echo $?`, esperado `0`: lo regenerado es igual a lo que trajo la tarea. Con `1`, el pipeline da otro dato en esta máquina: se lee `git diff`, se diagnostica la causa, queda como duda y se deja lo que trajo la tarea (`git restore -- <ruta>`), que es lo que la publicación va a comparar.
3. Sus comprobaciones propias, aquí abajo.
4. Su commit, con `git commit -m '<asunto>'` sobre lo que quedó en el índice, después de mirar que `git diff --cached --name-only` es la lista de la tabla. Va sin `-- <rutas>`, porque el índice ya es exactamente esa lista.

Dos tareas intercalan un paso: T1 mide una vez entre el 1 y el 2, y T9 pone su fecha entre
el 2 y el 3. Si una tarea se congela, los esperados de la FASE R son los de la última que se
completó.

Las PRUEBAS corren desde T3. En T1 la regresión es la comparación del sitio entero, que es
más estricta, y T2 agrega un archivo que nada lee todavía.

| tarea | archivos | pipeline | asunto del commit |
|---|---|---|---|
| T1 | 4 | `run_all()` | `fix(lectura): cambiar la forma de leer vuelve a leer los documentos` |
| T2 | 14 | ninguno | `feat(modificaciones): que ley modifico cada articulo, desde las notas de ley chile` |
| T3 | 38 | `run_all()` | `fix(corpus): catorce normas sin notas al margen y todo encabezado de articulo con ancla` |
| T4 | 33 | `run_all(from = 32)` | `feat(paginas): ultima modificacion de cada articulo y relaciones de modificacion` |
| T5 | 33 | `run_all(from = 32)` | `feat(vigencia): vigente con su version en catorce normas comprobadas` |
| T6 | 62 | `run_all()` | `feat(corpus): nueve textos de ley chile y la ley 20370 como historica` |
| T7 | 17 | `run_all(from = 32)` | `feat(atribucion): cada articulo transcrito dice de que norma es` |
| T8 | 27 | `run_all()` | `feat(servicios locales): los seis articulos en que rige otro texto` |
| T9 | 6 | `run_all(from = 34)` | `docs(proyecto): readme, contrato, ruta y decision al dia` |

### T1: una lectura nueva se nota

ALCANCE: las rutas de T1 en la tabla de md5.

El mismo comando entre el paso 1 y el 2, y otra vez después del 2. El primero es su control:
`Rscript -e 'source("00_run_all.R"); run_all(only = 31)' 2>&1 | grep -o '[0-9]* reutilizados'`.
Antes, `0 reutilizados`: nada de lo guardado aquí se leyó con la huella nueva. Después,
`25 reutilizados`. Y que el sitio no cambió:
`diff -rq -x pagefind -x sitemap.xml <I>/sitio_base 40_salidas/sitio | wc -l | tr -d ' '`, esperado `0`.

### T2: qué ley modificó cada artículo

ALCANCE: las rutas de T2 en la tabla de md5.

- `Rscript tests/probar_modificaciones.R 2>/dev/null | tail -1`, esperado `fallas: 0`. Compara cada fecha de publicación que traen las notas de los siete PDF con lo guardado.

Sin conducta nueva: nada del pipeline lee todavía ese archivo.

### T3: el texto sin notas y todos los artículos

ALCANCE: las rutas de T3 en la tabla de md5 y los 14 PDF de origen.

- PRUEBAS, esperado `anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | lista: sin contradicciones | citas: 1014 de 1014 | buscador: 8 de 10 | interfaz: 0`.
- `Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=8349c49 2>/dev/null`, esperado `contra su PDF: 14 normas | segmentos: 780 | seguidos: 760 | en otro orden: 20 | ajenos: 0 | incompletas: 0 || mismo PDF: 11 | mismo texto: 11`. «En otro orden» son tablas y el título de la ficha, que el PDF trae en columnas.
- Que no queda una nota dentro del texto: `git grep --cached -hoE 'D\.O\.( |\\n)[0-9]{2}\.[0-9]{2}\.[0-9]{4}' -- '40_salidas/datos/normas/l*' '40_salidas/datos/normas/d[ft]*' | wc -l | tr -d ' '`, esperado `0`. Control: `git grep -hoE 'D\.O\.( |\\n)[0-9]{2}\.[0-9]{2}\.[0-9]{4}' 8349c49 -- '40_salidas/datos/normas/l*' '40_salidas/datos/normas/d[ft]*' | wc -l | tr -d ' '` da `533`; las otras dos de las 535 traen un salto de línea en el medio.

### T4: la última modificación

ALCANCE: las rutas de T4 en la tabla de md5.

- PRUEBAS, lo mismo que en T3.
- `Rscript -e 'r <- jsonlite::read_json("40_salidas/datos/relaciones.json"); cat(r[["n_relaciones"]], unlist(r[["por_tipo"]]))'`, esperado `562 2 2 8 48 502`. En T3 eran 554: vuelven, entre las ocho de modificación, las tres que solo decían las notas.

### T5: la versión y la vigencia

ALCANCE: las rutas de T5 en la tabla de md5.

- PRUEBAS, lo mismo que en T3.
- `Rscript -e 'e <- vapply(jsonlite::read_json("40_salidas/datos/catalogo.json")[["normas"]], function(n) n[["vigencia"]][["estado"]], ""); cat(sum(e == "sin_confirmar"), sum(e == "sustituido"), sum(e == "sin_efecto"), sum(e == "anterior"), sum(e == "vigente"))'`, esperado `7 1 2 1 14`.

### T6: nueve textos

ALCANCE: las rutas de T6 en la tabla de md5 y los nueve PDF de origen.

- PRUEBAS, lo de T3 con `citas: 1615 de 1615`.
- El comando de estados de T5, esperado `6 2 2 1 23`.
- El comando de 🔒 1, esperado `contra su PDF: 23 normas | segmentos: 1372 | seguidos: 1336 | en otro orden: 36 | ajenos: 0 | incompletas: 0 || mismo PDF: 11 | mismo texto: 11`.

### T7: cada artículo, a su norma

ALCANCE: las rutas de T7 en la tabla de md5.

- PRUEBAS, lo de T6 con `atribucion: 0` después de `encabezados`.
- `grep -c 'Artículo 16 B de la Ley General de Educación' 40_salidas/sitio/ley_21809_convivencia_educativa.html`, esperado `1`; en `<I>/sitio_base` da `0`.

### T8: los Servicios Locales

ALCANCE: las rutas de T8 en la tabla de md5 y los cuatro PDF de origen.

- PRUEBAS, esperado `anclas: 0 | curaduria: 0 | modificaciones: 0 | encabezados: 0 | atribucion: 0 | locales: 0 | lista: sin contradicciones | citas: 1616 de 1616 | buscador: 8 de 10 | interfaz: 0`.
- Que la prueba de la interfaz ve si las dos líneas bajo un artículo quedan apretadas, en dos pasos. El primero prepara una copia rota, sin la regla que las separa, y va sin `medir.R`, porque borra: `rm -rf <I>/sitio_roto; cp -R 40_salidas/sitio <I>/sitio_roto; perl -ni -e 'print unless /linea \+ \.linea/' <I>/sitio_roto/estilo.css`. El segundo la mide: `Rscript tests/medir_interfaz.R --sitio <I>/sitio_roto 2>/dev/null | tail -1`, esperado `fallas: 1`.

### T9: la documentación

ALCANCE: las rutas de T9 en la tabla de md5.

- Después del paso 2 y antes del commit, la fecha de hoy en la fila nueva de «Últimos cambios»: `perl -pi -e "s/AAAA-MM-DD/$(date +%F)/" CLAUDE.md; git diff CLAUDE.md | grep -c "^+. $(date +%F) . Sesión 8"`, esperado `1`. El commit lleva `git add -- CLAUDE.md` antes.
- PRUEBAS, lo mismo que en T8.
- `50_documentacion/activa/ESTADO.md`, el registro de pendientes y `50_documentacion/estructura/estructura_actual.md`, que no conoce las dos carpetas nuevas de `20_insumos/`, no se tocan: los actualiza el cierre de la sesión.

## 7. Cierre

FASE R completa y FASE L, como dice el marco. La FASE R parte con el sitio construido de
cero sobre el commit final, porque lo demás lo lee: `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?`, esperado `0 / 0`. Después:

- La segunda vía de la instalación: `Rscript --no-init-file <A>/50_verificar.R --tarea=final 2>/dev/null | sed 's/ | esperado.*//'`, esperado `difiere | CLAUDE.md / comparados: 106 | difieren: 1`. Es la única distinta, por la fecha de T9.
- La segunda vía de las cifras, que lee el HTML construido: `Rscript --no-init-file <A>/50_auditoria.R 2>/dev/null`, esperado `direcciones publicadas antes: 848 | perdidas: 0 / enlaces internos: 3098 | rotos: 0 / páginas de tema: 17 | con todas sus normas: 17 / páginas que dicen su versión: 22 | con la fecha de su PDF: 22 | vigentes sin fecha: 1 / artículos con última modificación: 629 | la más reciente de Ley Chile: 629 / notas de Ley Chile dentro del texto: 0 | artículos de otra norma: 64 / textos de los Servicios Locales: 6 | selecciones: 2`.
- El lugar de las respuestas del buscador: `Rscript tests/medir_buscador.R --minimo 8 2>/dev/null | grep '^MRR'`, esperado `MRR (sobre las 10): 0.1599`. Al partir es 0,1633 (fuente: medido el 2027-01-01 en la copia de prueba, sobre `8349c49`).
- **Lo que se vuelve a publicar se mira entero.** `Rscript --no-init-file <A>/50_fotos.R <I>/fotos 2>/dev/null | tail -1`, esperado `imágenes: 16 | sin encontrar: 0`. Se abren las dieciséis y se miran contra `maquetas.html` (la forma, no el ejemplo) y, las de un artículo, contra su PDF. Lo que no calce va como duda, con el nombre de la página. La carpeta se deja: git la ignora, y la evaluación la mira.
- Al terminar, se borran `<I>/sitio_base`, `<I>/sitio_roto` e `<I>/50_parche_en_curso.patch`.
- En el log, como `pendiente`, lo que falta para publicar, cuando el titular lo ordene: `git fetch` y, si `origin/main` avanzó, unirlo antes; cambiar por el día de la publicación, si no es el 2027-01-01, la fecha de incorporación de D019, D021, D034, D037, D142, D143, D144, D149 y D176 en la lista maestra; y `git push origin main`.

**Fuera de este encargo, y por qué:** las circulares, los dictámenes y los protocolos de
las cuatro rutas (el segundo encargo, que espera la evaluación de este); el texto completo
del Estatuto Docente en los Servicios Locales (ninguno de sus dos textos sirve completo, y
cotejarlos es de convivencia y del área jurídica); el orden de los resultados (encargo 5);
las tablas que el PDF trae en columnas, que se siguen leyendo en desorden y cuya página
enlaza el PDF; los artículos que una ley transcribe a mitad de un párrafo; y los otros tres
puntos de P15, limpiezas internas que no cambian lo que se ve: esperan a los encargos 5 y 6,
que reescriben esas partes.

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 4: C1, C6 y C8)
- Rondas: 2 de 3 (1: dos revisores independientes, uno de conformidad y simulación y otro técnico adversarial; 2: uno nuevo, que cumplió los tres papeles y no vio la primera)
- Capa 1: resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0; --simular código 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 3
- Ronda 1: BLOQUEA 0, CORREGIR 30, MENOR 16
- Ronda 2: BLOQUEA 0, CORREGIR 6, MENOR 7
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 1
- MENOR abiertos: R2-10: la estimación sale de la tabla de calibración, como manda el protocolo, pero solo los comandos sumaron unos 15 minutos en la copia de prueba, así que es probable que pase de 19
- Puntos de elección resueltos (niveles 2 y 3): 9
- Límite declarado: no se pudo correr en macOS ni con bash 3.2; lo miden H1 a H6 y el paso 1 de cada tarea. Las modificaciones de las normas sin PDF con notas se leyeron en Ley Chile y no tienen segunda fuente. Lo que se corrigió después de la ronda 2 no lo vio otro revisor: lo comprueban las pruebas del proyecto y el ensayo completo, de la FASE 0 a la FASE R, que se repitió sobre la versión que se entrega
- Condición de la sesión: completa

Controles positivos, medidos en la copia de prueba:

| comprobación | qué se plantó | qué dio |
|---|---|---|
| 🔒 1, `50_fiel_al_pdf.R` | una palabra cambiada, un artículo con las palabras al revés, un artículo borrado y otro cortado | `ajenos: 2`, `incompletas: 2`, código 1 |
| 🔒 2, lo que cambia en `20_insumos/` | sin el filtro | `39` |
| 🔒 3 y FASE R, `50_auditoria.R` | un identificador borrado, una norma escondida en un tema, una fecha corrida, una modificación cambiada y una nota dentro del texto | `perdidas: 1`, `rotos: 2`, `16` de 17, `21` de 22, `628` de 629 y una nota, código 1 |
| 🔒 5, el ensayo del envío | un `.csv` en un commit suelto | código 1, por la regla R1 del gancho |
| T1, la lectura nueva | lo guardado con la huella anterior | `0 reutilizados`; después, `25` |
| T3, las notas dentro del texto | los datos de `8349c49` | `533` |
| T6, las páginas de tema | el tipo «código» sin su lugar en las páginas de tema | la corrida se detiene y lo dice |
| T7, dónde termina lo transcrito | la hoja de estilo sin el aire de esa línea | `fallas: 1` |
| T8, la prueba de la interfaz | la hoja de estilo sin la regla que separa las dos líneas | `fallas: 1` |
| Instalar | un PDF ajeno en el destino | `hay cambios sin guardar en: …`, y nada cambia |
| Deshacer | T4 y T6 instaladas sin commit | `quedan: 0`, y los nueve PDF vuelven a su origen |
