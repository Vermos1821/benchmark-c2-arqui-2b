import matplotlib.pyplot as plt
import pandas as pd

# 1. Leer el archivo CSV con los datos del benchmark
datos = pd.read_csv('datos/resultados.csv')

# ---------------------------------------------------------
# GRÁFICA 1: El "Efecto Escalón" (Latencia vs Tamaño)
# Filtramos 'Disco' porque su latencia es tan enorme que aplastaría
# los escalones de L1, L2, L3 y RAM en esta gráfica.
# ---------------------------------------------------------
datos_memoria = datos[datos['Nivel'] != 'Disco']

plt.figure(figsize=(10, 6))
plt.plot(
    datos_memoria['Tamano_KB'],
    datos_memoria['Latencia_ns'],
    marker='o',
    linestyle='-',
    color='#1f77b4',
    linewidth=2,
)

# Hacemos una escala logarítmica en el eje X para ver bien KB y MB juntos
plt.xscale('log', base=2)
plt.title(
    'Jerarquía de Memoria: Latencia según Tamaño del Bloque',
    fontsize=14,
    fontweight='bold',
)
plt.xlabel('Tamaño del bloque (KB) - Escala Log2', fontsize=12)
plt.ylabel('Latencia por acceso (nanosegundos)', fontsize=12)
plt.grid(True, which='both', linestyle='--', alpha=0.6)

# Etiquetamos los puntos con el nivel de memoria (L1, L2, L3, RAM)
for i, fila in datos_memoria.iterrows():
  plt.annotate(
      fila['Nivel'],
      (fila['Tamano_KB'], fila['Latencia_ns']),
      textcoords='offset points',
      xytext=(0, 8),
      ha='center',
      fontsize=8,
  )

plt.tight_layout()
plt.savefig('graficas/grafica_latencia_escalon.png', dpi=300)  # Guarda imagen HD
plt.show()  # Muestra la ventana interactiva

# ---------------------------------------------------------
# GRÁFICA 2: Comparativa de Ancho de Banda (L1 vs L2 vs L3 vs RAM vs Disco)
# Agrupamos por 'Nivel' y sacamos el promedio de velocidad en MB/s
# ---------------------------------------------------------
orden_niveles = ['L1', 'L2', 'L3', 'RAM', 'Disco']
promedios = (
    datos.groupby('Nivel')['AnchoBanda_MBs'].mean().reindex(orden_niveles)
)

plt.figure(figsize=(9, 6))
colores = ['#2ecc71', '#3498db', '#9b59b6', '#e67e22', '#e74c3c']
barras = plt.bar(promedios.index, promedios.values, color=colores)

# Escala logarítmica realizada en Y porque L1 es cientos de veces más rápido que Disco
plt.yscale('log')
plt.title(
    'Comparativa de Ancho de Banda por Nivel de Jerarquía',
    fontsize=14,
    fontweight='bold',
)
plt.xlabel('Nivel de Memoria / Almacenamiento', fontsize=12)
plt.ylabel('Ancho de Banda (MB/s) - Escala Logarítmica', fontsize=12)
plt.grid(axis='y', linestyle='--', alpha=0.6)

# Poner el número exacto encima de cada barra
for barra in barras:
  altura = barra.get_height()
  if pd.notna(altura):
    plt.text(
        barra.get_x() + barra.get_width() / 2.0,
        altura * 1.15,
        f'{altura:,.0f} MB/s',
        ha='center',
        va='bottom',
        fontsize=9,
        fontweight='bold',
    )

plt.ylim(top=promedios.max() * 1.8)

plt.tight_layout()
plt.savefig('graficas/grafica_ancho_banda.png', dpi=300)  # Guarda imagen HD
plt.show()