# DDL - Definición de Estructuras de Datos

## Descripción
Scripts SQL para crear las tablas de la base de datos.

## Tablas Creadas
1. **Clientes**: Información de clientes
2. **Productos**: Catálogo de productos
3. **Pedidos**: Registros de pedidos
4. **Detalles_Pedido**: Items dentro de cada pedido

## Componentes DDL Utilizados
- `CREATE TABLE`: Crear tablas
- `PRIMARY KEY`: Clave primaria para identificar registros únicos
- `FOREIGN KEY`: Relaciones entre tablas
- `AUTO_INCREMENT`: Generar IDs automáticamente
- `NOT NULL`: Campos obligatorios
- `UNIQUE`: Valores únicos (email)

## Ejecución
```sql
source crear_tablas.sql;
```
