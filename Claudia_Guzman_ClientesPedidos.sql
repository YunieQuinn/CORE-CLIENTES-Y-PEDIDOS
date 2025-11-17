-- Inserta al menos cinco nuevos clientes en la tabla «clientes».
INSERT INTO clientes (id_cliente, nombre, direccion, telefono) VALUES
(1, 'Juan Perez', 'Av. Siempre Viva 123', '912345678'),
(2, 'Maria Dolores', 'Calle Norte 456', '987654321'),
(3, 'Armando Rozas', 'Pasaje Sur 789', '945612378'),
(4, 'Claudio Bravo', 'Av. Central 321', '923456781'),
(5, 'Lulu Garcia', 'Calle Este 654', '934567812'),
(6, 'Eliza Correa', 'Pasaje Oeste 987', '956789123'),
(7, 'Melissa Cortes', 'Av. Los Álamos 111', '967891234'),
(8, 'Rocio Muñoz', 'Calle Los Pinos 222', '978912345'),
(9, 'Priscila Espinoza', 'Pasaje Los Robles 333', '989123456'),
(10,'Bastian Paredes', 'Av. Los Laureles 444', '900123456');

-- Inserta al menos diez nuevos pedidos en la tabla «pedidos». Asegúrate de asignar correctamente el cliente correspondiente a cada pedido utilizando la columna «cliente_id».
INSERT INTO pedidos (id_pedido, fecha, total, Clientes_id_cliente) VALUES
(1, '2025-01-05', 45000.00, 1),
(2, '2025-01-20', 12000.00, 1),
(3, '2025-01-10', 30000.00, 2),
(4, '2025-01-25', 18000.00, 2),
(5, '2025-02-05', 25000.00, 2),
(6, '2025-01-15', 15000.00, 3),
(7, '2025-02-01', 22000.00, 3),
(8, '2025-01-18', 38000.00, 4),
(9, '2025-01-22', 5000.00, 5),
(10, '2025-02-03', 9000.00, 6),
(11, '2025-02-07', 16000.00, 7),
(12, '2025-02-10', 21000.00, 7),
(13, '2025-02-12', 11000.00, 8),
(14, '2025-02-15', 7500.00, 9),
(15,'2025-02-20', 6400.00, 10);

-- Proyecta todos los clientes de la tabla «clientes» y sus respectivos pedidos.
SELECT c.id_cliente, c.nombre, c.direccion, c.telefono, p.id_pedido, p.fecha, p.total
FROM clientes c
JOIN pedidos p ON p.Clientes_id_cliente = c.id_cliente
ORDER BY c.id_cliente, p.fecha;

-- Proyecta todos los pedidos realizados por un cliente específico, utilizando su ID.
SELECT c.id_cliente, c.nombre, p.id_pedido, p.fecha, p.total
FROM clientes c
JOIN pedidos p ON p.Clientes_id_cliente = c.id_cliente
WHERE c.id_cliente = 2
ORDER BY p.fecha;

-- Calcula el total de todos los pedidos para cada cliente.
SELECT c.id_cliente, c.nombre, SUM(p.total) AS total_pedidos
FROM clientes c
JOIN pedidos p ON p.Clientes_id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre
ORDER BY c.id_cliente;

-- Elimina un cliente específico de la tabla «clientes» y todos sus pedidos asociados de la tabla «pedidos».

-- Tuve que modificar la creacion de la tabla Pedidos especificamente la creacion de la llave foranea por ON DELETE CASCADE para que me permitiera ejecutar esta query.
DELETE c, p FROM clientes c LEFT JOIN pedidos p ON p.Clientes_id_cliente = c.id_cliente WHERE c.id_cliente = 10;

-- Proyecta los tres clientes que han realizado más pedidos, ordenados de forma descendente por el número de pedidos.
SELECT c.id_cliente, c.nombre, COUNT(p.id_pedido) AS cantidad_pedidos
FROM clientes c
JOIN pedidos  p ON p.Clientes_id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre
ORDER BY cantidad_pedidos DESC
LIMIT 3;



