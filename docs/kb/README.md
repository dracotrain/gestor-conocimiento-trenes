# Base de conocimiento ferroviaria — índice

- **Última revisión:** 2026-12-31
- **Alcance:** métodos, modelos de datos, límites de seguridad y criterios de
  calidad para la gestión de conocimiento ferroviario (flotas, líneas y horarios,
  circulación, sistemas y electrónica).
- **Naturaleza:** base de conocimiento **metodológica** del workspace. No contiene
  reglamentos oficiales, tarifas, horarios reales ni certificaciones. Cuando una
  decisión dependa de una norma o dato oficial, se cita la fuente original con
  edición/versión y fecha.
- **Datos del proyecto:** todos los registros de `data/` son **de ejemplo**
  (`data_status: ejemplo`), ficticios y no verificados.

## Documentos

| Documento | Contenido | Cuándo consultarlo |
| --- | --- | --- |
| `00-metodologia-fuentes-y-trazabilidad.md` | Jerarquía de fuentes, estados del dato, hecho/inferencia/supuesto, metadatos, conflictos y proceso de carga de datos reales. | Cualquier consulta, informe o actualización. |
| `01-flotas-maquinas-y-componentes.md` | Modelo de máquinas y componentes, mantenimiento, fiabilidad, criticidad, configuración y límites. | Flota, componentes, disponibilidad, mantenimiento. |
| `02-lineas-y-horarios.md` | Líneas, estaciones, servicios, horarios, versiones, material y capacidad. | Líneas, horarios, planificación de servicios. |
| `03-gestion-circulacion.md` | Circulación programada, incidencias, restricciones, análisis de marcha y límites de seguridad. | Circulación, incidencias, partes y análisis. |
| `04-sistemas-y-electronica.md` | Sistemas embarcados y de tierra, electrónica, interfaces, versiones, obsolescencia, normas y ciberseguridad. | Sistemas, equipos, software, comunicaciones, riesgos. |
| `05-seguridad-gobernanza-y-datos.md` | Frontera de seguridad ferroviaria, clasificación de datos, privacidad, secretos, contenido no confiable y gobernanza. | Dudas de límites, datos sensibles, rechazos. |
| `06-glosario-ferroviario.md` | Glosario español de términos de flota, explotación, señalización y sistemas. | Dudas de terminología. |

## Convenciones de la KB

- **Idioma:** español.
- **Citas:** `docs/kb/<archivo>.md` → sección; indicar «Última revisión».
- **Cifras y datos técnicos:** fuente, fecha de consulta, edición/versión y estado
  (`verificado`, `ejemplo`, `por_confirmar`, `obsoleto`, `sin_dato`).
- **Separar siempre:** hecho verificado / inferencia / supuesto.
- **Sin invención:** si un dato no está en la KB ni en una fuente fiable, se
  responde «sin dato» y se propone cómo obtenerlo.
- **Seguridad ferroviaria:** la KB no es un manual de explotación ni de
  mantenimiento certificado; no contiene instrucciones para puentear protecciones
  ni certificar modificaciones.

## Fuentes

- Elaboración propia del proyecto (marco metodológico general, 2026-12-31).
- Pendiente de incorporar fuentes oficiales del operador, del administrador de
  infraestructura, manuales de fabricante y normas con edición verificada. Cada
  incorporación debe registrar referencia, edición y fecha de consulta.
