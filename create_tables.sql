CREATE TABLE raw_orders (
    order_details_id INT,
    order_id INT,
    order_date DATE,
    order_time TIME,
    item_id INT,
    item_name TEXT,
    category TEXT,
    price NUMERIC(6,2)
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    order_time TIME
);

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    item_name TEXT,
    category TEXT,
    price NUMERIC(6,2)
);

CREATE TABLE order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT,
    item_id INT
);