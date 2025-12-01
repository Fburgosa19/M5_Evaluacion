DIAGRAMA ENTIDAD-RELACIÓN - TIENDA EN LÍNEA
==========================================

```mermaid

erDiagram
    CLIENTES ||--o{ PEDIDOS : realiza
    PEDIDOS ||--|{ DETALLES_PEDIDO : contiene
    PRODUCTOS ||--o{ DETALLES_PEDIDO : aparece_en

    CLIENTES {
        int id_cliente PK
        string nombre
        string email UK
        string telefono
    }

    PRODUCTOS {
        int id_producto PK
        string nombre
        decimal precio
        int stock
    }

    PEDIDOS {
        int id_pedido PK
        int id_cliente FK
        date fecha
        decimal total
    }

    DETALLES_PEDIDO {
        int id_detalle PK
        int id_pedido FK
        int id_producto FK
        int cantidad
        decimal precio_unitario
    }
```

DESCRIPCIÓN DE RELACIONES
==========================

1. CLIENTES 1:N PEDIDOS
   - Un cliente puede tener múltiples pedidos
   - Relación: id_cliente (FK en Pedidos)

2. PEDIDOS 1:N DETALLES_PEDIDO
   - Un pedido contiene múltiples items
   - Relación: id_pedido (FK en Detalles_Pedido)

3. PRODUCTOS N:N DETALLES_PEDIDO
   - Un producto puede aparecer en múltiples pedidos
   - Relación: id_producto (FK en Detalles_Pedido)
