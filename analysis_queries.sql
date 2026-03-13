SELECT SUM(price) AS total_revenue
FROM order_details od
JOIN menu_items mi
ON od.item_id = mi.item_id;
/*--------------------------------*/

SELECT mi.item_name,
       COUNT(*) AS total_orders
FROM order_details od
JOIN menu_items mi
ON od.item_id = mi.item_id
GROUP BY mi.item_name
ORDER BY total_orders DESC
LIMIT 10;
/*--------------------------------*/

SELECT mi.category,
       SUM(mi.price) AS revenue
FROM order_details od
JOIN menu_items mi
ON od.item_id = mi.item_id
GROUP BY mi.category
ORDER BY revenue DESC;
/*--------------------------------*/

SELECT order_date,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_date
ORDER BY order_date;
/*--------------------------------*/

SELECT EXTRACT(HOUR FROM order_time) AS hour,
       COUNT(*) AS total_orders
FROM orders
GROUP BY hour
ORDER BY total_orders DESC;
/*--------------------------------*/

SELECT 
    COUNT(*) * 1.0 / COUNT(DISTINCT order_id) 
    AS avg_items_per_order
FROM order_details;
/*--------------------------------*/

SELECT mi.item_name,
       SUM(mi.price) AS revenue
FROM order_details od
JOIN menu_items mi
ON od.item_id = mi.item_id
GROUP BY mi.item_name
ORDER BY revenue DESC
LIMIT 10;
/*--------------------------------*/