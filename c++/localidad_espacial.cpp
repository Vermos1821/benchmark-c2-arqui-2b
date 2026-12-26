// Extra - Proyecto C2: Localidad Espacial (Row-Major vs Column-Major)
// Mide la diferencia de tiempo entre recorrer una matriz por filas vs por columnas
// y exporta los resultados a 'resultados_localidad.csv'.

#include <iostream>
#include <vector>
#include <chrono>
#include <fstream>
#include <iomanip>

using namespace std;

int main() {
    // Matriz de 4096 x 4096 enteros (~64 MB), más grande que la caché L3
    // para asegurarnos que los datos no quepan enteros en la caché y salgan a RAM.
    const int N = 4096;
    vector<int> matriz(N * N, 1);

    // Variable volatile para que el compilador no elimine los bucles al optimizar (-O2 / -O3)
    volatile long long suma = 0;

    cout << "Iniciando prueba de Localidad Espacial (" << N << "x" << N << ", ~64 MB)...\n";

    // ---------------------------------------------------------
    // 1. RECORRIDO POR FILAS (Row-Major) -> Aprovecha Caché L1
    // ---------------------------------------------------------
    auto inicio_filas = chrono::high_resolution_clock::now();
    long long sum_f = 0;
    for (int i = 0; i < N; ++i) {
        for (int j = 0; j < N; ++j) {
            sum_f += matriz[i * N + j];
        }
    }
    suma = sum_f;
    auto fin_filas = chrono::high_resolution_clock::now();
    double tiempo_filas_ms = chrono::duration<double, milli>(fin_filas - inicio_filas).count();

    // ---------------------------------------------------------
    // 2. RECORRIDO POR COLUMNAS (Column-Major) -> Cache Misses
    // ---------------------------------------------------------
    auto inicio_cols = chrono::high_resolution_clock::now();
    long long sum_c = 0;
    for (int j = 0; j < N; ++j) {
        for (int i = 0; i < N; ++i) {
            sum_c += matriz[i * N + j];
        }
    }
    suma = sum_c;
    auto fin_cols = chrono::high_resolution_clock::now();
    double tiempo_cols_ms = chrono::duration<double, milli>(fin_cols - inicio_cols).count();

    // Mostrar resultados en consola
    cout << fixed << setprecision(2);
    cout << "\n--- RESULTADOS ---\n";
    cout << "Por Filas (Row-Major):       " << tiempo_filas_ms << " ms\n";
    cout << "Por Columnas (Column-Major): " << tiempo_cols_ms << " ms\n";
    cout << "Diferencia:                  " << (tiempo_cols_ms / tiempo_filas_ms) << "x mas lento por columnas\n";

    // ---------------------------------------------------------
    // 3. EXPORTAR A CSV PARA GRAFICAR EN PYTHON
    // ---------------------------------------------------------
    ofstream archivo("../datos/resultados_localidad.csv");
    if (archivo.is_open()) {
        archivo << "Metodo,Tiempo_ms\n";
        archivo << "Row-Major (Filas)," << tiempo_filas_ms << "\n";
        archivo << "Column-Major (Columnas)," << tiempo_cols_ms << "\n";
        archivo.close();
        cout << "\nArchivo 'resultados_localidad.csv' generado correctamente.\n";
    } else {
        cerr << "\nError al crear 'resultados_localidad.csv'.\n";
        return 1;
    }

    return 0;
}