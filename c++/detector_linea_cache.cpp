// Proyecto C2: Detector Experimental de Línea de Caché
// Recorre un arreglo de 64 MB saltando de a 1, 2, 4, 8, 16, 32, 64 y 128 enteros
// para demostrar el tamaño de la línea de caché (64 bytes = 16 enteros de 4 bytes).

#include <iostream>
#include <vector>
#include <chrono>
#include <fstream>
#include <iomanip>

using namespace std;

int main() {
    // 16 millones de enteros * 4 bytes = 64 MB (más grande que la caché L3)
    const size_t TAMANO = 16 * 1024 * 1024;
    vector<int> arreglo(TAMANO, 1);

    // Variable volatile para evitar que el compilador (-O2) elimine el bucle
    volatile long long suma = 0;

    // Archivo CSV en la carpeta ../datos/ (cuando se ejecuta desde c++)
    ofstream archivo("../datos/resultados_stride_cache.csv");
    if (!archivo.is_open()) {
        cerr << "Error al crear '../datos/resultados_stride_cache.csv'.\n";
        return 1;
    }
    archivo << "Stride_Enteros,Stride_Bytes,Tiempo_ns\n";

    cout << "Iniciando Detector de Linea de Cache (Arreglo de 64 MB)...\n\n";
    cout << "+-------------+---------------+--------------------+\n";
    cout << "| " << left << setw(11) << "Salto (int)"
         << " | " << left << setw(13) << "Salto (bytes)"
         << " | " << left << setw(18) << "Tiempo (ns/acceso)" << " |\n";
    cout << "+-------------+---------------+--------------------+\n";

    // Probamos saltos: 1, 2, 4, 8, 16, 32, 64, 128 enteros
    for (size_t stride = 1; stride <= 128; stride *= 2) {
        long long suma_local = 0;

        auto inicio = chrono::high_resolution_clock::now();

        // Se conserva fija la cantidad de iteraciones (ej. 16 millones)
        // para que la única variable sea la distancia entre accesos en memoria
        for (size_t i = 0; i < TAMANO; i += stride) {
            suma_local += arreglo[i];
        }

        // Si el salto es grande, se hacen menos iteraciones; escalamos el tiempo
        // por operación para comparar de forma justa el costo por acceso
        auto fin = chrono::high_resolution_clock::now();
        double tiempo_ms = chrono::duration<double, milli>(fin - inicio).count();
        double accesos = static_cast<double>(TAMANO) / stride;
        double ns_por_acceso = (tiempo_ms * 1e6) / accesos;

        suma = suma_local;

        cout << "| " << right << setw(11) << stride
             << " | " << right << setw(13) << (stride * sizeof(int))
             << " | " << right << setw(8) << fixed << setprecision(2) << ns_por_acceso << " ns/acceso" << " |\n";

        archivo << stride << "," << (stride * sizeof(int)) << "," << ns_por_acceso << "\n";
    }

    cout << "+-------------+---------------+--------------------+\n";

    archivo.close();
    cout << "\nArchivo 'resultados_stride_cache.csv' generado correctamente.\n";
    return 0;
}