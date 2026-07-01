CREATE TABLE clientes (
  id_cliente INTEGER PRIMARY KEY,
  nombre TEXT NOT NULL,
  ciudad TEXT,
  fecha_registro DATE
);

CREATE TABLE ventas (
  id_venta INTEGER PRIMARY KEY,
  id_cliente INTEGER,
  monto REAL NOT NULL,
  fecha_venta DATE,
  FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

INSERT INTO clientes VALUES
  (1, 'Comercial Andes', 'Santiago', '2026-01-15'),
  (2, 'Distribuidora Sur', 'Concepción', '2026-02-03'),
  (3, 'Retail Norte', 'Antofagasta', '2026-03-20');

INSERT INTO ventas VALUES
  (1, 1, 150000, '2026-04-01'),
  (2, 1, 89000, '2026-04-15'),
  (3, 2, 230000, '2026-04-18'),
  (4, 3, 45000, '2026-05-02'),
  (5, 2, 178000, '2026-05-10');



SELECT c.nombre, SUM(v.monto) AS total_vendido
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.nombre
ORDER BY total_vendido DESC;


SELECT id_venta, id_cliente, monto, fecha_venta
FROM ventas
WHERE monto > 100000
ORDER BY monto DESC;


SELECT c.nombre, COUNT(v.id_venta) AS num_ventas, AVG(v.monto) AS promedio
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.nombre;

SELECT ciudad, COUNT(*) AS cantidad_clientes
FROM clientes
GROUP BY ciudad;