# DrawSQL Diagram Instructions

1. Go to [https://drawsql.app/](https://drawsql.app/).
2. Create a new diagram named **Online Bookstore Database**.
3. Add tables from this project:
   - Customers
   - Orders
   - Books
   - Order_Items
4. Mark keys:
   - Primary Keys (PK): `id` in every table
   - Foreign Keys (FK):
     - `Orders.customer_id` -> `Customers.id`
     - `Order_Items.order_id` -> `Orders.id`
     - `Order_Items.book_id` -> `Books.id`
5. Confirm relationships:
   - 1:M -> Customers to Orders
   - M:N -> Orders to Books through Order_Items
6. Export as PNG or copy shareable link.

You can use `bookstore_schema.dbml` as a reference while drawing.
