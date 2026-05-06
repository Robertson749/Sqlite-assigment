-- 1) Show all customers
SELECT * FROM Customers;

-- 2) Show all books
SELECT * FROM Books;

-- 3) Show all orders with customer names
SELECT
    o.id AS order_id,
    c.name AS customer_name,
    o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.id
ORDER BY o.id;

-- 4) Show which books are in each order
SELECT
    o.id AS order_id,
    b.title AS book_title
FROM Order_Items oi
JOIN Orders o ON oi.order_id = o.id
JOIN Books b ON oi.book_id = b.id
ORDER BY o.id, b.title;

-- 5) Show all books ordered by a specific customer (example: Alice Johnson)
SELECT
    c.name AS customer_name,
    b.title AS book_title
FROM Customers c
JOIN Orders o ON c.id = o.customer_id
JOIN Order_Items oi ON o.id = oi.order_id
JOIN Books b ON oi.book_id = b.id
WHERE c.name = 'Alice Johnson'
ORDER BY b.title;
