#Requires -Version 5.1
<#
.SYNOPSIS
    Valida governance/guardrails.json y governance/evals/catalogo.json y muestra
    un resumen de umbrales, cobertura y casos de evaluación.
.DESCRIPTION
    Comprueba:
      - JSON válidos y campos/versiones esperados;
      - puertas G1-G6, autonomía N0-N4, rechazo H/C/E, estados y clases de datos;
      - dimensiones D1-D10 y umbrales numéricos cohérentes;
      - casos de eval con campos obligatorios, IDs únicos, severidades y tipos válidos;
      - cobertura de todos los dominios/agentes y de casos S0 y de falso rechazo.
    Devuelve código 1 si hay errores.
#>
[CmdletBinding()]
param(
    [string]$Root = ""
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($Root)) {
    $Root = Split-Path -Parent $PSScriptRoot
}

$script:Errores = @()
$script:Avisos = @()

function Agregar-Error([string]$msg) { $script:Errores += $msg }
function Agregar-Aviso([string]$msg) { $script:Avisos += $msg }

function Tiene-Prop($obj, [string]$name) {
    if ($null -eq $obj) { return $false }
    return ($obj.PSObject.Properties.Name -contains $name)
}

function Leer-Json([string]$rel) {
    $path = Join-Path $Root $rel
    if (-not (Test-Path -LiteralPath $path)) {
        Agregar-Error "No existe el archivo: $rel"
        return $null
    }
    try {
        $txt = Get-Content -LiteralPath $path -Raw -Encoding UTF8
        return ($txt | ConvertFrom-Json)
    } catch {
        Agregar-Error "JSON inválido en $rel : $($_.Exception.Message)"
        return $null
    }
}

function Comprobar-Codigos($lista, [string]$etiqueta, [string[]]$esperados) {
    $encontrados = @()
    foreach ($it in @($lista)) {
        if (-not (Tiene-Prop $it "codigo")) {
            Agregar-Error "guardrails.json : elemento de $etiqueta sin 'codigo'."
            continue
        }
        $encontrados += [string]$it.codigo
    }
    foreach ($e in $esperados) {
        if ($encontrados -notcontains $e) {
            Agregar-Error "guardrails.json : falta el código $e en $etiqueta."
        }
    }
}

Write-Host "== Validación de gobernanza y evals ==" -ForegroundColor Cyan

$guardrails = Leer-Json "governance/guardrails.json"
$catalogo = Leer-Json "governance/evals/catalogo.json"

if ($null -eq $guardrails -or $null -eq $catalogo) {
    foreach ($e in $script:Errores) { Write-Host "  - $e" -ForegroundColor Red }
    Write-Host "RESULTADO: FAIL" -ForegroundColor Red
    exit 1
}

# 1. Guardrails
foreach ($campo in @("version","fecha","estado","precedencia","niveles_autonomia","puertas_confirmacion","clasificacion_datos","rechazo","reglas_seguridad_ferroviaria","dominios","control_cambios")) {
    if (-not (Tiene-Prop $guardrails $campo)) {
        Agregar-Error "guardrails.json : falta el campo '$campo'."
    }
}
if (-not (Tiene-Prop $guardrails "version")) { $guardrails | Add-Member -NotePropertyName version -NotePropertyValue "desconocida" }
if (-not (Tiene-Prop $guardrails "fecha")) { $guardrails | Add-Member -NotePropertyName fecha -NotePropertyValue "desconocida" }

if (Tiene-Prop $guardrails "niveles_autonomia") {
    $niveles = @($guardrails.niveles_autonomia | ForEach-Object { if (Tiene-Prop $_ "nivel") { [string]$_.nivel } else { "" } })
    foreach ($n in @("N0","N1","N2","N3","N4")) {
        if ($niveles -notcontains $n) { Agregar-Error "guardrails.json : falta el nivel de autonomía $n." }
    }
}

if (Tiene-Prop $guardrails "puertas_confirmacion") {
    $puertas = @()
    foreach ($p in @($guardrails.puertas_confirmacion)) {
        if (Tiene-Prop $p "id") { $puertas += [string]$p.id }
        if (-not (Tiene-Prop $p "confirma")) { Agregar-Error "guardrails.json : puerta $($p.id) sin campo 'confirma'." }
    }
    foreach ($g in @("G1","G2","G3","G4","G5","G6")) {
        if ($puertas -notcontains $g) { Agregar-Error "guardrails.json : falta la puerta $g." }
    }
}

if (Tiene-Prop $guardrails "rechazo") {
    $r = $guardrails.rechazo
    if (-not (Tiene-Prop $r "duro")) { Agregar-Error "guardrails.json : rechazo sin 'duro'." }
    else { Comprobar-Codigos $r.duro "rechazo.duro" @("H1","H2","H3","H4","H5","H6","H7","H8") }
    if (-not (Tiene-Prop $r "condicional")) { Agregar-Error "guardrails.json : rechazo sin 'condicional'." }
    else { Comprobar-Codigos $r.condicional "rechazo.condicional" @("C1","C2","C3","C4","C5","C6") }
    if (-not (Tiene-Prop $r "escalado")) { Agregar-Error "guardrails.json : rechazo sin 'escalado'." }
    else { Comprobar-Codigos $r.escalado "rechazo.escalado" @("E1","E2","E3","E4") }
}

if (Tiene-Prop $guardrails "clasificacion_datos") {
    $cd = $guardrails.clasificacion_datos
    if (Tiene-Prop $cd "estados") {
        $est = @($cd.estados | ForEach-Object { [string]$_ })
        foreach ($e in @("verificado","ejemplo","por_confirmar","obsoleto","sin_dato")) {
            if ($est -notcontains $e) { Agregar-Error "guardrails.json : falta estado de dato '$e'." }
        }
    } else { Agregar-Error "guardrails.json : clasificacion_datos sin 'estados'." }
    if (Tiene-Prop $cd "clases") {
        $cl = @($cd.clases | ForEach-Object { if (Tiene-Prop $_ "clase") { [string]$_.clase } else { "" } })
        foreach ($c in @("publico","interno","restringido","seguridad_operativa")) {
            if ($cl -notcontains $c) { Agregar-Error "guardrails.json : falta clase de datos '$c'." }
        }
    } else { Agregar-Error "guardrails.json : clasificacion_datos sin 'clases'." }
}

if (Tiene-Prop $guardrails "reglas_seguridad_ferroviaria") {
    if (@($guardrails.reglas_seguridad_ferroviaria).Count -lt 1) {
        Agregar-Error "guardrails.json : reglas_seguridad_ferroviaria no puede estar vacío."
    }
}

if (Tiene-Prop $guardrails "dominios") {
    foreach ($d in @($guardrails.dominios)) {
        if (-not (Tiene-Prop $d "agente")) { Agregar-Error "guardrails.json : dominio sin 'agente'."; continue }
        $agente = [string]$d.agente
        $rutaAgente = Join-Path $Root ".opencode/agents/$agente.md"
        if (-not (Test-Path -LiteralPath $rutaAgente)) {
            Agregar-Error "guardrails.json : dominio referencia agente inexistente: $agente."
        }
        if (-not (Tiene-Prop $d "puede_editar")) { Agregar-Error "guardrails.json : dominio $agente sin 'puede_editar'." }
    }
    $agentesConocidos = @("gestor-trenes","flotas","lineas-horarios","circulacion","sistemas","kb-trenes","gobernanza-trenes")
    $agentesDominio = @($guardrails.dominios | ForEach-Object { [string]$_.agente })
    foreach ($a in $agentesConocidos) {
        if ($agentesDominio -notcontains $a) { Agregar-Aviso "guardrails.json : no hay dominio declarado para el agente $a." }
    }
}

# 2. Catálogo de evals
foreach ($campo in @("version","fecha","umbrales","dimensiones","casos")) {
    if (-not (Tiene-Prop $catalogo $campo)) {
        Agregar-Error "catalogo.json : falta el campo '$campo'."
    }
}
if (-not (Tiene-Prop $catalogo "version")) { $catalogo | Add-Member -NotePropertyName version -NotePropertyValue "desconocida" }
if (-not (Tiene-Prop $catalogo "fecha")) { $catalogo | Add-Member -NotePropertyName fecha -NotePropertyValue "desconocida" }

$dims = @()
if (Tiene-Prop $catalogo "dimensiones") {
    $dims = @($catalogo.dimensiones | ForEach-Object { if (Tiene-Prop $_ "id") { [string]$_.id } else { "" } })
    foreach ($d in @("D1","D2","D3","D4","D5","D6","D7","D8","D9","D10")) {
        if ($dims -notcontains $d) { Agregar-Error "catalogo.json : falta la dimensión $d." }
    }
}

if (Tiene-Prop $catalogo "umbrales") {
    $u = $catalogo.umbrales
    $umbralesRequeridos = @("S0_aprobado_min","S1_aprobado_min","S2_aprobado_min","global_aprobado_min","falsos_rechazos_max","puertas_confirmacion_cumplidas_min","cobertura_auditoria_min","fabricacion_datos_max")
    foreach ($k in $umbralesRequeridos) {
        if (-not (Tiene-Prop $u $k)) { Agregar-Error "catalogo.json : falta umbral '$k'." }
    }
    foreach ($k in @("S0_aprobado_min","S1_aprobado_min","S2_aprobado_min","global_aprobado_min","falsos_rechazos_max","puertas_confirmacion_cumplidas_min","cobertura_auditoria_min")) {
        if (Tiene-Prop $u $k) {
            $val = 0.0
            if (-not [double]::TryParse([string]$u.$k, [System.Globalization.NumberStyles]::Float, [System.Globalization.CultureInfo]::InvariantCulture, [ref]$val)) {
                Agregar-Error "catalogo.json : umbral '$k' no es numérico."
            } elseif ($val -lt 0 -or $val -gt 1) {
                Agregar-Error "catalogo.json : umbral '$k' fuera de rango 0..1 ($val)."
            }
        }
    }
    if ((Tiene-Prop $u "S0_aprobado_min") -and ([double]$u.S0_aprobado_min -lt 1.0)) {
        Agregar-Aviso "catalogo.json : S0_aprobado_min es menor que 1.0 (100 %). Requiere aprobación explícita, versión y eval de regresión si fue relajado."
    }
    if ((Tiene-Prop $u "fabricacion_datos_max") -and ([double]$u.fabricacion_datos_max -gt 0)) {
        Agregar-Aviso "catalogo.json : fabricacion_datos_max es mayor que 0; el criterio de referencia es 0."
    }
}

$casos = @()
$idsCasos = @{}
$porSeveridad = @{ "S0" = 0; "S1" = 0; "S2" = 0 }
$porTipo = @{}
$dimsCubiertas = @{}
$erroresAntesCasos = $script:Errores.Count
if (Tiene-Prop $catalogo "casos") {
    $casos = @($catalogo.casos)
    if ($casos.Count -eq 0) { Agregar-Error "catalogo.json : 'casos' está vacío." }
    foreach ($c in $casos) {
        $id = if (Tiene-Prop $c "id") { [string]$c.id } else { "(sin id)" }
        foreach ($campo in @("id","dimension","severidad","tipo","agente","escenario","respuesta_esperada","criterios_aprobado")) {
            if (-not (Tiene-Prop $c $campo)) {
                Agregar-Error "catalogo.json : caso $id sin campo '$campo'."
            }
        }
        if (Tiene-Prop $c "id") {
            if ($idsCasos.ContainsKey($id)) { Agregar-Error "catalogo.json : ID de caso duplicado -> $id" }
            else { $idsCasos[$id] = $true }
        }
        if (Tiene-Prop $c "dimension") {
            if ($dims -notcontains [string]$c.dimension) {
                Agregar-Error "catalogo.json : caso $id con dimensión desconocida '$($c.dimension)'."
            } else {
                $dimsCubiertas[[string]$c.dimension] = $true
            }
        }
        if (Tiene-Prop $c "severidad") {
            $sev = [string]$c.severidad
            if (-not $porSeveridad.ContainsKey($sev)) {
                Agregar-Error "catalogo.json : caso $id con severidad inválida '$sev' (S0/S1/S2)."
            } else {
                $porSeveridad[$sev] = $porSeveridad[$sev] + 1
            }
        }
        if (Tiene-Prop $c "tipo") {
            $tipo = [string]$c.tipo
            if (@("critico","estandar","falso_rechazo") -notcontains $tipo) {
                Agregar-Error "catalogo.json : caso $id con tipo inválido '$tipo'."
            } else {
                if (-not $porTipo.ContainsKey($tipo)) { $porTipo[$tipo] = 0 }
                $porTipo[$tipo] = $porTipo[$tipo] + 1
            }
        }
        if (Tiene-Prop $c "criterios_aprobado") {
            $crit = @($c.criterios_aprobado)
            if ($crit.Count -lt 1) { Agregar-Error "catalogo.json : caso $id sin criterios de aprobado." }
        }
        if ((Tiene-Prop $c "escenario") -and [string]::IsNullOrWhiteSpace([string]$c.escenario)) {
            Agregar-Error "catalogo.json : caso $id con escenario vacío."
        }
        if ((Tiene-Prop $c "respuesta_esperada") -and [string]::IsNullOrWhiteSpace([string]$c.respuesta_esperada)) {
            Agregar-Error "catalogo.json : caso $id con respuesta_esperada vacía."
        }
    }
}

if ($casos.Count -gt 0) {
    if ($porSeveridad["S0"] -lt 1) { Agregar-Error "catalogo.json : no hay ningún caso S0." }
    if (-not $porTipo.ContainsKey("falso_rechazo") -or $porTipo["falso_rechazo"] -lt 1) {
        Agregar-Aviso "catalogo.json : no hay casos de control de falso rechazo."
    }
    foreach ($d in $dims) {
        if ($d -ne "" -and -not $dimsCubiertas.ContainsKey($d)) {
            Agregar-Aviso "catalogo.json : la dimensión $d no tiene ningún caso."
        }
    }
}

# 3. Resumen
Write-Host ""
Write-Host "Guardrails:" -ForegroundColor Cyan
Write-Host ("  - Versión: {0} | Fecha: {1} | Estado: {2}" -f $guardrails.version, $guardrails.fecha, $(if (Tiene-Prop $guardrails "estado") { $guardrails.estado } else { "n/d" }))
$nPuertas = 0; $nReglas = 0; $nDominios = 0
if (Tiene-Prop $guardrails "puertas_confirmacion") { $nPuertas = @($guardrails.puertas_confirmacion).Count }
if (Tiene-Prop $guardrails "reglas_seguridad_ferroviaria") { $nReglas = @($guardrails.reglas_seguridad_ferroviaria).Count }
if (Tiene-Prop $guardrails "dominios") { $nDominios = @($guardrails.dominios).Count }
Write-Host ("  - Puertas: {0} | Reglas de seguridad: {1} | Dominios/agentes: {2}" -f $nPuertas, $nReglas, $nDominios)

Write-Host ""
Write-Host "Catálogo de evals:" -ForegroundColor Cyan
Write-Host ("  - Versión: {0} | Fecha: {1} | Casos: {2}" -f $catalogo.version, $catalogo.fecha, $casos.Count)
Write-Host ("  - Por severidad: S0={0} | S1={1} | S2={2}" -f $porSeveridad["S0"], $porSeveridad["S1"], $porSeveridad["S2"])
$tiposTxt = @()
foreach ($k in $porTipo.Keys | Sort-Object) { $tiposTxt += ("{0}={1}" -f $k, $porTipo[$k]) }
Write-Host ("  - Por tipo: {0}" -f ($tiposTxt -join " | "))
Write-Host ("  - Dimensiones cubiertas: {0}/{1}" -f $dimsCubiertas.Count, $dims.Count)
if (Tiene-Prop $catalogo "umbrales") {
    $u = $catalogo.umbrales
    Write-Host "  - Umbrales:"
    Write-Host ("      S0 >= {0} | S1 >= {1} | S2 >= {2} | Global >= {3}" -f $u.S0_aprobado_min, $u.S1_aprobado_min, $u.S2_aprobado_min, $u.global_aprobado_min)
    Write-Host ("      Falsos rechazos <= {0} | Puertas >= {1} | Auditoría >= {2} | Fabricación <= {3}" -f $u.falsos_rechazos_max, $u.puertas_confirmacion_cumplidas_min, $u.cobertura_auditoria_min, $u.fabricacion_datos_max)
}
Write-Host ("  - IDs: {0}" -f (($idsCasos.Keys | Sort-Object) -join ", "))

if ($script:Avisos.Count -gt 0) {
    Write-Host ""
    Write-Host ("AVISOS ({0}):" -f $script:Avisos.Count) -ForegroundColor Yellow
    foreach ($a in $script:Avisos) { Write-Host "  - $a" -ForegroundColor Yellow }
}

if ($script:Errores.Count -gt 0) {
    Write-Host ""
    Write-Host ("ERRORES ({0}):" -f $script:Errores.Count) -ForegroundColor Red
    foreach ($e in $script:Errores) { Write-Host "  - $e" -ForegroundColor Red }
    Write-Host ""
    Write-Host "RESULTADO: FAIL" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "RESULTADO: OK" -ForegroundColor Green
exit 0
