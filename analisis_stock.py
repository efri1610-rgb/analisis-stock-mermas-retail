import mysql.connector
import pandas as pd

conexion = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="logistica_retail"
)

print("✅ Conexión exitosa con la base de datos.\n")

consulta_reposicion = """
SELECT 
    id_producto,
    nombre,
    categoria,
    stock_actual,
    stock_minimo,
    (stock_minimo - stock_actual) + 10 AS unidades_a_pedir,
    ((stock_minimo - stock_actual) + 10) * coste_unitario AS coste_pedido
FROM productos
WHERE stock_actual < stock_minimo;
"""

df_reposicion = pd.read_sql(consulta_reposicion, conexion)

print("--- ALERTAS DE REPOSICIÓN ---")
print(df_reposicion)

df_reposicion.to_excel("orden_de_compra.xlsx", index=False)
print("\n📁 Archivo 'orden_de_compra.xlsx' generado correctamente.\n")

consulta_mermas = """
SELECT 
    p.categoria,
    SUM(m.unidades_perdidas) AS total_unidades_perdidas,
    SUM(m.unidades_perdidas * p.coste_unitario) AS coste_total_merma
FROM mermas m
JOIN productos p ON m.id_producto = p.id_producto
GROUP BY p.categoria
ORDER BY coste_total_merma DESC;
"""

df_mermas = pd.read_sql(consulta_mermas, conexion)

print("--- RESUMEN DE MERMAS POR CATEGORÍA ---")
print(df_mermas)

df_productos = pd.read_sql("SELECT * FROM productos;", conexion)
df_productos.to_csv("datos_productos.csv", index=False)
df_mermas.to_csv("datos_mermas.csv", index=False)

conexion.close()
