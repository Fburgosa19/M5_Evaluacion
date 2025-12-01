-- DML: Actualización y eliminación de datos

-- UPDATE: Actualizar el teléfono de un cliente
UPDATE Clientes 
SET telefono = '3109876543' 
WHERE id_cliente = 1;

-- UPDATE: Actualizar stock de un producto
UPDATE Productos 
SET stock = 45 
WHERE id_producto = 2;

-- DELETE: Eliminar un detalle de pedido (ejemplo)
DELETE FROM Detalles_Pedido 
WHERE id_detalle = 4;
