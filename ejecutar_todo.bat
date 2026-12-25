@echo off
chcp 65001 >nul
echo ===================================================
echo   PROYECTO C2: BENCHMARK DE JERARQUIA DE MEMORIA
echo ===================================================
echo.

:: Verificar que existan las carpetas de salida
if not exist "datos" mkdir datos
if not exist "graficas" mkdir graficas

:: 1. Compilar y ejecutar benchmark principal (si ya esta implementado)
echo [1/4] Compilando benchmark.cpp...
g++ -O2 c++/benchmark.cpp -o c++/benchmark.exe
if %errorlevel% neq 0 (
    echo [ERROR] Fallo la compilacion de benchmark.cpp
    pause
    exit /b %errorlevel%
)
echo [2/4] Ejecutando benchmark principal...
.\c++\benchmark.exe
echo.

:: 2. Compilar y ejecutar extra de Localidad Espacial
echo [3/4] Compilando y ejecutando extra_localidad.cpp...
g++ -O2 c++/extra_localidad.cpp -o c++/extra_localidad.exe
if %errorlevel% neq 0 (
    echo [ERROR] Fallo la compilacion de extra_localidad.cpp
    pause
    exit /b %errorlevel%
)
pushd c++
.\extra_localidad.exe
popd
echo.

:: 3. Generar graficas en Python
echo [4/4] Generando graficas con Python...
python python/graficar.py
python python/graficar_extra.py

echo.
echo ===================================================
echo   PROCESO COMPLETADO. Revise la carpeta 'graficas/'
echo ===================================================
pause