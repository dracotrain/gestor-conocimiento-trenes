# Informes generados

Convención: `AAAA-MM-DD-<slug>.md` en la subcarpeta del dominio.

| Carpeta | Contenido | Responsable |
| --- | --- | --- |
| `briefings/` | Briefings ejecutivos transversales. | `gestor-trenes` |
| `flotas/` | Análisis y fichas de flota/componentes. | `flotas` |
| `lineas/` | Análisis de líneas, servicios y horarios. | `lineas-horarios` |
| `circulacion/` | Análisis de incidencias y borradores de partes. | `circulacion` |
| `sistemas/` | Análisis de sistemas, interfaces y riesgos. | `sistemas` |
| `gobernanza/evals/` | Informes de evaluación go/no-go. | `gobernanza-trenes` |
| `gobernanza/auditoria/` | Registro append-only de eventos materiales. | `gestor-trenes` / `gobernanza-trenes` |
| `gobernanza/incidentes/` | Registro y postmortem de incidentes. | `gobernanza-trenes` |

Reglas:
- No borrar informes antiguos: si se sobrescribe uno existente, pedir confirmación
  G3 o versionar con fecha/sufijo.
- Todo informe material termina con un **Bloque de auditoría**.
- Sin secretos, datos personales, datos de salud ni detalles explotables.
- Los informes no sustituyen a los datos fuente ni a los sistemas oficiales.
