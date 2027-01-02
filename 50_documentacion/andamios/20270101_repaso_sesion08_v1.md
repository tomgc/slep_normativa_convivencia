# Repaso de la sesión 8

> **Destino:** `50_documentacion/andamios/20270101_repaso_sesion08_v1.md`
> **Fecha:** 2027-01-01. **Autor:** Área de Monitoreo.
> **Para qué:** dejar escrito lo que la sesión cerró y lo que el traspaso v07 tiene que recoger.

---

## 1. Evaluación del encargo `20270101_leyes_bien_leidas`

**El producto quedó donde la ficha decía,** salvo el Decreto 315, que se corrigió antes de publicar. Los nueve commits son idénticos, archivo por archivo, a los que se probaron, y las 83 mediciones del log dieron el valor pedido (en una, el valor esperado quedó mal copiado en el log). Duró 13 minutos, lo estimado.

| Duda del log | Qué se hizo |
|---|---|
| El ensayo del envío no corrió: la consola negó el permiso | El mismo control corre al publicar, antes de enviar |
| El Decreto 315 muestra un requisito vencido, y solo lo dice la ficha plegada | El titular aprobó un aviso antes del texto de los artículos 10 y 11 (decisión `20270101_decision_leyes_al_dia.md`, sección 4) |

**Para el kit:** en un encargo que no publica, el ensayo `git push --dry-run` necesita su autorización escrita, o la consola lo niega.

## 2. Dudas cerradas durante la espera

| Qué se supuso | Con qué se midió | Resultado | Qué cambia |
|---|---|---|---|
| El Código Penal tiene 626 artículos vigentes (la segunda ronda contó 624) | Tercera cuenta, con otro lector de PDF, comparada uno por uno con la lista del proyecto | 626. La diferencia son los artículos 319 a) a g), derogados, que no suman, y el artículo final, que sí | Nada |
| Las modificaciones del Código Procesal Penal están bien atribuidas (era la única norma sin releer en Ley Chile) | Lectura en el navegador de los artículos 173 a 178, nota por nota | Iguales: 174 y 178 (Ley 21.592), 175 (leyes 21.188 y 21.659) | Nada |
| La publicación tendrá los paquetes que usan las pruebas nuevas | Comparación de `publicar.yml` con los paquetes que llaman las pruebas y los pasos | Están todos | Nada |
| La consola no va a pedir permiso a mitad del encargo | Lectura de su configuración en el kit, y el log | No: trabaja en modo automático, pero negó el ensayo del envío | El repaso había concluido lo contrario. Ver «Para el kit», arriba |
| Las dos tareas programadas siguen sirviendo cuando se publique el encargo | Lectura de sus instrucciones y de las columnas de la lista maestra | Sí: el encargo no cambia columnas. Hasta que se publique, leen la lista anterior | Las corridas del 4 y del 5 de enero pueden proponer cambios que el encargo ya trae: se contrastan antes de aplicarlos |
| La Resolución Exenta 707 rige (P19) | Ley Chile, en el navegador, y la Resolución Exenta 808, de 2026 | Versión única, del 28 de diciembre de 2022, sin derogación. La 808 la cita entre sus fuentes | La fila D107 pasa a «Vigente» |
| El Dictamen 75 rige (P19) | Transcripción propia de las resoluciones exentas 580 y 852, y prensa jurídica | La 580, de 2025, da instrucciones para aplicarlo; la 852, de 2026, manda aplicar la 580. La Corte Suprema usó su criterio en 2026 | La fila D076 pasa a «Vigente», con una observación |
| Si la Contraloría se pronunció sobre la legalidad del Dictamen 75, como pidieron en 2025 dos asociaciones de colegios y la Conferencia Episcopal | Ocho consultas en su buscador público de dictámenes, en el navegador | No hay ninguno publicado. El último que nombra el financiamiento compartido es del 31 de julio de 2026 y trata de su término | Nada en la vigencia. La observación de la fila D076 lo dice |

## 3. Lo que recoge el traspaso

- **Cerrados:** P3, P11, P18, P19, `MAX_BLOQUES_FICHA` de P15, y las hipótesis D5 y D8 en lo que toca a las normas que están en el sitio.
- **P4:** quedan 13 documentos y el protocolo de Integra, que no está publicado. Su preparación: `20270101_brief_circulares_protocolos_v1.md`.
- **Buscador:** resuelve las mismas ocho consultas de diez, pero varias respuestas bajan de lugar (C10, del 8 al 23). El orden es del encargo 5.
- **Para el 1 de enero de 2028:** el aviso del artículo 10 del Decreto 315 se retira cuando esos límites empiecen a exigirse.

## 4. La publicación

Todo quedó publicado el 2027-01-01 en el commit `069b319`. Se comprobó en el sitio real, no en el reporte: las 56 páginas tienen el mismo contenido que las probadas, las 848 citas que ya existían siguen funcionando (hoy son 1616) y los avisos del Decreto 315 se ven antes del texto, también en un teléfono.

**Para el kit:** la consola negó el ensayo del envío y el primer envío, y el titular tuvo que aprobarlo a mano. El segundo, con la autorización escrita en la primera línea del mensaje, pasó sin detenerse (commits `6030f62` y `dc23746`). Un mensaje que publica lleva la autorización arriba y avisa que puede pedirla.

## 5. Segundo repaso, después de publicar

| Qué se supuso | Con qué se midió | Resultado | Qué cambia |
|---|---|---|---|
| El Decreto 315 era el único texto que muestra como exigible algo que todavía no lo es | Las notas de Ley Chile de la Ley General de Educación, la Ley de Subvenciones, el Código Penal, el Estatuto Docente y las leyes 19.968, 21.057 y 21.643, en el navegador, y los artículos transitorios de las leyes que están en el sitio | No. Hay diez artículos más: nueve de la Ley General de Educación y uno de la Ley de Subvenciones | Avisos en los diez, aprobados por el titular. Sus textos: `20270101_propuesta_avisos_plazos_v1.md` |
| Las reglas de orden aprobadas bajan lo que ya no rige | Lectura de la decisión `20260910_decision_precedencia_buscador.md` contra el estado de cada norma | No. Solo ordenan lo sustituido, y cuatro filas apuntan a documentos que ya no rigen | Anotado en la ruta, §3, «Antes del encargo 5» |
| El borrador de la ruta de violencia y acoso cita el artículo 16 E sin decir que hay plazo | Lectura del borrador | Lo dice en su sección de reglamentos en transición | Nada |
| El aviso del Decreto 315 se lee bien en un teléfono | Captura a 390 píxeles de ancho | Sí | Nada |

**Se corrigió** la ruta de desarrollo, que daba por pendientes el encargo 3 y la vigencia del Dictamen 75 y de la Resolución Exenta 707.

**Queda para el traspaso:** los avisos con fecha no se retiran solos. Los del 1 de abril de 2027 se revisan ese día; el del artículo 10 del Decreto 315, el 1 de enero de 2028.

## 6. Tercer repaso, al preparar el segundo encargo

| Qué se supuso | Con qué se midió | Resultado | Qué cambia |
|---|---|---|---|
| Los diez avisos quedaron publicados como se probaron | Descarga de las 56 páginas del sitio, comparadas con las de la copia | Iguales, y las 1616 citas funcionan | Nada |
| La 860 rige, aunque en marzo de 2026 se dictó otra circular de parvularia, la 202 | Extracto de la Resolución Exenta 324, de 2026, en el Diario Oficial | Rige: la 324 derogó la 202 y dejó vigente la 860 | La fila D130 cita las dos fuentes |
| La 594, de 2019, sigue rigiendo | Extracto de la 349, de 2023, y texto de la 651, de 2026 | Sí: ninguna de las dos toca el anexo 5 | La fila D126 pasa a «Vigente» y a la primera carga |
| Las otras circulares del encargo no cambiaron después | La lista de fuentes de la 852, de diciembre de 2026, que dice cuándo una fue modificada, y dos búsquedas en la web y el Diario Oficial | No han cambiado | Nada en su carga. Regla nueva en `50_biblioteca_documentos.md`, número 11 |
| En un jardín que no es de JUNJI se aplica su propio protocolo, como dice el aviso aprobado | Capítulo VII, punto 1, y anexo 1 de la 860 | Sí: el reglamento interno tiene que traer uno | Nada |

**Para el encargo:** son 13 documentos y 95 páginas por transcribir, no 12 y 92.

## 7. Cuarto repaso, después de la verificación

| Qué se supuso | Con qué se midió | Resultado | Qué cambia |
|---|---|---|---|
| Los ocho avisos nuevos quedaron publicados como se probaron | Descarga de las 56 páginas y comparación con la copia | Iguales. Commits `71f7c41` y `2676e49` | Nada |
| Un jardín de un Servicio Local podía estar obligado a usar el protocolo de JUNJI | Manual de transferencia de fondos de JUNJI, leído completo en lo que toca a protocolos | No: cada jardín tiene el suyo, y el de JUNJI es una referencia | El aviso aprobado queda como estaba. El manual entra a la lista maestra, fila D280 |
| Cuatro artículos del Estatuto Docente podían estar rigiendo con otro texto | El Decreto 142 en el Diario Oficial y las versiones del Decreto 339 en Ley Chile | Lo más probable es que no: el reglamento de la inducción no se ha modificado | El aviso publicado sigue siendo correcto: pide confirmarlo. Lo cierra el área jurídica |
| Lo único superado por las leyes de 2026 era la expulsión y el encargado de convivencia | Búsqueda en los 15 documentos restantes que podían tenerlo, y recuento de los artículos que modifican otra norma | No: falta el Decreto 24, y 48 artículos no dicen si su texto cambió después (el repaso contó 37; se corrigió al cerrar) | El titular aprobó sumar las dos correcciones al segundo encargo: `20270101_brief_circulares_protocolos_v1.md`, última sección |

**Anotado, sin aplicar:**

- **Revisión mensual:** le falta un paso. Cuando sale una ley nueva, hay que mirar qué documentos del sitio quedan superados por ella. Hoy lo pide la regla 11 de la biblioteca al cargar una norma, y no la tarea programada. El cambio va en dos lugares, la tarea y `50_busqueda_mensual.md`, y necesita la aprobación del titular.
- **Siete normas citadas sin fila en la lista maestra:** leyes 21.544 y 21.625, decretos 241 (2017) y 142 (2025), y resoluciones exentas 349 (2023), 202 (2026) y 7.343 (2025). Se citan solo como origen de un cambio, con su enlace, y el motor no las necesita como documento. Si una se fuera a cargar, entra primero a la lista.

**Queda para el traspaso:** la lista maestra tiene 280 filas.
