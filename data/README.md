# Datos del proyecto (de ejemplo)

Todos los archivos de esta carpeta son **datos ficticios de ejemplo**
(`data_status: "ejemplo"`) creados para probar el modelo, los agentes y los
validadores. **No representan** la flota, líneas, horarios, circulación ni
sistemas de ningún operador real y **no sirven para operar**.

| Carpeta | Contenido | Agente propietario |
| --- | --- | --- |
| `flota/` | `maquinas.json`, `componentes.json` | `flotas` |
| `lineas/` | `lineas.json`, `horarios.json` | `lineas-horarios` |
| `circulacion/` | `registro.json` | `circulacion` |
| `sistemas/` | `sistemas.json` | `sistemas` |

Reglas:
- Cada archivo lleva `data_status`, `updated_at` y `source`.
- Toda edición requiere confirmación (G1; G2 si es horario/plan vigente) y
  validación con `.\scripts\validar-proyecto.ps1`.
- Para sustituir ejemplos por datos reales, sigue
  `docs/kb/00-metodologia-fuentes-y-trazabilidad.md` §6.
- No incluir secretos, datos personales, datos de salud ni detalles explotables
  de ciberseguridad.
