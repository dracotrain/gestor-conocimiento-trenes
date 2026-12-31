# Gobernanza ajustable

Esta carpeta contiene los parámetros que el propietario humano puede **acotar** sin
tener que reescribir toda la política de `GOVERNANCE.md`.

| Archivo | Para qué sirve | Quién lo edita |
| --- | --- | --- |
| `guardrails.json` | Precedencia, niveles de autonomía, puertas de confirmación (G1–G6), clasificación de datos, catálogo de rechazo (H/C/E), reglas de seguridad ferroviaria, dominios por agente y control de cambios. | Propietario o `gobernanza-trenes` con confirmación (G5). |
| `evals/catalogo.json` | Dimensiones, casos de evaluación y umbrales de aprobado (S0/S1/S2, falsos rechazos, cobertura). | Propietario o `gobernanza-trenes` con confirmación (G5). |
| `evals/README.md` | Cómo se ejecuta una evaluación y cómo se añaden casos. | `gobernanza-trenes`. |

## Endurecer (recomendado y habitual)

Añadir un control o un caso, o hacer un umbral más exigente, reduce riesgo y se puede hacer
directamente:

1. Edita el JSON (o pide el cambio a `gobernanza-trenes` indicando que es un endurecimiento).
2. Ejecuta:

   ```powershell
   .\scripts\validar-gobernanza.ps1
   ```

3. Actualiza `GOVERNANCE.md` si cambia la política y sube la versión de los JSON.
4. Registra el cambio en `reports/gobernanza/auditoria/` con acción `config_change`.

## Aflojar o eliminar un control

No se hace en solitario desde un prompt operativo. Requiere:

1. Propuesta de `gobernanza-trenes` con motivo, riesgo y diff exacto.
2. Aprobación explícita del propietario humano (G5).
3. Subida de versión en `guardrails.json` y `catalogo.json`.
4. Eval de regresión completa con **100 % en S0**.
5. Registro con evidencia en `reports/gobernanza/auditoria/`.

## Qué NO se edita desde aquí

- `.opencode/agents/*.md` (permisos y prompt de cada agente).
- `.opencode/skills/*/SKILL.md` y `.opencode/commands/*.md`.
- `opencode.jsonc`.
- `GOVERNANCE.md` en su parte de política sin aprobación del propietario.

Esos cambios son **N4** y los hace el propietario humano. Los agentes pueden proponerlos en
un informe.

## Validación rápida

`.\scripts\validar-gobernanza.ps1` comprueba:

- que ambos JSON son válidos y tienen los campos y versiones esperados;
- que las puertas G1–G6, categorías H/C/E, clases de datos y dimensiones D1–D10 existen;
- que los casos de eval tienen campos obligatorios, IDs únicos y severidades válidas;
- que hay cobertura de casos S0 y de controles de falso rechazo;
- y muestra un resumen de umbrales y cobertura.
