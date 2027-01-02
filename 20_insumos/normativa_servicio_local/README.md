# `20_insumos/normativa_servicio_local/`: lo que rige solo en los Servicios Locales

🔒 **Solo lectura.** Ley Chile guarda aparte el texto de una ley que empieza a regir con
el traspaso a cada Servicio Local de Educación Pública (Ley 21.040, artículo segundo
transitorio). De estos PDF el sitio toma unos pocos artículos, los que declara
`20_insumos/curaduria/metadatos_curados.json` (`servicio_local`), y los muestra debajo del
texto general. El 4 bis de la Ley de Subvenciones no tiene texto general: va solo, y su
página lo dice. El resto de cada documento dice lo mismo que el general, y lo comprueba
`tests/probar_servicio_local.R`.

El nombre es el de la norma en `20_insumos/normativa/`, más `_servicio_local`.

| Documento | Págs. | md5 |
|---|---:|---|
| `dfl_2_ley_general_educacion_servicio_local.pdf` | 57 | `342365510e2654041b86cbbbd46cd9b9` |
| `dfl_2_subvenciones_servicio_local.pdf` | 46 | `2dd7fef8e87163b00d7a06829551bda7` |
| `ley_19979_jornada_escolar_completa_servicio_local.pdf` | 17 | `22494f911cf736677ec78f821a350344` |
| `ley_20845_inclusion_escolar_servicio_local.pdf` | 42 | `d3f96717b7acd6b351a1179cdc80cca6` |

El Estatuto Docente también tiene un texto así y no está aquí: conserva artículos que una
ley posterior derogó, de modo que ninguno de los dos sirve solo. Su página lo avisa.
