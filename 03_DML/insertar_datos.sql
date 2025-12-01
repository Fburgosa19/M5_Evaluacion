-- DML: Inserción de datos

-- Insertar clientes
INSERT INTO Clientes (nombre, email, telefono) VALUES
('Juan García', 'juan@email.com', '3001234567'),
('María López', 'maria@email.com', '3007654321');

-- Insertar productos
INSERT INTO Productos (nombre, precio, stock) VALUES
('Laptop', 800.00, 10),
('Mouse', 25.00, 50),
('Teclado', 60.00, 30);

-- Insertar pedidos
INSERT INTO Pedidos (id_cliente, fecha, total) VALUES
(1, '2025-11-15', 850.00),
(2, '2025-11-20', 85.00);

-- Insertar detalles de pedidos
INSERT INTO Detalles_Pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 800.00),
(1, 2, 1, 25.00),
(2, 2, 1, 25.00),
(2, 3, 1, 60.00);
