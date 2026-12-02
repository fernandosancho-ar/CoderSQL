# Proyecto Retail – SQL
 
Esquema base de un sistema de ventas minoristas en PostgreSQL, con las tablas `clientes`, `productos` y `ventas`, sus restricciones de integridad y una carga inicial de datos.
 
## Cómo ejecutarlo
 
1. En pgAdmin o DBeaver, crear la base de datos:
```sql
CREATE DATABASE retail_project;
```
2. Conectarse a `retail_project` y abrir el editor de consultas (Query Tool).
3. Abrir `script.sql` y ejecutarlo completo.
El script se puede ejecutar más de una vez: al principio borra las tablas si ya existen.
 
## Qué contiene `script.sql`
 
- **DDL:** creación de `clientes`, `productos` y `ventas` (esta última al final, porque tiene claves foráneas hacia las otras dos).
- **Restricciones:** `PRIMARY KEY` en las tres tablas, `email` único y no nulo, `FOREIGN KEY` en `ventas`, y `CHECK` para edad del cliente (≥ 18), precio (> 0), stock (≥ 0), cantidad vendida (> 0) y precio unitario (> 0).
- **Carga inicial:** al menos 5 registros por tabla, dentro de `BEGIN ... COMMIT`.
- **Mantenimiento:** un `UPDATE` que sube 10% los precios de la categoría *Electrónica* y un `DELETE` que elimina una venta de prueba, ambos con `WHERE` y un `SELECT` previo de verificación.
- **Verificación final:** conteo de registros por tabla (esperado: clientes 30, productos 40, ventas 79).
