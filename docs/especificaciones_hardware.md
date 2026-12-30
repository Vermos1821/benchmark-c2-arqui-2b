# Especificaciones del hardware

## 1. Objetivo

Documentar las características del hardware y del entorno de desarrollo
utilizado para la ejecución de los benchmarks del proyecto C2 de
Arquitectura de Computadores.

Esta información permite interpretar los resultados experimentales,
comparar el rendimiento entre diferentes equipos y facilitar la
reproducibilidad de las pruebas.

## 2. Equipo de pruebas 1

Fecha de recopilación: 30/12/2026.

### 2.1. Información general

| Característica | Especificación |
|---|---|
| Fabricante | Lenovo |
| Modelo | 81W8 |
| Arquitectura | x86-64 |
| Sistema operativo | Windows 11 Home |
| Arquitectura del sistema operativo | 64 bits |
| Compilación del sistema operativo | 26300 |

### 2.2. Procesador

| Característica | Especificación |
|---|---|
| Procesador | Intel Core i7-1065G7 |
| Fabricante | Intel |
| Núcleos físicos | 4 |
| Procesadores lógicos | 8 |
| Frecuencia base nominal | 1.30 GHz |
| Frecuencia reportada por WMI | 1298 MHz |
| Arquitectura | Ice Lake |

### 2.3. Jerarquía de memoria caché

| Nivel | Capacidad total reportada |
|---|---|
| L1 | 320 KiB (192 + 128 KiB) |
| L2 | 2048 KiB (2 MiB) |
| L3 | 8192 KiB (8 MiB) |

Las capacidades corresponden a los valores obtenidos mediante
Win32_CacheMemory y Win32_Processor.

La distribución de la caché L1 entre datos e instrucciones y el tamaño
de línea de caché deberán verificarse adicionalmente.

### 2.4. Memoria RAM

| Característica | Especificación |
|---|---|
| Capacidad instalada | 8 GiB |
| Capacidad reconocida por el sistema | 7.8 GiB |
| Tecnología | DDR4 |
| Tasa de transferencia configurada | 2667 MT/s |
| Cantidad de módulos reportados | 2 |
| Capacidad por módulo | 4 GiB |
| Ancho de datos por módulo | 64 bits |
| Configuración de canales | Pendiente de verificación |
| Latencia CAS | Pendiente de verificación |

#### Módulos de memoria

| Módulo | Fabricante | Modelo | Capacidad |
|---|---|---|---|
| 1 | SK Hynix | HMA851S6JJR6N-VK | 4 GiB |
| 2 | Micron | 4ATF51264HZ-3G2J1 | 4 GiB |

### 2.5. Almacenamiento

| Característica | Especificación |
|---|---|
| Fabricante | Intel |
| Modelo | SSDPEKNW512G8L |
| Tipo de almacenamiento | SSD |
| Interfaz | NVMe |
| Capacidad comercial | 512 GB |
| Capacidad reportada | 476.94 GiB |

## 3. Entorno de desarrollo

| Herramienta | Versión utilizada |
|---|---|
| Compilador g++ (MSYS2) | 15.2.0 |
| Python | 3.13.0 |
| Git | 2.53.0.windows.2 |
| Pandas | 3.1.2 |
| Matplotlib | 3.11.2 |
| Editor de código | Visual Studio Code |

## 4. Recopilación automatizada de especificaciones

Para facilitar la reproducibilidad, el proyecto incluye el script:

`scripts/obtener_hardware.ps1`

Este script recopila automáticamente información relacionada con:

- Características generales del equipo.
- Sistema operativo.
- Procesador.
- Memoria caché.
- Memoria RAM.
- Dispositivos de almacenamiento.
- Herramientas de desarrollo.
- Bibliotecas de Python.

### 4.1. Ejecución

Desde la carpeta raíz del proyecto, abrir una terminal de PowerShell
y ejecutar:

```powershell
.\scripts\obtener_hardware.ps1
```

Si la política de ejecución de PowerShell impide ejecutar el script,
se puede utilizar:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\scripts\obtener_hardware.ps1"
```

### 4.2. Archivo generado

Los resultados se almacenan en la carpeta:

`datos/hardware/`

El archivo generado utiliza el siguiente formato:

`hardware_yyyyMMdd_HHmmss.txt`

Cada ejecución genera un registro identificado mediante la fecha y
hora de recopilación.

Los registros locales se excluyen del control de versiones mediante
el archivo `.gitignore`, evitando publicar información innecesaria
o generar conflictos entre los integrantes.

## 5. Relación del hardware con los benchmarks

Las características del hardware influyen directamente en los
resultados experimentales del proyecto.

| Componente | Influencia en el rendimiento |
|---|---|
| Procesador | Velocidad de ejecución de instrucciones y procesamiento de datos. |
| Caché L1 | Acceso rápido a datos e instrucciones de uso frecuente. |
| Caché L2 | Almacenamiento intermedio entre los niveles L1 y L3. |
| Caché L3 | Reducción de accesos a la memoria principal. |
| Memoria RAM | Latencia y ancho de banda de la memoria principal. |
| SSD NVMe | Rendimiento de las operaciones de almacenamiento. |
| Sistema operativo | Planificación de procesos y administración de recursos. |
| Compilador | Optimización de instrucciones y accesos a memoria. |

## 6. Consideraciones y limitaciones

- Las frecuencias del procesador pueden variar durante la ejecución.
- La capacidad de memoria disponible puede diferir de la instalada.
- La información obtenida mediante WMI depende del hardware y del
  firmware de cada computadora.
- La latencia CAS y la configuración de canales de memoria requieren
  una verificación adicional.
- Los valores teóricos de rendimiento no necesariamente coinciden
  con los resultados experimentales.
- Los resultados pueden verse afectados por procesos en segundo plano,
  temperatura, optimizaciones del compilador y administración de energía.

## 7. Validación en otros equipos

Para comprobar la reproducibilidad del proyecto, se deberán ejecutar
el script de recopilación de hardware y los benchmarks en al menos
una computadora adicional.

Las especificaciones y los resultados obtenidos permitirán identificar
las diferencias de rendimiento asociadas a la arquitectura y a la
configuración de cada equipo.

Estado de validación:

| Equipo | Script de hardware | Benchmark |
|---|---|---|
| Equipo 1 - Lenovo | Validado | Ejecución preliminar |
| Equipo 2 | Pendiente | Pendiente |
