# Proyecto C2 - Análisis de rendimiento de buses y jerarquía de memoria

**Escuela Politécnica Nacional**  
**Asignatura:** Arquitectura de Computadores  
**Período académico:** 2026-B

## 1. Descripción del proyecto

Este proyecto tiene como finalidad analizar experimentalmente el
rendimiento de la jerarquía de memoria y su relación con los buses
y mecanismos de comunicación de una computadora.

Mediante benchmarks desarrollados en C++ y herramientas de
visualización implementadas en Python, se busca estudiar el
comportamiento de los diferentes niveles de memoria, considerando
factores como la latencia, el ancho de banda, la localidad espacial
y los patrones de acceso a los datos.

Los resultados experimentales servirán como base para comparar
el rendimiento teórico con el rendimiento observado en equipos reales.

## 2. Objetivos

### Objetivo general

Analizar el rendimiento de la jerarquía de memoria y su relación
con los mecanismos de comunicación del computador mediante
pruebas experimentales y herramientas de visualización.

### Objetivos específicos

- Evaluar la latencia de acceso a los diferentes niveles de memoria.
- Analizar el ancho de banda de la jerarquía de memoria.
- Estudiar la influencia de la localidad espacial.
- Analizar el comportamiento de diferentes saltos de memoria (stride).
- Relacionar los resultados con las características del hardware.
- Comparar los valores teóricos con los resultados experimentales.
- Facilitar la reproducibilidad de los benchmarks en otros equipos.

## 3. Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| C++ | Implementación de los benchmarks. |
| Python | Procesamiento y visualización de resultados. |
| Pandas | Lectura y tratamiento de archivos CSV. |
| Matplotlib | Generación de gráficas. |
| PowerShell | Recopilación de especificaciones del hardware. |
| Batch | Automatización de la ejecución del proyecto. |
| Git y GitHub | Control de versiones y trabajo colaborativo. |
| Visual Studio Code | Entorno de desarrollo recomendado. |

## 4. Estructura del repositorio

```text
benchmark-c2-arqui-2b/
|
|-- .vscode/
|   `-- settings.json
|
|-- c++/
|   |-- benchmark.cpp
|   |-- detector_linea_cache.cpp
|   |-- extra_localidad.cpp
|   `-- localidad_espacial.cpp
|
|-- datos/
|   |-- resultados.csv
|   |-- resultados_localidad.csv
|   `-- resultados_stride_cache.csv
|
|-- graficas/
|   |-- grafica_ancho_banda.png
|   |-- grafica_latencia_escalon.png
|   |-- grafica_localidad_espacial.png
|   `-- grafica_stride_cache.png
|
|-- python/
|   |-- graficar.py
|   |-- graficar_extra.py
|   `-- graficar_stride.py
|
|-- docs/
|   |-- especificaciones_hardware.md
|   `-- protocolo_pruebas.md
|
|-- scripts/
|   `-- obtener_hardware.ps1
|
|-- .gitignore
|-- ejecutar_todo.bat
|-- requirements.txt
`-- README.md
```

### Descripción de los directorios

| Directorio | Contenido |
|---|---|
| c++/ | Código fuente de los benchmarks. |
| python/ | Scripts de procesamiento y generación de gráficas. |
| datos/ | Resultados almacenados en archivos CSV. |
| graficas/ | Visualizaciones generadas a partir de los datos. |
| docs/ | Documentación técnica y metodología experimental. |
| scripts/ | Herramientas auxiliares de automatización. |
| .vscode/ | Configuración del entorno de desarrollo. |

La estructura puede ampliarse conforme avance la implementación
de los benchmarks.

## 5. Requisitos del sistema

### 5.1. Hardware

- Computadora con arquitectura de 64 bits.
- Memoria RAM suficiente para los tamaños de datos utilizados.
- Espacio de almacenamiento disponible para los resultados.
- Procesador compatible con el compilador utilizado.

### 5.2. Software

- Windows de 64 bits.
- Git.
- MSYS2 con compilador g++.
- Python 3.
- Pandas.
- Matplotlib.
- Visual Studio Code (opcional).

### 5.3. Entorno de referencia

Las pruebas preliminares se realizaron utilizando:

| Herramienta | Versión |
|---|---|
| Sistema operativo | Windows 11 Home |
| g++ (MSYS2) | 15.2.0 |
| Python | 3.13.0 |
| Git | 2.53.0.windows.2 |
| Pandas | 3.1.2 |
| Matplotlib | 3.11.2 |

Estas versiones corresponden al entorno de referencia y no
representan necesariamente los requisitos mínimos del proyecto.

## 6. Instalación y configuración

### 6.1. Clonar el repositorio

```bash
git clone https://github.com/Vermos1821/benchmark-c2-arqui-2b.git
```

Ingresar a la carpeta del proyecto:

```bash
cd benchmark-c2-arqui-2b
```

También es posible clonar el repositorio mediante la opción
Git: Clone de Visual Studio Code.

### 6.2. Configurar el compilador C++

Instalar MSYS2 desde su sitio oficial:

https://www.msys2.org/

Desde la terminal MSYS2 UCRT64, instalar el compilador:

```bash
pacman -Syu
```

Si MSYS2 solicita cerrar la terminal, volver a abrirla y
continuar con la actualización antes de instalar el compilador.

```bash
pacman -S mingw-w64-ucrt-x86_64-gcc
```

Agregar al PATH de Windows la carpeta de ejecutables de
UCRT64, según la ubicación de instalación.

Ruta habitual:

```text
C:\msys64\ucrt64\bin
```

Verificar la instalación:

```powershell
g++ --version
```

### 6.3. Configurar Python

Descargar Python desde:

https://www.python.org/downloads/

Durante la instalación, habilitar la opción para agregar
Python al PATH, si está disponible.

Verificar la instalación:

```powershell
python --version
```

### 6.4. Instalar las dependencias

Desde la raíz del proyecto, ejecutar:

```powershell
python -m pip install -r requirements.txt
```

Comprobar que las bibliotecas estén disponibles:

```powershell
python -c "import pandas; import matplotlib; print('Dependencias correctas')"
```

## 7. Ejecución del proyecto

### 7.1. Registro del hardware

Antes de realizar las pruebas, ejecutar desde PowerShell:

```powershell
.\scripts\obtener_hardware.ps1
```

Si la política de ejecución impide iniciar el script:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\scripts\obtener_hardware.ps1"
```

El registro generado se almacenará en:

```text
datos/hardware/
```

El archivo incluirá información del procesador, memoria caché,
RAM, almacenamiento, sistema operativo y herramientas utilizadas.

### 7.2. Ejecución automatizada

Desde la raíz del proyecto, ejecutar:

```powershell
.\ejecutar_todo.bat
```

Este archivo automatiza las operaciones de compilación,
ejecución y generación de gráficas configuradas en el proyecto.

Se recomienda revisar los mensajes de la terminal para
comprobar que no existan errores durante la ejecución.

### 7.3. Compilación manual de C++

Como ejemplo, para compilar el archivo principal:

```powershell
g++ -O2 -std=c++17 "c++/benchmark.cpp" -o benchmark.exe
```

Ejecutar el programa:

```powershell
.\benchmark.exe
```

El comando anterior es un ejemplo de compilación individual.
Las opciones definitivas deberán coincidir con las establecidas
en ejecutar_todo.bat y en el protocolo experimental.

### 7.4. Generación manual de gráficas

Desde la raíz del proyecto:

```powershell
python python/graficar.py
python python/graficar_extra.py
python python/graficar_stride.py
```

Los scripts requieren que los archivos CSV correspondientes
existan y contengan datos válidos.

## 8. Benchmarks

### 8.1. Latencia de memoria

Permite estudiar el tiempo requerido para acceder a los datos
en diferentes niveles de la jerarquía de memoria.

### 8.2. Ancho de banda

Analiza la cantidad de datos que pueden transferirse por
unidad de tiempo entre los componentes del sistema.

### 8.3. Localidad espacial

Compara patrones de acceso a memoria para estudiar cómo la
distribución de los datos afecta el aprovechamiento de la caché.

### 8.4. Saltos de memoria (stride)

Analiza la influencia de diferentes distancias entre accesos
consecutivos a memoria sobre el rendimiento.

### 8.5. Almacenamiento secundario

Busca evaluar el comportamiento de las operaciones de acceso
al almacenamiento y su relación con la jerarquía de memoria.

El alcance definitivo de cada prueba dependerá de la
implementación final de los benchmarks.

## 9. Resultados y visualización

Los resultados se organizan en archivos CSV dentro del
directorio datos/.

Las gráficas se almacenan en el directorio graficas/.

| Archivo | Descripción |
|---|---|
| grafica_latencia_escalon.png | Representación de la latencia de memoria. |
| grafica_ancho_banda.png | Comparación del ancho de banda. |
| grafica_localidad_espacial.png | Comparación de patrones de acceso. |
| grafica_stride_cache.png | Comportamiento según el tamaño del salto. |

Los archivos preliminares deberán verificarse antes de
considerarlos resultados experimentales definitivos.

## 10. Reproducibilidad

Para obtener resultados comparables entre diferentes equipos,
se recomienda:

1. Utilizar la misma versión del código fuente.
2. Mantener las mismas opciones de compilación.
3. Registrar las especificaciones del hardware.
4. Cerrar aplicaciones innecesarias.
5. Mantener condiciones de ejecución similares.
6. Realizar varias repeticiones de cada benchmark.
7. Conservar los resultados de cada ejecución.
8. Analizar la variabilidad de las mediciones.

La metodología completa se encuentra en:

- [Especificaciones del hardware](docs/especificaciones_hardware.md)
- [Protocolo de pruebas](docs/protocolo_pruebas.md)

## 11. Solución de problemas frecuentes

### El comando g++ no se reconoce

Verificar que el compilador esté instalado y que su carpeta
bin se encuentre incluida en el PATH de Windows.

### El comando python no se reconoce

Comprobar la instalación de Python y su configuración en el PATH.

### ModuleNotFoundError

Instalar las dependencias del proyecto:

```powershell
python -m pip install -r requirements.txt
```

### PowerShell impide ejecutar el script

Utilizar el comando alternativo indicado en la sección 7.1.

### No se generan las gráficas

Comprobar que los archivos CSV existan, que sus datos sean
válidos y que los scripts se ejecuten desde la raíz del proyecto.

### Los resultados cambian entre ejecuciones

Las variaciones pueden estar relacionadas con procesos en
segundo plano, temperatura, frecuencia del procesador,
administración de energía y comportamiento de la memoria caché.

Consultar el protocolo de pruebas para reducir estos factores.

## 12. Limitaciones

Los resultados experimentales dependen de las características
del hardware, del sistema operativo, del compilador y de las
condiciones en las que se ejecutan los benchmarks.

Los valores teóricos representan condiciones ideales que no
necesariamente se alcanzan durante una ejecución real.

La sobrecarga del sistema, la latencia CAS, el arbitraje,
la contención de recursos y los mecanismos de caché pueden
influir en el rendimiento observado.

## 13. Trabajo colaborativo

El proyecto utiliza Git y GitHub para organizar el desarrollo
mediante ramas individuales.

Cada integrante desarrolla sus actividades en su rama asignada
y posteriormente integra sus aportes mediante Pull Requests
hacia la rama principal.

Los resultados generados localmente no deberán sobrescribir
los resultados oficiales sin previa coordinación del equipo.

## 14. Estado del proyecto

Proyecto académico en desarrollo.

La implementación de los benchmarks, la validación experimental
en diferentes equipos y el análisis final de resultados se
actualizarán conforme avance el trabajo del equipo.

## 15. Referencias y recursos

- MSYS2: https://www.msys2.org/
- Python: https://docs.python.org/3/
- GCC: https://gcc.gnu.org/onlinedocs/
- Pandas: https://pandas.pydata.org/docs/
- Matplotlib: https://matplotlib.org/stable/
- Git: https://git-scm.com/doc

---