-- 1. CRÉATION DES TABLES
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT,
    email TEXT,
    country TEXT,
    registration_date DATE
);

CREATE TABLE raw_transactions (
    transaction_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    product_category TEXT,
    purchase_amount REAL,
    transaction_date DATE,
    status TEXT
);

CREATE TABLE web_tracking (
    session_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    page_visited TEXT,
    time_spent_seconds INTEGER,
    visit_date DATE
);

-- 2. INSERTION DES DONNÉES
INSERT INTO customers (customer_id, first_name, email, country, registration_date) VALUES
(1, 'Alice', 'alice@email.com', 'France', '2025-11-15'),
(2, 'Bob', 'bob@email.com', 'UK', '2025-12-10'),
(3, 'Charlie', 'charlie@email.com', 'France', '2026-01-05'),
(4, 'Diana', 'diana@email.com', 'USA', '2026-02-20');

INSERT INTO raw_transactions (transaction_id, customer_id, product_category, purchase_amount, transaction_date, status) VALUES
(101, 1, 'Electronics', 250.00, '2026-02-10', 'Completed'),
(102, 2, 'Books', 45.50, '2026-02-12', 'Completed'),
(103, 1, 'Clothing', 89.99, '2026-02-15', 'Refunded'),
(104, 3, 'Electronics', 800.00, '2026-03-05', 'Completed'),
(105, 99, 'Home', 120.00, '2026-03-10', 'Completed'), 
(106, 4, 'Books', 30.00, '2026-03-15', 'Failed'),
(107, 1, 'Electronics', 150.00, '2026-03-25', 'Completed');

INSERT INTO web_tracking (session_id, customer_id, page_visited, time_spent_seconds, visit_date) VALUES
(1001, 1, 'Homepage', 45, '2026-02-10'),
(1002, 1, 'Checkout', 120, '2026-02-10'),
(1003, 2, 'Product_Page', 300, '2026-02-12'),
(1004, 3, 'Homepage', 60, '2026-03-05'),
(1005, 3, 'Checkout', 180, '2026-03-05'),
(1006, 4, 'FAQ', 90, '2026-03-15');