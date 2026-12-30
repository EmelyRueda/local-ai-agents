# Agente de inventario

Workflow: `workflows/inventory_agent.json`.

Usar el chat de prueba. Con el catálogo inicial, la panela tiene 2 unidades. Ejecutar en orden, en la misma sesión.

| ID | Mensaje | Resultado esperado |
|---|---|---|
| IN-01 | ¿Cuánta panela queda? | consulta; 2 unidades |
| IN-02 | Llegaron 5 panelas | registrado; entrada de 5; stock 7 |
| IN-03 | Vendí 2 panelas | registrado; salida de 2; stock 5 |
| IN-04 | ¿Cuánto queda de esa? | consulta; 5 unidades |
| IN-05 | Vendí 100 panelas | stock_insuficiente; stock 5 |
| IN-06 | Vendí 0 panelas | cantidad_invalida; stock 5 |
| IN-07 | Registra 2 panelas | aclarar_tipo; stock 5 |
| IN-08 | ¿Cuánto mango queda? | no_existe; sin movimiento |

Verificar `SELECT nombre, stock FROM productos WHERE nombre = 'Panela 500 g';` y `SELECT * FROM movimientos ORDER BY id DESC;`. Solo IN-02 e IN-03 deben añadir movimientos. La actualización de stock y el registro se realizan en una misma sentencia SQL.

Limitaciones: la interpretación usa expresiones regulares y coincidencias de palabras; nombres ambiguos, negaciones y mensajes con varias cantidades requieren pruebas adicionales antes de uso real. No se afirma que el agente tenga autorización de usuarios ni protección completa contra operaciones involuntarias.
