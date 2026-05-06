PRAGMA foreign_keys = ON;

-- Customers (5)
INSERT INTO Customers (id, name) VALUES
(1, 'Alice Johnson'),
(2, 'Brian Smith'),
(3, 'Chloe Brown'),
(4, 'David Wilson'),
(5, 'Emma Davis');

-- Books (4)
INSERT INTO Books (id, title) VALUES
(1, 'The SQLite Handbook'),
(2, 'Mastering SQL'),
(3, 'Database Design Essentials'),
(4, 'Learning Python');

-- Orders (5)
INSERT INTO Orders (id, customer_id, order_date) VALUES
(1, 1, '2026-05-01'),
(2, 2, '2026-05-02'),
(3, 1, '2026-05-03'),
(4, 3, '2026-05-04'),
(5, 5, '2026-05-05');

-- Order_Items (8)
INSERT INTO Order_Items (id, order_id, book_id) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 2, 3),
(4, 2, 4),
(5, 3, 2),
(6, 4, 1),
(7, 5, 3),
(8, 5, 4);
