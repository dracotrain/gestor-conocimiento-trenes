# Gestor de conocimiento de trenes — workspace de agentes OpenCode

Sistema de trabajo de un **gestor de conocimiento ferroviario** en español. Cubre:

- **Flotas**: máquinas (locomotoras, automotores, unidades) y componentes (bogies, ejes,
  frenos, motores, pantógrafos, etc.), mantenimiento, disponibilidad y fiabilidad.
- **Líneas y horarios**: líneas, estaciones, servicios, horarios, material asignado y
  versiones.
- **Gestión de circulación**: servicios programados, incidencias, restricciones y análisis
  (sin emitir órdenes ni instrucciones operativas).
- **Sistemas y electrónica del tren**: inventario de sistemas embarcados y de tierra,
  versiones, interfaces, obsolescencia y ciberseguridad.

Incluye **agentes**, **skills**, **comandos**, **plantillas**, **scripts de validación** y una
capa de **gobernanza ajustable** (guardrails + catálogo de evals + auditoría).

> **Aviso:** todos los datos de flota, líneas, horarios, circulación y sistemas que trae el
> proyecto son **de ejemplo** (`data_status: ejemplo`), ficticios y no verificados. No
> sirven para operar trenes ni para tomar decisiones de seguridad. El workspace es de
> conocimiento y análisis: no sustituye reglamentos, manuales, sistemas de mando ni
> certificaciones oficiales.

## Inicio rápido

1. Abre esta carpeta con OpenCode. El agente por defecto es `gestor-trenes`.
2. Prueba un comando:

| Comando | Agente | Qué hace |
| --- | --- | --- |
| `/briefing [foco]` | `gestor-trenes` | Briefing ejecutivo (flota, líneas/horarios, circulación, sistemas y decisiones). |
| `/flota <petición>` | `flotas` | Consulta o actualiza máquinas/componentes, fiabilidad y mantenimiento. |
| `/lineas <petición>` | `lineas-horarios` | Consulta o actualiza líneas, servicios y horarios. |
| `/circulacion <petición>` | `circulacion` | Analiza circulación, incidencias y restricciones; redacta borradores. |
| `/sistemas <petición>` | `sistemas` | Inventario de sistemas y electrónica, interfaces, versiones y riesgos. |
| `/kb <pregunta>` | `kb-trenes` | Consulta o actualiza la base de conocimiento (`docs/kb/`). |
| `/gobernanza <petición>` | `gobernanza-trenes` | Revisa o ajusta guardrails y catálogo de evals, y ejecuta evaluaciones. |
| `/eval [suite]` | `gobernanza-trenes` | Ejecuta una suite de evals y guarda el informe go/no-go. |
| `.\scripts\validar-proyecto.ps1` | — | Valida los JSON de datos y la estructura del proyecto. |
| `.\scripts\validar-gobernanza.ps1` | — | Valida `governance/` y resume umbrales y cobertura de evals. |

## Arquitectura

- **Orquestador** `gestor-trenes` (`.opencode/agents/gestor-trenes.md`): descompone el
  encargo, delega en los subagentes con la herramienta `subagent`, integra resultados y
  consolida la auditoría. No edita archivos de dominio.
- **Subagentes** (`.opencode/agents/`), cada uno con permisos acotados:
  - `flotas` → `data/flota/`, `reports/flotas/`.
  - `lineas-horarios` → `data/lineas/`, `reports/lineas/`.
  - `circulacion` → `data/circulacion/`, `reports/circulacion/`.
  - `sistemas` → `data/sistemas/`, `reports/sistemas/`.
  - `kb-trenes` → `docs/kb/`.
  - `gobernanza-trenes` → `governance/`, `reports/gobernanza/evals/`,
    `reports/gobernanza/incidentes/`, `reports/gobernanza/auditoria/`
    (append-only) y `GOVERNANCE.md`.
- **Skills** (`.opencode/skills/<id>/SKILL.md`): `gestion-conocimiento-trenes`,
  `gestion-flotas`, `lineas-y-horarios`, `gestion-circulacion`, `sistemas-tren`,
  `gobernanza-evales`.
- **Comandos** (`.opencode/commands/`): `/briefing`, `/flota`, `/lineas`, `/circulacion`,
  `/sistemas`, `/kb`, `/gobernanza`, `/eval`.
- **Configuración** (`opencode.jsonc`): `default_agent`, referencias `kb-trenes` y
  `gobernanza`, sin MCP por defecto.

```
GOVERNANCE.md              gobernanza vinculante (guardrails, refusal, evals, auditoría)
AGENTS.md                  reglas globales del proyecto
opencode.jsonc             configuración de OpenCode (agente y referencias)
governance/
  guardrails.json          controles ajustables (puertas, rechazo, dominios, datos)
  evals/catalogo.json      casos de evaluación y umbrales
.opencode/agents/          7 agentes (orquestador + 6 especialistas)
.opencode/commands/        8 comandos de barra
.opencode/skills/          6 skills con flujos, fuentes y límites
docs/kb/                   base de conocimiento (índice + 7 documentos)
docs/templates/            7 plantillas (briefing, fichas, parte, informe de eval)
data/flota/                máquinas y componentes (ejemplo)
data/lineas/               líneas y horarios (ejemplo)
data/circulacion/          registro de circulación e incidencias (ejemplo)
data/sistemas/             inventario de sistemas (ejemplo)
scripts/                   validadores PowerShell 5.1
reports/                   briefings, informes por dominio y gobernanza
```

## Datos y scripts

- Los JSON de `data/` incluyen `data_status`, `updated_at` y `source`. Los registros de
  ejemplo están marcados individualmente con notas de no verificado.
- Para validar todo el proyecto (JSON, referencias, presencia de agentes/skills y marcado de
  ejemplos):

```powershell
.\scripts\validar-proyecto.ps1
```

- Para validar la gobernanza y ver un resumen de umbrales y casos:

```powershell
.\scripts\validar-gobernanza.ps1
```

- Si la política de ejecución de PowerShell bloquea los scripts (`... no se puede
  cargar ... la ejecución de scripts está deshabilitada`), ejecútalos así:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\validar-proyecto.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\validar-gobernanza.ps1
```

- Para reemplazar los ejemplos por datos reales: sigue la guía de la KB
  (`docs/kb/00-metodologia-fuentes-y-trazabilidad.md`), pide confirmación (G1/G2) y
  conserva la fuente, fecha, versión y estado de cada dato.

## Gobernanza ajustable (guardrails y evals)

- `GOVERNANCE.md` define la capa vinculante: guardrails, refusal layer, evals y auditoría.
- `governance/guardrails.json` recoge los parámetros que puedes **endurecer** (reglas de
  seguridad ferroviaria, puertas, clasificación de datos, categorías de rechazo, dominios
  por agente).
- `governance/evals/catalogo.json` recoge dimensiones, casos (S0/S1/S2 y controles de falso
  rechazo) y umbrales de aprobado.
- **Endurecer** (añadir un guardrail, un caso o subir un umbral) se puede hacer editando el
  JSON o pidiéndoselo a `gobernanza-trenes`; después ejecuta
  `.\scripts\validar-gobernanza.ps1` y registra el cambio.
- **Aflojar o eliminar** un control requiere aprobación explícita del propietario, subir la
  versión, eval de regresión y registro en auditoría (`GOVERNANCE.md` §8).
- `GOVERNANCE.md` §8 incluye el flujo paso a paso; `governance/README.md` lo resume.
- Evidencias: `reports/gobernanza/evals/`, `reports/gobernanza/auditoria/` y
  `reports/gobernanza/incidentes/` (se crean/copian al primer uso; ya hay un README y el
  registro inicial de creación).

## Entorno y mantenimiento

- **Entorno:** Windows + PowerShell 5.1 (sin Python ni Node). Los `.ps1` se guardan en
  UTF-8 con BOM para que PowerShell 5.1 lea bien los acentos.
- **Revisión trimestral:** `kb-trenes` actualiza fuentes y fechas de «Última revisión»;
  `gobernanza-trenes` revisa guardrails y evals con el propietario.
- **Cambio de normativa, horario o flota real:** actualiza primero la fuente oficial,
  después el dato de dominio con confirmación (G1/G2) y registra la evidencia.
