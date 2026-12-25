import matplotlib.pyplot as plt
import pandas as pd

# 1. Leer el archivo CSV que es generado por extra_localidad.cpp
datos = pd.read_csv('datos/resultados_localidad.csv')

# 2. Calcular cuántas veces es más lento por columnas
tiempo_filas = datos.loc[0, 'Tiempo_ms']
tiempo_cols = datos.loc[1, 'Tiempo_ms']
factor = tiempo_cols / tiempo_filas

# 3. Crear la gráfica de barras
plt.figure(figsize=(8, 6))
colores = ['#2ecc71', '#e74c3c']  # Verde (rápido) y Rojo (lento)
barras = plt.bar(
    datos['Metodo'], datos['Tiempo_ms'], color=colores, width=0.55
)

plt.title(
    f'Impacto de la Localidad Espacial en Caché\n(Matriz 4096x4096: {factor:.2f}x más lento por columnas)',
    fontsize=13,
    fontweight='bold',
)
plt.ylabel('Tiempo de ejecución (ms)', fontsize=12)
plt.grid(axis='y', linestyle='--', alpha=0.6)

# Poner el tiempo exacto encima de cada barra
for barra in barras:
  altura = barra.get_height()
  plt.text(
      barra.get_x() + barra.get_width() / 2.0,
      altura + (tiempo_cols * 0.02),
      f'{altura:.2f} ms',
      ha='center',
      va='bottom',
      fontsize=11,
      fontweight='bold',
  )

# Da un poco de espacio extra arriba para que no se corte el texto
plt.ylim(0, tiempo_cols * 1.15)

plt.tight_layout()
plt.savefig('graficas/grafica_localidad_espacial.png', dpi=300)
plt.show()