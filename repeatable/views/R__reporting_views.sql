CREATE OR REPLACE VIEW v_customer_revenue AS
WITH paid_orders AS (
    SELECT
        o.user_id,
        o.id AS order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders AS o
    INNER JOIN order_items AS oi ON o.id = oi.order_id
    WHERE o.status IN ('paid', 'shipped')
    GROUP BY o.user_id, o.id
)
SELECT
    u.id AS user_id,
    u.username,
    u.email,
    COUNT(po.order_id) AS completed_orders,
    COALESCE(SUM(po.order_total), 0.00) AS total_revenue,
    RANK() OVER (ORDER BY COALESCE(SUM(po.order_total), 0.00) DESC) AS revenue_rank
FROM users AS u
LEFT JOIN paid_orders AS po ON u.id = po.user_id
GROUP BY u.id, u.username, u.email;

CREATE OR REPLACE VIEW v_category_performance AS
SELECT
    c.id AS category_id,
    c.name AS category_name,
    COUNT(DISTINCT p.id) AS active_products,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue
FROM categories AS c
LEFT JOIN products AS p ON c.id = p.category_id
LEFT JOIN order_items AS oi ON p.id = oi.product_id
LEFT JOIN orders AS o ON oi.order_id = o.id AND o.status IN ('paid', 'shipped')
GROUP BY c.id, c.name;
