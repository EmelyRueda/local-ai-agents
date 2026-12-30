# Plan de pruebas funcionales

Casos manuales de aceptación derivados de los cuatro workflows de Tienda La Esquina. El proyecto académico fue probado según su autora; estos casos no constituyen un registro de ejecución del entorno reproducible nuevo.

## Preparación

- Iniciar Docker Compose, importar los workflows y asociar las credenciales de Ollama y PostgreSQL.
- Asociar `flujo_errores` a los tres workflows principales.
- Usar una base de pruebas con los datos de `database/02_seed.sql`, sin datos personales reales.
- Ejecutar los casos de inventario en orden o restaurar el stock de referencia entre casos. No restaurar ni borrar datos de una instalación real.
- Mantener los disparadores públicos y programados desactivados salvo cuando sean necesarios para una prueba controlada.

## Estado de verificación

Las conexiones de Ollama y PostgreSQL se verificaron en la interfaz de n8n. Los resultados funcionales de este plan están pendientes de comprobación en el nuevo entorno. Registrar fecha, resultado observado y estado (aprobado/fallido) al ejecutar cada caso.

## Casos

- [Clasificador](request_classifier.md)
- [Inventario](inventory_agent.md)
- [Reporte diario](daily_report.md)
- [Gestor de errores](error_handler.md)
