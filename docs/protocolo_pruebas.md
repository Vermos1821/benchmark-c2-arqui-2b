# Protocolo de pruebas y reproducibilidad

## 1. Objetivo

Establecer un procedimiento estandarizado para la ejecución de los
benchmarks del proyecto C2 de Arquitectura de Computadores, con el
propósito de obtener resultados comparables, reducir la influencia
de factores externos y facilitar la reproducción de los experimentos
en diferentes computadoras.

## 2. Alcance

El protocolo contempla las siguientes pruebas:

- Latencia de acceso a los niveles de memoria caché.
- Latencia de acceso a la memoria RAM.
- Ancho de banda de la jerarquía de memoria.
- Rendimiento del almacenamiento secundario.
- Influencia de la localidad espacial.
- Comportamiento de los accesos con diferentes tamaños de salto
  de memoria (stride).

Las pruebas deberán ejecutarse de acuerdo con las funcionalidades
disponibles en la versión del proyecto utilizada.

## 3. Requisitos previos

### 3.1. Software

- Sistema operativo Windows de 64 bits.
- Compilador g++ mediante MSYS2.
- Python 3.
- Git.
- Pandas.
- Matplotlib.

Visual Studio Code se recomienda como entorno de desarrollo,
aunque no es obligatorio para ejecutar los benchmarks.

### 3.2. Verificación del entorno

Desde una terminal ubicada en la raíz del proyecto, ejecutar:

```powershell
g++ --version
python --version
git --version
```

Instalar las dependencias de Python:

```powershell
python -m pip install -r requirements.txt
```

Verificar la disponibilidad de las bibliotecas:

```powershell
python -c "import pandas; import matplotlib; print('Dependencias correctas')"
```

## 4. Preparación del equipo

Antes de iniciar las pruebas se recomienda:

1. Conectar el equipo a la corriente eléctrica, si es portátil.
2. Mantener el mismo modo de energía durante todas las pruebas.
3. Cerrar aplicaciones que no sean necesarias.
4. Evitar descargas, actualizaciones y procesos intensivos.
5. Comprobar que exista suficiente memoria RAM disponible.
6. Verificar que exista suficiente espacio de almacenamiento.
7. Evitar ejecutar varios benchmarks simultáneamente.
8. Registrar las características del hardware y del software.
9. Mantener condiciones térmicas similares entre las ejecuciones.

Estas medidas permiten reducir las variaciones provocadas por la
carga del sistema operativo, la administración de energía y la
competencia por los recursos del equipo.

## 5. Registro de las especificaciones del hardware

Ejecutar el script de recopilación desde PowerShell:

```powershell
.\scripts\obtener_hardware.ps1
```

En caso de restricciones de ejecución:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\scripts\obtener_hardware.ps1"
```

El archivo generado se encontrará en:

`datos/hardware/`

Se deberá conservar el registro correspondiente al equipo utilizado
durante las pruebas.

Las características relevantes se documentarán siguiendo la
estructura definida en `docs/especificaciones_hardware.md`.

## 6. Ejecución de los benchmarks

### 6.1. Identificación de la versión

Antes de ejecutar las pruebas, registrar:

- Rama utilizada.
- Identificador del commit.
- Fecha de ejecución.
- Versión del compilador.
- Opciones de compilación utilizadas.
- Parámetros de los experimentos.

Se deberá utilizar la misma versión del código para realizar
comparaciones entre diferentes equipos.

### 6.2. Ejecución automatizada

Desde la raíz del proyecto, ejecutar:

```powershell
.\ejecutar_todo.bat
```

El archivo permite automatizar las tareas de compilación,
ejecución y generación de gráficas que estén configuradas
en la versión correspondiente del proyecto.

### 6.3. Verificación de resultados

Una vez finalizada la ejecución, comprobar:

- Que no existan errores de compilación.
- Que los programas finalicen correctamente.
- Que los archivos CSV correspondientes hayan sido generados
  o actualizados.
- Que los archivos contengan datos válidos.
- Que las gráficas correspondan a los datos experimentales.
- Que las unidades de medida sean consistentes.

La existencia de un archivo CSV o una gráfica no garantiza
por sí sola que los datos provengan de una medición real.
Se deberá verificar su procedencia.

## 7. Repetición de los experimentos

Se propone realizar una ejecución preliminar de calentamiento,
seguida de cinco ejecuciones registradas de cada benchmark.

La ejecución preliminar no se incluirá en los cálculos estadísticos.

Para cada repetición se deberán conservar los resultados antes
de iniciar la siguiente, especialmente si los programas
sobrescriben los archivos CSV.

Durante las repeticiones se deberán mantener constantes:

- El código fuente.
- Las opciones de compilación.
- Los tamaños de los datos.
- Los parámetros de acceso a memoria.
- El modo de energía.
- Las condiciones generales del equipo.

En las pruebas de almacenamiento se deberá indicar si se está
midiendo el acceso al dispositivo o si los resultados pueden
estar influenciados por la caché del sistema operativo.

## 8. Tratamiento de los resultados

Para cada conjunto de mediciones se recomienda calcular:

- Media aritmética.
- Mediana.
- Valor mínimo.
- Valor máximo.
- Desviación estándar.

La media permite representar el comportamiento general,
mientras que la mediana reduce la influencia de valores extremos.

La desviación estándar permite identificar la variabilidad
entre las diferentes ejecuciones.

Los valores atípicos no deberán eliminarse sin una
justificación técnica.

### 8.1. Unidades de medida

| Magnitud | Unidad recomendada |
|---|---|
| Latencia de memoria | ns |
| Tiempo de ejecución | ms |
| Ancho de banda | MB/s |
| Capacidad de memoria | KiB, MiB o GiB |
| Tamaño de salto | Bytes |
| Tasa de transferencia de RAM | MT/s |

Se deberá distinguir entre las unidades decimales
(MB, GB) y las unidades binarias (MiB, GiB).

## 9. Comparación entre equipos

Para comparar los resultados obtenidos en diferentes
computadoras se deberán utilizar:

- La misma versión del proyecto.
- Las mismas opciones de compilación.
- Los mismos tamaños de datos.
- El mismo número de repeticiones.
- Las mismas unidades de medida.
- El mismo procedimiento experimental.

Las diferencias de hardware deberán registrarse y considerarse
durante el análisis de los resultados.

No se espera que dos computadoras diferentes produzcan valores
idénticos, sino que las mediciones puedan obtenerse siguiendo
el mismo procedimiento y presenten un comportamiento coherente
con las características de cada arquitectura.

## 10. Criterios de validación

| ID | Criterio | Resultado esperado |
|---|---|---|
| CP-01 | Disponibilidad del compilador | g++ reconocido correctamente |
| CP-02 | Disponibilidad de Python | Python reconocido correctamente |
| CP-03 | Dependencias | Pandas y Matplotlib disponibles |
| CP-04 | Registro del hardware | Archivo TXT generado |
| CP-05 | Compilación | Sin errores |
| CP-06 | Ejecución | Programas finalizados correctamente |
| CP-07 | Resultados | Archivos CSV válidos |
| CP-08 | Visualización | Gráficas generadas correctamente |
| CP-09 | Repetibilidad | Variabilidad registrada y analizada |
| CP-10 | Reproducibilidad | Ejecución satisfactoria en otro equipo |

## 11. Registro de las pruebas

| Característica | Equipo 1 | Equipo 2 |
|---|---|---|
| Procesador | Intel Core i7-1065G7 | Pendiente |
| Memoria RAM | 8 GiB DDR4 | Pendiente |
| Almacenamiento | SSD NVMe | Pendiente |
| Sistema operativo | Windows 11 Home | Pendiente |
| Compilador | g++ 15.2.0 | Pendiente |
| Script de hardware | Validado | Pendiente |
| Ejecución preliminar | Realizada | Pendiente |
| Benchmark definitivo | Pendiente | Pendiente |
| Número de repeticiones registradas | Pendiente | Pendiente |
| Validación final | Pendiente | Pendiente |

## 12. Factores que pueden afectar los resultados

Los resultados experimentales pueden verse afectados por:

- Sobrecarga del sistema operativo.
- Cambios de contexto.
- Procesos en segundo plano.
- Frecuencia dinámica del procesador.
- Temperatura y limitaciones térmicas.
- Latencia CAS de la memoria RAM.
- Contención y arbitraje de los recursos de comunicación.
- Fallos y aciertos de memoria caché.
- Mecanismos de precarga de datos.
- Optimizaciones del compilador.
- Caché del sistema operativo en operaciones de almacenamiento.

Estos factores deberán considerarse al comparar los resultados
teóricos con las mediciones experimentales.

## 13. Control de versiones

Los scripts, programas y documentos necesarios para reproducir
las pruebas deberán mantenerse en el repositorio del proyecto.

Los registros locales del hardware se excluyen mediante
el archivo `.gitignore`.

Los resultados experimentales que se utilicen en el informe
deberán conservarse de forma organizada, indicando el equipo,
la versión del código y las condiciones de ejecución.

Se evitará sobrescribir los resultados oficiales de otros
integrantes sin previa coordinación.

## 14. Conclusión

La aplicación de este protocolo permite establecer condiciones
consistentes para la ejecución de los benchmarks y facilita
la comparación de resultados entre diferentes arquitecturas.

El registro de las características del hardware, las versiones
del software y las condiciones experimentales contribuye a
la reproducibilidad del proyecto y proporciona una base para
el análisis crítico de las diferencias entre el rendimiento
teórico y el rendimiento observado.