SELECT 'clean_orders' AS tbl, COUNT(*) FROM clean_orders
UNION ALL SELECT 'clean_order_items', COUNT(*) FROM clean_order_items
UNION ALL SELECT 'clean_customers', COUNT(*) FROM clean_customers
UNION ALL SELECT 'clean_products', COUNT(*) FROM clean_products
UNION ALL SELECT 'clean_payments', COUNT(*) FROM clean_payments
UNION ALL SELECT 'clean_reviews', COUNT(*) FROM clean_reviews
UNION ALL SELECT 'clean_sellers', COUNT(*) FROM clean_sellers
UNION ALL SELECT 'category_translation', COUNT(*) FROM category_translation
UNION ALL SELECT 'geo_dedup', COUNT(*) FROM geo_dedup;

SELECT COUNT(*) FROM clean_products WHERE product_category_name_english = 'unknown';
SELECT order_purchase_timestamp FROM clean_orders LIMIT 1;