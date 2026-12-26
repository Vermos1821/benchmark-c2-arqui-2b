import matplotlib.pyplot as plt
import pandas as pd

# 1. Leer el CSV generado por detector_linea_cache.cpp
datos = pd.read_csv('datos/resultados_stride_cache.csv')

# 2. Crear la gráfica de línea con marcadores
plt.figure(figsize=(9, 5.5))
plt.plot(
    datos['Stride_Bytes'],
    datos['Tiempo_ns'],
    marker='o',
    color='#2980b9',
    linewidth=2.5,
    markersize=8,
    label='Tiempo por acceso (ns)',
)

# 3. Marcar con una línea vertical el tamaño típico de la línea de caché (64 bytes)
plt.axvline(
    x=64,
    color='#e74c3c',
    linestyle='--',
    linewidth=1.8,
    label='Línea de Caché (64 bytes)',
)

# Usar escala logarítmica base 2 en el eje X para que los saltos (4, 8, 16, 32...) se vean equidistantes
plt.xscale('log', base=2)
plt.xticks(datos['Stride_Bytes'], labels=datos['Stride_Bytes'].astype(str))

plt.title(
    'Detector Experimental de Línea de Caché (Prueba de Stride)\n'
    'Arreglo de 64 MB - Costo promedio por acceso',
    fontsize=13,
    fontweight='bold',
)
plt.xlabel('Salto entre accesos / Stride (bytes)', fontsize=12)
plt.ylabel('Tiempo promedio (ns / acceso)', fontsize=12)
plt.grid(True, linestyle='--', alpha=0.6)
plt.legend(fontsize=10)

# Mostrar el valor exacto encima de cada punto
for x, y in zip(datos['Stride_Bytes'], datos['Tiempo_ns']):
  plt.text(
      x,
      y + 1.0,
      f'{y:.2f}',
      ha='center',
      va='bottom',
      fontsize=9,
      fontweight='bold',
  )

plt.ylim(0, datos['Tiempo_ns'].max() * 1.18)
plt.tight_layout()
plt.savefig('graficas/grafica_stride_cache.png', dpi=300)
plt.show()