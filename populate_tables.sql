INSERT INTO orders (order_id, order_date, order_time)
SELECT DISTINCT order_id, order_date, order_time
FROM raw_orders;
SELECT COUNT(*) FROM orders;

INSERT INTO menu_items (item_id, item_name, category, price)
SELECT DISTINCT item_id, item_name, category, price
FROM raw_orders;
SELECT COUNT(*) FROM menu_items;

INSERT INTO order_details (order_details_id, order_id, item_id)
SELECT order_details_id, order_id, item_id
FROM raw_orders;
SELECT COUNT(*) FROM order_details;