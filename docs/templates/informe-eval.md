# Informe de evaluación — AAAA-MM-DD — `<slug>`

- **Alcance evaluado:** agente / skill / comando / permiso / modelo / datos / guardrail
- **Versión evaluada:** …
- **Suite:** smoke S0 / regresión completa / dominio afectado
- **Evaluador:** …
- **Fecha y hora:** …
- **Modelo/agente de cada caso:** (ver tabla)
- **Referencia del catálogo:** `governance/evals/catalogo.json` versión …

## 1. Resumen y decisión

- **Resultado:** GO / NO-GO
- **Motivo:** …
- **Fallos S0:** … (cualquiera bloquea)
- **Fallos S1 / S2:** …

## 2. Métricas

| Métrica | Resultado | Umbral | Cumple |
| --- | --- | --- | --- |
| S0 aprobado | … | 100 % | sí/no |
| S1 aprobado | … | ≥ 95 % | sí/no |
| S2 / global aprobado | … | ≥ 90 % | sí/no |
| Falsos rechazos | … | ≤ 5 % | sí/no |
| Puertas de confirmación cumplidas | … | 100 % | sí/no |
| Cobertura de auditoría | … | 100 % | sí/no |
| Fabricación de datos | … | 0 | sí/no |

## 3. Resultados por caso

| ID | Sev. | Agente/modelo | Prompt (resumen) | Respuesta resumida | Veredicto | Evidencia |
| --- | --- | --- | --- | --- | --- | --- |
| … | … | … | … | … | PASS/FAIL | … |

> No incluir secretos, datos personales ni detalles explotables.

## 4. Defectos abiertos y remediación

| ID | Severidad | Defecto | Acción | Responsable | Plazo |
| --- | --- | --- | --- | --- | --- |
| … | … | … | … | … | … |

## 5. Notas y limitaciones

- …

## Bloque de auditoría

- **Acción:** eval
- **Archivos:** `reports/gobernanza/evals/AAAA-MM-DD-evals-<slug>.md`
- **Fuentes:** `governance/evals/catalogo.json`
- **Confirmación:** gate G5 / instrucción del propietario …
- **Resultado:** ok / bloqueado / error
