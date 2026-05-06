PRAGMA foreign_keys = ON;

-- Table: Customers
CREATE TABLE Customers (
    id INTEGER PRIMARY KEY,      -- PK
    name TEXT NOT NULL
);

-- Table: Orders
CREATE TABLE Orders (
    id INTEGER PRIMARY KEY,      -- PK
    customer_id INTEGER NOT NULL, -- FK -> Customers.id
    order_date TEXT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(id)
);

-- Table: Books
CREATE TABLE Books (
    id INTEGER PRIMARY KEY,      -- PK
    title TEXT NOT NULL
);

-- Table: Order_Items (bridge table)
CREATE TABLE Order_Items (
    id INTEGER PRIMARY KEY,      -- PK
    order_id INTEGER NOT NULL,   -- FK -> Orders.id
    book_id INTEGER NOT NULL,    -- FK -> Books.id
    FOREIGN KEY (order_id) REFERENCES Orders(id),
    FOREIGN KEY (book_id) REFERENCES Books(id)
);

-- Relationships:
-- 1:M  Customers -> Orders
-- M:N  Orders <-> Books (via Order_Items)
