@echo off
chcp 65001 >nul
echo =========================================================
echo   PROYECTO C2: BENCHMARK DE JERARQUIA DE MEMORIA Y CACHE
echo =========================================================
echo.

:: Verificar que existan las carpetas de salida
if not exist "datos" mkdir datos
if not exist "graficas" mkdir graficas

:: 1. Compilar y ejecutar benchmark principal
echo [1/5] Compilando benchmark.cpp...
g++ -O2 c++/benchmark.cpp -o c++/benchmark.exe
if %errorlevel% neq 0 (
    echo [ERROR] Fallo la compilacion de benchmark.cpp
    pause
    exit /b %errorlevel%
)
echo [2/5] Ejecutando benchmark principal...
.\c++\benchmark.exe
echo.

:: 2. Compilar y ejecutar extra de Localidad Espacial
echo [3/5] Compilando y ejecutando localidad_espacial.cpp...
g++ -O2 c++/localidad_espacial.cpp -o c++/localidad_espacial.exe
if %errorlevel% neq 0 (
    echo [ERROR] Fallo la compilacion de localidad_espacial.cpp
    pause
    exit /b %errorlevel%
)
pushd c++
.\localidad_espacial.exe
popd
echo.

:: 3. Compilar y ejecutar Detector de Linea de Cache (Stride)
echo [4/5] Compilando y ejecutando detector_linea_cache.cpp...
g++ -O2 c++/detector_linea_cache.cpp -o c++/detector_linea_cache.exe
if %errorlevel% neq 0 (
    echo [ERROR] Fallo la compilacion de detector_linea_cache.cpp
    pause
    exit /b %errorlevel%
)
pushd c++
.\detector_linea_cache.exe
popd
echo.

:: 4. Generar todas las graficas en Python
echo [5/5] Generando graficas con Python...
python python/graficar.py
python python/graficar_extra.py
python python/graficar_stride.py

echo.
echo =========================================================
echo   PROCESO COMPLETADO. Revise 'datos/' y 'graficas/'
echo =========================================================
pause