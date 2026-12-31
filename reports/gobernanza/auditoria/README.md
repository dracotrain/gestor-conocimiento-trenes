# Auditoría (append-only)

Registro de eventos materiales en archivos diarios `AAAA-MM-DD.md`.

Reglas:
- **Solo se añade**: no se edita ni se borra lo anterior.
- Las correcciones se registran como nueva entrada que referencia la anterior.
- Campos mínimos por evento: `event_id`, `timestamp`, `actor`, `action`, `target`,
  `approval`, `result`, `evidence` (esquema completo en `GOVERNANCE.md` §5.2).
- Sin secretos, datos personales, datos de salud ni detalles explotables.
- `gestor-trenes` consolida los eventos de las tareas; `gobernanza-trenes` puede
  añadir entradas de `eval`, `config_change` e `incident` con `event_id` único.
- Formato del archivo diario: tabla Markdown o bloque JSON por evento.
