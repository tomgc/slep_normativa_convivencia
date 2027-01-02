# `20_insumos/normativa/` — corpus normativo

🔒 **Read-only.** Estos PDF son la fuente legal de verdad del proyecto. El
pipeline solo los lee; nunca se editan, se regeneran ni se recomprimen. Hay una
excepción, `orientacion_desregulacion_autismo.pdf`, que tiene páginas en blanco:
el motivo está en «Documentos incorporados el 2027-01-02».

Todos provienen de fuentes oficiales: Biblioteca del Congreso Nacional (leyes,
DFL y decretos supremos), Ministerio de Educación y Superintendencia de
Educación (circulares, resoluciones exentas y dictámenes).

---

## Excepción declarada a `POLITICA_PROYECTO.md` §1.2.4

La política dice que los datos crudos heredados de fuentes externas **conservan
su nombre original**, y manda documentar la excepción en el README. Esta es la
excepción: aquí los insumos **sí se renombran**, por decisión del equipo en la
sesión del 2026-08-25.

**Por qué.** Los nombres de origen (`22.  REX 482 INSTRUCCIONES REGLAMENTOS.pdf`)
llevan un número de orden que no significa nada fuera de la carpeta que los
recibió, espacios dobles, tildes y mayúsculas. El pipeline deriva de este nombre
tres campos del JSON y del sitio (`tipo`, `numero`, `slug`), y esos campos
terminan en la URL pública de cada norma. Un nombre canónico
`snake_case` sin tildes es lo que hace que la URL sea estable y citable, y que
agregar una norma nueva no exija tocar código.

**Qué se preserva.** La tabla de abajo es la trazabilidad completa: nombre
original, nombre canónico y md5. El md5 permite verificar en cualquier momento
que el renombre no alteró un solo byte del documento; se midió antes y después
del movimiento y coincidió en los 24 archivos.

---

## Tabla de equivalencias

| Nombre original | Nombre canónico | Págs. | Capa de texto | md5 |
|---|---|---:|:---:|---|
| `01. 20370 LGE.pdf` | `ley_20370_general_educacion.pdf` | 32 | si | `9cce250b79be4589230494092f3c0824` |
| `02. 20536 VIOLENCIA ESCOLAR.pdf` | `ley_20536_violencia_escolar.pdf` | 3 | si | `8eb272ea6937cb37f8f0ab5c152d97fb` |
| `03. 20845 INCLUSION SEP.pdf` | `ley_20845_inclusion_escolar.pdf` | 56 | si | `37db6c0f310d02eba3a0c87ca25cd071` |
| `04. 20911 FORMACIÓN CIUDADANA.pdf` | `ley_20911_formacion_ciudadana.pdf` | 3 | si | `1bd819073a4ac1622d4d33af5377620c` |
| `05. 19979 JEC.pdf` | `ley_19979_jornada_escolar_completa.pdf` | 22 | si | `52b8b63b0d27ddbab493e809ed6b5754` |
| `06. 21545 LEY TEA.pdf` | `ley_21545_tea.pdf` | 9 | si | `85b75140d4091151236117407ab51955` |
| `07. 21430 PROTECCIÓN Y DERECHOS NIÑEZ.pdf` | `ley_21430_garantias_ninez.pdf` | 41 | si | `3c9b0f591769ada5be42677531e17419` |
| `08. 21801 CELULARES.pdf` | `ley_21801_celulares.pdf` | 4 | si | `d13f800d35a4e30934d4234b5e41b48a` |
| `23. 21809 LEY DE CONVIVENCIA.pdf` | `ley_21809_convivencia_educativa.pdf` | 30 | si | `b50d8dfc1b57d4abc640710dab087078` |
| `09. DLF 315 PÉRDIDA RO.pdf` | `dfl_315_perdida_reconocimiento_oficial.pdf` | 28 | si | `c1e73c44b614fdfde4281d9936011483` |
| `10. DFL 1 MINEDUC ESTATUTO ASISTENTES.pdf` | `dfl_1_estatuto_asistentes_educacion.pdf` | 96 | si | `ef06d576613e2923cd31d2679bde9e55` |
| `11. DTO 215 UNIFORME.pdf` | `dto_215_uniforme_escolar.pdf` | 4 | si | `eef9409a2da5bcd0d3c98415509500f1` |
| `12. DTO 24 CONSEJOS ESCOLARES.pdf` | `dto_24_consejos_escolares.pdf` | 6 | si | `ab6ae7d78a26b866e1230db5fc5e03b0` |
| `13. DTO 453 ESTATUTO PROFESIONALES DE LA EDUCACION.pdf` | `dto_453_estatuto_docente.pdf` | 56 | si | `8d9ec3e5a6bcd9b52f758c27e4277041` |
| `14. DTO 565 CGPMA.pdf` | `dto_565_centros_padres_apoderados.pdf` | 7 | si | `f45241109e5126acf197fcd8367eec00` |
| `15. CIRULAR 193 EMBARAZOS.pdf` | `circular_193_estudiantes_embarazadas.pdf` | 16 | **no** | `91a0bb6ca82ba46064752c2e9a023ad8` |
| `16. CIRCULAR 586 LEY TEA.pdf` | `circular_586_tea.pdf` | 1 | **no** | `ece5c0fccfb802be65fc10cd49fc4429` |
| `17. CIRCULAR 812 IDENTIDAD DE GÉNERO.pdf` | `circular_812_identidad_genero.pdf` | 10 | **no** | `26187828e3bcad20400fa40ee86680b1` |
| `18. REX 181 CELULARES.pdf` | `rex_181_celulares.pdf` | 1 | si | `a8a536f93e9d1d32730d3b909c57b79b` |
| `22.  REX 482 INSTRUCCIONES REGLAMENTOS.pdf` | `rex_482_instrucciones_reglamentos_internos.pdf` | 1 | si | `947a35e02f386692a0d0a41aee06f364` |
| `19. DICTÁMENES 52 Y 77 EXPULSION.pdf` | `dictamen_52_77_expulsion.pdf` | 8 | si | `69d5c91d949fd664f85e1b78dbf4bf37` |
| `20. DICTÁMEN 065 REVISIÓN DE MOCHILAS.pdf` | `dictamen_065_revision_mochilas.pdf` | 6 | si | `637a11c73e0008858aba6b28411a1e9d` |
| `21. DICTÁMEN 71 EXPULSIONES Y CANCELACIONES DE MATRÍCULA.pdf` | `dictamen_71_expulsion_cancelacion_matricula.pdf` | 8 | si | `8cd1aada39ab7bc49c9e21da73335245` |
| `482 REGLAMENTOS.pdf` | `rex_482_reglamentos_b.pdf` | 48 | **no** | `fb6d0ed59ea2e9fbe374c06bffa0b381` |

**Suma de control del conjunto** (md5 de la concatenación ordenada de los 24
md5): `c1a2bdac9f0f5da37745f03ac5f53076`. Idéntica antes y después del
movimiento del 2026-08-25.

---

## Documentos reemplazados el 2027-01-01

Catorce documentos de Ley Chile se cambiaron por su versión **sin notas al margen**: al
leer el PDF, las notas se mezclaban con el articulado. En doce es la misma versión de la
norma; en el Decreto 315 y en el Estatuto Docente, además, es una más nueva. El nombre
no cambia, porque es la dirección de una página ya publicada. Los siete archivos que
traían notas quedan en `20_insumos/normativa_con_notas/`. Los md5 de la tabla de arriba son
los de la carga original; los vigentes están aquí y en la lista maestra
(`50_documentacion/activa/50_lista_maestra_documentos.csv`).

| Documento | Versión | Págs. | md5 vigente |
|---|---|---:|---|
| `dfl_1_estatuto_asistentes_educacion.pdf` | 2026-07-01 | 66 | `379c0c8bc98fd08e9173a44d5753f88e` |
| `dfl_315_perdida_reconocimiento_oficial.pdf` | 2026-03-03 | 20 | `bfbe0468770ac17d9947d3c1478a4281` |
| `dto_215_uniforme_escolar.pdf` | 2009-10-08 | 4 | `e8077145a42fe44f2e42c60ed0a82b64` |
| `dto_24_consejos_escolares.pdf` | 2016-03-29 | 5 | `d512c4f052045530c434a0c68ea923d4` |
| `dto_453_estatuto_docente.pdf` | 2022-03-07 | 41 | `bdccfe8087415cca3cb66c0bd39f2c39` |
| `dto_565_centros_padres_apoderados.pdf` | 1996-01-19 | 6 | `c7a12584c6f4ab09e4b0149c65c88e96` |
| `ley_19979_jornada_escolar_completa.pdf` | 2026-07-01 | 17 | `30b6918d15d757dbb9eea372fb6a3789` |
| `ley_20536_violencia_escolar.pdf` | 2011-09-17 | 3 | `04f519c5137751c158ab84abce04eed1` |
| `ley_20845_inclusion_escolar.pdf` | 2019-04-25 | 41 | `aa33bda83bec788a19e656c308740192` |
| `ley_20911_formacion_ciudadana.pdf` | 2016-03-03 | 3 | `43ce1c47dc3513c4dbec6c19e9995ef0` |
| `ley_21430_garantias_ninez.pdf` | 2022-03-15 | 41 | `6c36e186f637276082320fa25092319a` |
| `ley_21545_tea.pdf` | 2023-03-10 | 9 | `cda7d5adf93687886c6531d4dd66a824` |
| `ley_21801_celulares.pdf` | 2026-02-11 | 4 | `fb68fa782738d9f61b95769c322fbe05` |
| `ley_21809_convivencia_educativa.pdf` | 2026-07-01 | 30 | `391ac32794fbcd8f03b8b3f488763d09` |

La fecha de la Ley 20.911 es la que trae su PDF, y es un error de Ley Chile: la ley se
promulgó el 28 de marzo de 2016 y se publicó el 2 de abril.

---

## Documentos incorporados el 2027-01-01

Nueve textos de Ley Chile, todos sin notas al margen y con texto digital. De los dos
códigos el PDF está completo y el sitio publica solo los artículos que declara
`20_insumos/curaduria/metadatos_curados.json` (`seleccion`).

| Documento | Versión | Págs. | md5 |
|---|---|---:|---|
| `codigo_penal.pdf` | 2026-12-18 | 151 | `7c331970b3d917869298c58fe4b82da0` |
| `codigo_procesal_penal.pdf` | 2026-10-16 | 133 | `cc8c79a0f5ac3fac5ad63b1bfa826821` |
| `dfl_2_ley_general_educacion.pdf` | 2026-08-12 | 57 | `a67c97652995ab4c0082fff8a1a2c682` |
| `dfl_2_subvenciones.pdf` | 2026-08-12 | 46 | `ca7ceee69f47f9b07dceeab42a16da9c` |
| `ley_19968_tribunales_familia.pdf` | 2026-07-22 | 69 | `1e7be15956703a222dcdfc3aff7088fa` |
| `ley_21057_entrevistas_ninez.pdf` | 2026-04-02 | 15 | `3ad0075ef4b2dbe47c69c0c8e5c91a72` |
| `ley_21128_aula_segura.pdf` | 2018-12-27 | 3 | `0263e7019976281eee2ddb34b072d601` |
| `ley_21643_acoso_trabajo.pdf` | 2025-01-03 | 11 | `ec2b8ffeeac6c4fc6093d3392813c43b` |
| `ley_21827_seguridad_orden_respeto.pdf` | 2026-08-12 | 5 | `8d09cef913ee321c1fa0622c0678e900` |

---

## Documentos incorporados el 2027-01-02

Los textos que faltaban de las cuatro rutas del piloto. Cinco son escaneos, el Dictamen 75
trae un texto que ya venía de un reconocimiento automático, y tres páginas de la 707 también.

| Documento | Págs. | md5 |
|---|---:|---|
| `circular_586_autismo.pdf` | 26 | `810eee87c0b5ecf6530c9aaa0757ea1f` |
| `circular_707_no_discriminacion.pdf` | 44 | `5776417f2308a515a72b5e25397c99ff` |
| `dictamen_075_situacion_economica.pdf` | 10 | `96a00652e7dd498a9523facf17cab8d5` |
| `orientacion_desregulacion_autismo.pdf` | 62 | `c85ddd146236b1de7d5ed3b9b58bd024` |
| `orientacion_ley_21809.pdf` | 15 | `14f608616fefb4255bd9363f8152fb8f` |
| `rex_594_salidas_pedagogicas_parvularia.pdf` | 3 | `b7e9b70fa1ba3e5bf4b2c26acb6abbea` |
| `rex_651_baja_matricula_parvularia.pdf` | 6 | `707bd9fa01b863512a8fb8472cf30aa1` |
| `rex_808_revision_mochilas.pdf` | 11 | `d3501119e71e794634885480785acece` |
| `rex_852_reglamentos_internos.pdf` | 25 | `dc6d8920ba9efd6154e0e8e1f355e752` |
| `rex_860_reglamentos_parvularia.pdf` | 32 | `ebd255a04b9a26d9c81a2a30b0756060` |

**`circular_193_estudiantes_embarazadas.pdf` se cambió por la resolución completa,** de 18
páginas (`ad47dd1982e6cdf0deb5d03cfdfc308a`). El de 16 traía solo la circular, que es el mismo
texto: sus páginas conservan su dirección.

**`orientacion_desregulacion_autismo.pdf` no es el archivo oficial tal cual.** Sus créditos
dicen algo personal de quienes participaron, así que esa página va en blanco. También van en blanco el
índice, el anexo (un extracto de un libro de otra institución) y la bibliografía: son las
páginas 2 a 4 y 51 a 62. El oficial, completo, está en la dirección que da la ficha, y su huella
(`e107d00601868c54bfad2c1517181eae`), en la lista maestra (D120).

**Los dos protocolos de JUNJI no están aquí:** piden permiso escrito para reproducirlos. El
sitio publica su ficha.

---

## Documentos sin capa de texto

De los 24 primeros, cuatro PDF son escaneos de imagen: `pdftools::pdf_text()` devuelve **cero**
caracteres alfabéticos sobre ellos. Los cinco que se sumaron el 2027-01-02 son `rex_594`,
`rex_651`, `rex_808`, `rex_852` y `rex_860`.

| Canónico | Págs. | Qué es |
|---|---:|---|
| `circular_193_estudiantes_embarazadas.pdf` | 18 | Circular 193, estudiantes embarazadas, madres y padres |
| `circular_586_tea.pdf` | 1 | Circular 586, ley TEA |
| `circular_812_identidad_genero.pdf` | 10 | Circular 812, derechos de niñas, niños y estudiantes trans |
| `rex_482_reglamentos_b.pdf` | 48 | Cuerpo de la Circular 482 sobre reglamentos internos |

Desde el **2026-08-25** esos cuatro tienen transcripción automática, generada por
`00_ocr_documentos.R` y depositada en `20_insumos/ocr/<slug>/pagina_NNN.txt`, una
página por archivo. Esa transcripción está en estado `ocr_pendiente_revision`:
**no es cita textual** y el sitio lo declara junto al enlace al PDF y sobre el
texto. La condición la fijó el equipo al autorizar el OCR: un texto legal
reconocido por máquina y sin revisar es *plausible pero no verificado*, y este
sitio se lee para tomar decisiones que afectan a estudiantes.

El procedimiento de revisión, página por página, está en el README de la raíz.
Solo una persona del equipo mueve un documento a `ocr_revisado`, editando
`20_insumos/curaduria/metadatos_curados.json`.

---

## Veredicto sobre el presunto duplicado 482

El encargo anticipaba que `22.  REX 482 INSTRUCCIONES REGLAMENTOS.pdf` y
`482 REGLAMENTOS.pdf` fueran el mismo archivo. **No lo son**, medido el
2026-08-25:

| | `22.  REX 482 …` | `482 REGLAMENTOS.pdf` |
|---|---|---|
| md5 | `947a35e02f386692a0d0a41aee06f364` | `fb6d0ed59ea2e9fbe374c06bffa0b381` |
| Tamaño | 25.302 bytes | 15.570.204 bytes |
| Páginas | 1 | 48 |
| Capa de texto | sí (1.297 caracteres) | no (0 caracteres) |

Son documentos complementarios: el primero es la **resolución exenta N° 482 de
2018**, el acto administrativo de una página que aprueba la circular; el segundo
es el **cuerpo de la circular** aprobada, escaneado. Se conservan los dos, con
los nombres `rex_482_instrucciones_reglamentos_internos.pdf` y
`rex_482_reglamentos_b.pdf` respectivamente. La autorización de `rm` del encargo
estaba condicionada a md5 idéntico y por lo tanto **no se ejerció**.

---

## Agregar una norma nueva

1. Dejar el PDF en esta carpeta con nombre canónico
   `<tipo>_<numero>_<materia>.pdf`, donde `<tipo>` es uno de `ley`, `dfl`,
   `dto`, `circular`, `rex`, `dictamen` (los que declara `TIPOS_NORMA` en
   `10_utils/10_configuracion.R`). Un código no lleva número: `codigo_penal.pdf`. Tampoco
   una `orientacion` ni un `protocolo`.
   Una ley, un decreto o un código se baja de Ley Chile **sin notas al margen**.
2. Agregar su fila a la tabla de equivalencias de arriba, con el md5.
3. Correr `Rscript -e 'source("00_run_all.R"); run_all()'` desde la raíz.
4. Revisar las marcas `# REVISAR` que el pipeline haya dejado en el JSON: son
   metadatos que no pudo derivar del texto y que nadie debe inventar.
