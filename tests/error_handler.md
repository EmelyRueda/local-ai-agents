# Gestor de errores

Workflow: `workflows/error_handler.json`.

- EH-01: en un workflow temporal de pruebas, configurar `flujo_errores` como Error Workflow y provocar un fallo controlado en una ejecución automática (por ejemplo, un nodo Stop And Error tras un disparador programado). No modificar los workflows principales para provocar fallos.
- EH-02: repetir el fallo y comprobar que se añade una segunda línea sin sobrescribir la primera.

Verificar desde la terminal:

```powershell
docker compose exec n8n cat /data/shared/errores.log
```

Cada línea debe incluir fecha, nombre del workflow, nodo y mensaje de error cuando estén disponibles. Eliminar o desactivar el workflow temporal al terminar. Las ejecuciones manuales no son una prueba fiable del Error Trigger; los errores tratados mediante `continueRegularOutput` tampoco necesariamente activan este gestor.
