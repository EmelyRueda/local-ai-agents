# Reporte diario

Workflow: `workflows/daily_report.json`.

Ejecutar manualmente con los datos iniciales (independientemente de las pruebas de inventario). La consulta selecciona `stock <= stock_minimo` y calcula `stock_minimo * 2 - stock`.

| Producto | Stock | Mínimo | Pedido esperado |
|---|---:|---:|---:|
| Gaseosa 1.5 L | 4 | 10 | 16 |
| Huevos cubeta x30 | 3 | 5 | 7 |
| Panela 500 g | 2 | 6 | 10 |
| Queso costeño 500 g | 4 | 4 | 4 |

- DR-01: verificar las cuatro filas y cantidades en el archivo `/data/shared/pedido_proveedor_YYYY-MM-DD.txt` (fecha de Bogotá).
- DR-02: ejecutar nuevamente el mismo día y comprobar que se reemplaza el archivo, sin duplicar líneas.
- DR-03: en una base de pruebas sin faltantes, comprobar que no se genera un archivo nuevo; un archivo previo puede permanecer.
- DR-04: comprobar la configuración cron `0 7 * * *` y zona `America/Bogota`. La ejecución programada requiere publicar el workflow.

El saludo generado por Ollama no se incorpora al texto final en la implementación actual. El archivo es una propuesta de reposición, no un pedido enviado al proveedor.
