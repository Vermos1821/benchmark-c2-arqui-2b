# Proyecto C2 - Arquitectura de Computadores 
# Documentacion y reproducibilidad
# Script para obtener especificaciones del hardware

$ErrorActionPreference = "Stop"

# Ruta principal del proyecto
$raiz = Split-Path -Parent $PSScriptRoot

# Carpeta de resultados locales
$carpeta = Join-Path $raiz "datos\hardware"

if (-not (Test-Path $carpeta)) {
    New-Item -ItemType Directory -Path $carpeta | Out-Null
}

# Nombre del archivo de salida
$fecha = Get-Date -Format "yyyyMMdd_HHmmss"
$archivo = Join-Path $carpeta "hardware_$fecha.txt"

function Agregar-Seccion {
    param (
        [string]$Titulo,
        $Contenido
    )
    $linea = "=" * 60

    Add-Content -Path $archivo -Value "`n$linea" -Encoding UTF8
    Add-Content -Path $archivo -Value $Titulo -Encoding UTF8
    Add-Content -Path $archivo -Value $linea -Encoding UTF8

    $texto = $Contenido | Out-String -Width 200

    Add-Content -Path $archivo -Value $texto -Encoding UTF8
}

function Obtener-Version {
    param (
        [string]$Comando,
        [string[]]$Argumentos
    )
    if (Get-Command $Comando -ErrorAction SilentlyContinue) {
        try {
            & $Comando @Argumentos 2>&1 | Out-String
        }
        catch {
            "No se pudo obtener la version"
        }
    } else {
        "Herramienta no encontrada"
    }
}

Write-Host "============================================" -ForegroundColor Cyan
Write-Host " PROYECTO C2 - INFORMACION DEL HARDWARE" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

Set-Content -Path $archivo -Encoding UTF8 -Value @(
    "PROYECTO C2 - ARQUITECTURA DE COMPUTADORES"
    "Registro de especificaciones del hardware"
    "Fecha: $(Get-Date -Format 'dd/MM/yyyy HH:mm:ss')"
)

# 1. Informacion general del equipo
Write-Host "[1/8] Obteniendo informacion del equipo..."

$equipo = Get-CimInstance Win32_ComputerSystem | Select-Object Manufacturer, Model, SystemType, NumberOfProcessors, @{Name="RAM_Total_GiB"; Expression = {
    [math]::Round($_.TotalPhysicalMemory / 1GB, 2)
}}

Agregar-Seccion "1. INFORMACION DEL EQUIPO" (
    $equipo | Format-List
)

# 2. Sistema Operativo
Write-Host "[2/8] Obteniendo sistema operativo..."

$so = Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber, OSArchitecture

Agregar-Seccion "2. SISTEMA OPERATIVO" (
    $so | Format-List
)

# 3. Procesador
Write-Host "[3/8] Obteniendo informacion del procesador..."

$cpu = Get-CimInstance Win32_Processor | Select-Object Name, Manufacturer, NumberOfCores, NumberOfLogicalProcessors, CurrentClockSpeed, MaxClockSpeed, L2CacheSize, L3CacheSize

Agregar-Seccion "3. PROCESADOR" (
    $cpu | Format-List
)

# 4. Memoria cache
Write-Host "[4/8] Obteniendo memoria cache..."

try {
    $cache = Get-CimInstance Win32_CacheMemory | Select-Object DeviceID, Purpose, Level, InstalledSize, MaxCacheSize
    if ($cache) {
        Agregar-Seccion "4. MEMORIA CACHE" ( $cache | Format-Table -AutoSize)
    } else {
        Agregar-Seccion "4. MEMORIA CACHE" ("Informacion no disponible mediante WMI.")
    }
}
catch {
    Agregar-Seccion "4. MEMORIA CACHE" ("No fue posible consultar todos los niveles de cache.")
}

# 5. Memoria RAM
Write-Host "[5/8] Obteniendo memoria RAM..."

$ram = Get-CimInstance Win32_PhysicalMemory | Select-Object Manufacturer, PartNumber, @{Name = "Capacidad_GiB"; Expression={
    [math]::Round($_.Capacity / 1GB, 2)
}}, Speed, ConfiguredClockSpeed, SMBIOSMemoryType, DataWidth, TotalWidth

Agregar-Seccion "5. MEMORIA RAM" (
    $ram | Format-List
)

# 6. Almacenamiento 
Write-Host "[6/8] Obteniendo almacenamiento..."

$discos = Get-CimInstance Win32_DiskDrive | Select-Object Model, InterfaceType, MediaType, @{Name = "Capacidad_GiB"; Expression={
    [math]::Round($_.Size / 1GB, 2)
}}

Agregar-Seccion "6. ALMACENAMIENTO" (
    $discos | Format-List
)

# Informacion adicional del almacenamiento
try {
    $discosFisicos = Get-PhysicalDisk | Select-Object FriendlyName, MediaType, BusType, @{Name = "Capacidad_GiB"; Expression={
        [math]::Round($_.Size / 1GB, 2)
    }}

    Agregar-Seccion "6.1 TIPO DE DISCO Y BUS" ($discosFisicos | Format-List)
}
catch {
    Agregar-Seccion "6.1 TIPO DE DISCO Y BUS" ("Informacion adicional no disponible.")
}

# 7. Herramientas de desarrollo
Write-Host "[7/8] Verificando herramientas..."

$herramientas = @( 
    "Compilador C++:"
    (Obtener-Version "g++" @("--version"))
    "Python:"
    (Obtener-Version "python" @("--version")) 
    "Git:"
    (Obtener-Version "git" @("--version"))
)

Agregar-Seccion "7. HERRAMIENTAS DE DESARROLLO" $herramientas

# 8. Bibliotecas de Python
Write-Host "[8/8] Verificando bibliotecas de Python..."

$bibliotecas = Obtener-Version "python" @(
    "-c",
    "import pandas; import matplotlib; print('Pandas:', pandas.__version__); print('Matplotlib:', matplotlib.__version__)"
)

Agregar-Seccion "8. BIBLIOTECAS DE PYTHON" $bibliotecas

Write-Host ""
Write-Host "Informacion recopilada correctamente." -ForegroundColor Green
Write-Host "Archivo generado:" -ForegroundColor Green
Write-Host $archivo