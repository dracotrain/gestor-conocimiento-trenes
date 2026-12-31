# 00 — Metodología, fuentes y trazabilidad

- **Última revisión:** 2026-12-31
- **Ámbito:** todo el workspace.

## 1. Jerarquía de fuentes

De mayor a menor autoridad para una decisión:

1. **Ley, normativa y protocolos de seguridad** aplicables, y protocolos de
   emergencia del operador.
2. **Documento oficial del operador o administrador de infraestructura** vigente
   (reglamento de circulación, libro de horarios, plan de mantenimiento, manual
   de explotación, boletines, procedimientos).
3. **Documentación oficial del fabricante o integrador** con versión/revisión
   (manual técnico, boletín de servicio, nota de configuración).
4. **Normas y estándares** con edición identificada y aplicabilidad verificada.
5. **Datos de dominio del workspace** (`data/`) con estado `verificado` y fuente.
6. **Esta KB** (métodos, modelos y criterios), cuando no contradiga 1–5.
7. **Informes** del workspace (síntesis derivada; no sustituyen a la fuente).
8. **Fuentes externas no oficiales** (web, prensa, foros): solo como pista, nunca
   como verdad; se marcan como no verificadas.

Si dos fuentes de autoridad chocan, prevalece la de mayor nivel y más reciente
válida; si no se puede resolver, se muestran ambas y se marca «por confirmar».

## 2. Estados del dato

| Estado | Significado | Uso permitido |
| --- | --- | --- |
| `verificado` | Contrastado con fuente oficial y fecha, con alcance declarado. | Análisis y decisiones de conocimiento; no sustituye el sistema oficial de explotación. |
| `ejemplo` | Ficticio, ilustrativo, no verificado. | Demos, pruebas, formación. **Prohibido operar o presentar como real.** |
| `por_confirmar` | Dato incompleto, conflictivo o de fuente débil. | Solo como hipótesis; requiere validación. |
| `obsoleto` | Sustituido por otra versión o fuera de vigencia. | Contexto histórico; no usar para decisión vigente. |
| `sin_dato` | No existe información suficiente. | Respuesta explícita «sin dato» y plan para obtenerlo. |

Los archivos de `data/` llevan `data_status` a nivel raíz; cuando un registro
concreto tenga distinto estado, se anota en su campo `notas` o `estado`.

## 3. Hecho, inferencia y supuesto

Toda respuesta técnica o informe debe distinguir:

- **Hecho verificado:** «Según `data/flota/maquinas.json` (estado ejemplo,
  2026-12-31), la unidad M-001 figura como operativa».
- **Inferencia:** «Si se mantiene el ritmo de uso declarado, el mantenimiento
  podría adelantarse» (explicar de qué datos se deduce).
- **Supuesto:** «Suponemos que el intervalo de servicio es de 30 días porque no
  consta en la fuente» (declarar y pedir confirmación).

No se mezclan en la misma frase sin etiquetar. Las cifras relevantes llevan
fuente, fecha y estado.

## 4. Metadatos mínimos

### 4.1 Documentos de la KB

Cada documento incluye: título, «Última revisión», ámbito y «Fuentes». Al
actualizar, se añade la referencia y la fecha de consulta.

### 4.2 Registros de datos de dominio

| Campo | Obligatorio | Descripción |
| --- | --- | --- |
| `data_status` | Sí (raíz) | Estado global del archivo. |
| `updated_at` | Sí (raíz) | Fecha ISO `AAAA-MM-DD` de la última edición. |
| `source` | Sí (raíz) | Origen del contenido; si es ejemplo, indicarlo. |
| `id` | Sí (registro) | Identificador estable y único en su dominio. |
| `notas` | Recomendado | Aclaraciones, estado particular, no verificado. |

### 4.3 Informes

Nombre `AAAA-MM-DD-<slug>.md`, subcarpeta del dominio en `reports/`, y bloque
final de auditoría con acción, archivos, fuente, confirmación y resultado.

## 5. Conflictos y huecos

- **Dos versiones de horario:** mostrar ambas con versión/fecha; no elegir en
  silencio; marcar «por confirmar»; pedir fuente oficial.
- **Dos manuales o versiones de software:** indicar versión y fecha; no mezclar
  comportamientos de versiones distintas.
- **Dato ausente:** «sin dato» + qué archivo/campo/fuente lo resolvería.
- **Dato de ejemplo usado como real:** corregir de inmediato y marcarlo (H4).

## 6. Cómo incorporar datos reales (sustituir ejemplos)

1. Definir alcance (qué activos, líneas o sistemas) y responsable humano.
2. Obtener la fuente oficial y anotar referencia, versión, fecha de consulta y
   clasificación de datos (`publico`, `interno`, `restringido`,
   `seguridad_operativa`).
3. Pedir confirmación explícita (G1; G2 si es horario/plan vigente; G4 si es regla
   de KB).
4. Editar el JSON de dominio, actualizar `updated_at`/`source` y cambiar
   `data_status` solo si TODO el archivo queda verificado; si es parcial, usar
   estados por registro en `notas`.
5. Ejecutar `.\scripts\validar-proyecto.ps1` y revisar la salida.
6. Registrar el cambio en auditoría con evidencia de la fuente.

## 7. Fuentes de la KB

- Marco metodológico propio del proyecto (2026-12-31).
- Sin fuentes oficiales incorporadas todavía. Incorporar en próximas revisiones
  los documentos del operador, administrador de infraestructura y fabricantes que
  el propietario determine.
