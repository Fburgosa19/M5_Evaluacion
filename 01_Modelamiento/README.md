# Modelamiento de Datos

## Descripción
Modelo de datos para una tienda en línea simple con clientes, productos y pedidos.

## Entidades y Relaciones

- **Clientes**: Almacena información de los clientes
- **Productos**: Catálogo de productos disponibles
- **Pedidos**: Pedidos realizados por clientes
- **Detalles_Pedidos**: Items de cada pedido (relación muchos a muchos)

## Relaciones
- Un cliente puede tener múltiples pedidos
- Un pedido contiene múltiples productos
- Un producto puede estar en múltiples pedidos
