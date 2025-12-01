-- CONSULTAS SQL: Obtención de información

-- 1. SELECT simple: Obtener todos los clientes
SELECT * FROM Clientes;

-- 2. SELECT con WHERE: Obtener productos con precio mayor a $50
SELECT nombre, precio FROM Productos WHERE precio > 50;

-- 3. JOIN: Obtener todos los pedidos de un cliente específico
SELECT p.id_pedido, p.fecha, c.nombre, p.total
FROM Pedidos p
JOIN Clientes c ON p.id_cliente = c.id_cliente
WHERE c.nombre = 'Juan García';

-- 4. JOIN múltiple: Detalles completos de los pedidos
SELECT 
    p.id_pedido,
    c.nombre AS cliente,
    prod.nombre AS producto,
    dp.cantidad,
    dp.precio_unitario,
    (dp.cantidad * dp.precio_unitario) AS subtotal
FROM Detalles_Pedido dp
JOIN Pedidos p ON dp.id_pedido = p.id_pedido
JOIN Clientes c ON p.id_cliente = c.id_cliente
JOIN Productos prod ON dp.id_producto = prod.id_producto;

-- 5. GROUP BY: Total de ventas por cliente
SELECT c.nombre, COUNT(p.id_pedido) AS total_pedidos, SUM(p.total) AS monto_total
FROM Clientes c
LEFT JOIN Pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nombre;

-- 6. ORDER BY: Productos ordenados por precio
SELECT nombre, precio FROM Productos ORDER BY precio DESC;
