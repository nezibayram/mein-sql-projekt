INSERT INTO users (username, email) VALUES
    ('alice', 'alice@example.com'),
    ('bob', 'bob@example.com'),
    ('clara', 'clara@example.com');

INSERT INTO categories (name, description) VALUES
    ('Electronics', 'Laptops, Smartphones und Zubehör'),
    ('Books', 'Fachbücher und Romane'),
    ('Home Office', 'Schreibtische, Stühle und Beleuchtung');

INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES
    (1, 'ELEC-001', 'Mechanical Keyboard', 129.99, 25),
    (1, 'ELEC-002', 'USB-C Docking Station', 89.50, 15),
    (2, 'BOOK-001', 'Designing Data-Intensive Applications', 45.00, 40),
    (3, 'HOME-001', 'Ergonomic Desk Lamp', 59.90, 30);

INSERT INTO orders (user_id, status) VALUES
    (1, 'paid'),
    (1, 'shipped'),
    (2, 'paid'),
    (3, 'pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 1, 129.99),
    (1, 3, 2, 45.00),
    (2, 2, 1, 89.50),
    (3, 1, 1, 129.99),
    (3, 4, 1, 59.90),
    (4, 3, 1, 45.00);
