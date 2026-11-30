CREATE VIEW stg_orders AS
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM clean_orders;

CREATE VIEW stg_order_items AS
SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,
    price,
    freight_value
FROM clean_order_items;

CREATE VIEW stg_customers AS
SELECT
    customer_id,
    customer_unique_id,
    customer_state,
    customer_city
FROM clean_customers;

CREATE VIEW stg_products AS
SELECT
    product_id,
    product_category_name_english AS category
FROM clean_products;

CREATE VIEW stg_reviews AS
SELECT
    review_id,
    order_id,
    review_score,
    review_creation_date
FROM clean_reviews;

CREATE VIEW int_valid_order_items AS
SELECT
    oi.order_id,
    oi.product_id,
    oi.seller_id,
    oi.price,
    oi.freight_value,
    o.customer_id,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    (o.order_delivered_customer_date > o.order_estimated_delivery_date) AS delivered_late
FROM stg_order_items oi
JOIN stg_orders o ON o.order_id = oi.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable');

SELECT COUNT(*) FROM int_valid_order_items;


CREATE VIEW mart_revenue_by_category AS
SELECT
    p.category,
    DATE_TRUNC('month', oi.order_purchase_timestamp) AS month,
    SUM(oi.price) AS revenue,
    COUNT(DISTINCT oi.order_id) AS order_count
FROM int_valid_order_items oi
JOIN stg_products p ON p.product_id = oi.product_id
GROUP BY 1, 2;

SELECT * FROM mart_revenue_by_category ORDER BY revenue DESC LIMIT 10;


CREATE VIEW mart_revenue_by_state AS
SELECT
    c.customer_state,
    SUM(oi.price) AS revenue,
    COUNT(DISTINCT oi.order_id) AS order_count
FROM int_valid_order_items oi
JOIN stg_customers c ON c.customer_id = oi.customer_id
GROUP BY 1;

SELECT * FROM mart_revenue_by_state ORDER BY revenue DESC LIMIT 5;


CREATE VIEW mart_delivery_performance AS
SELECT
    COUNT(*) AS total_delivered_orders,
    SUM(CASE WHEN delivered_late THEN 1 ELSE 0 END) AS late_orders,
    ROUND(100.0 * SUM(CASE WHEN delivered_late THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM (
    SELECT DISTINCT order_id, delivered_late
    FROM int_valid_order_items
    WHERE order_delivered_customer_date IS NOT NULL
) t;

SELECT * FROM mart_delivery_performance; -- pct_late


CREATE OR REPLACE VIEW mart_delivery_vs_reviews AS
SELECT
    ivo.delivered_late,
    ROUND(AVG(r.review_score), 2) AS avg_review_score,
    COUNT(DISTINCT r.order_id) AS review_count
FROM (SELECT DISTINCT order_id, delivered_late FROM int_valid_order_items WHERE delivered_late IS NOT NULL) ivo
JOIN stg_reviews r ON r.order_id = ivo.order_id
GROUP BY ivo.delivered_late;

SELECT * FROM mart_delivery_vs_reviews;


CREATE VIEW mart_repeat_customers AS
SELECT
    customer_unique_id,
    COUNT(DISTINCT customer_id) AS order_count
FROM stg_customers
GROUP BY customer_unique_id;

SELECT
    ROUND(100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_rate_pct
FROM mart_repeat_customers;


SELECT table_name FROM information_schema.views WHERE table_schema = 'public' AND table_name LIKE 'mart_%';
