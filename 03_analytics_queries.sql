-- 1. Full Order Receipt (Multi-Table JOIN)
SELECT o.order_id,
       c.cust_name,
       m.item_name,
       m.vibe_tag,
       a.addon_name,
       o.qty,
       (m.base_price + a.extra_price) * o.qty AS bill_total
FROM   cafe_orders o
JOIN   cafe_customers c ON o.cust_id = c.cust_id
JOIN   cafe_menu m      ON o.item_id = m.item_id
JOIN   cafe_addons a    ON o.addon_id = a.addon_id
ORDER  BY o.order_id;

-- 2. Revenue by Customer Vibe (GROUP BY + SUM)
SELECT m.vibe_tag,
       COUNT(o.order_id) AS total_orders,
       SUM((m.base_price + a.extra_price) * o.qty) AS total_revenue
FROM   cafe_orders o
JOIN   cafe_menu m   ON o.item_id = m.item_id
JOIN   cafe_addons a ON o.addon_id = a.addon_id
GROUP  BY m.vibe_tag
ORDER  BY total_revenue DESC;

-- 3. Loyalty Tiers (CASE Expression)
SELECT cust_name,
       loyalty_pts,
       CASE
           WHEN loyalty_pts >= 200 THEN 'VIP Regular'
           WHEN loyalty_pts >= 100 THEN 'Frequent Sipper'
           ELSE 'Newcomer'
       END AS loyalty_tier
FROM   cafe_customers
ORDER  BY loyalty_pts DESC;

-- 4. Customers Who Spent Above Average (Scalar Subquery)
SELECT c.cust_name,
       SUM((m.base_price + a.extra_price) * o.qty) AS customer_spend
FROM   cafe_orders o
JOIN   cafe_customers c ON o.cust_id = c.cust_id
JOIN   cafe_menu m      ON o.item_id = m.item_id
JOIN   cafe_addons a    ON o.addon_id = a.addon_id
GROUP  BY c.cust_name
HAVING SUM((m.base_price + a.extra_price) * o.qty) > (
    SELECT AVG(order_total)
    FROM (
        SELECT SUM((m2.base_price + a2.extra_price) * o2.qty) AS order_total
        FROM   cafe_orders o2
        JOIN   cafe_menu m2   ON o2.item_id = m2.item_id
        JOIN   cafe_addons a2 ON o2.addon_id = a2.addon_id
        GROUP  BY o2.cust_id
    )
);

-- 5. Menu Items Never Ordered Yet (LEFT JOIN / Unmatched Check)
SELECT m.item_id,
       m.item_name,
       m.vibe_tag
FROM   cafe_menu m
LEFT   JOIN cafe_orders o ON m.item_id = o.item_id
WHERE  o.order_id IS NULL;

-- 6. Most Popular Add-On (GROUP BY + ROWNUM Top-N)
SELECT addon_name, times_used
FROM (
    SELECT a.addon_name,
           COUNT(*) AS times_used
    FROM   cafe_orders o
    JOIN   cafe_addons a ON o.addon_id = a.addon_id
    GROUP  BY a.addon_name
    ORDER  BY times_used DESC
)
WHERE ROWNUM = 1;

-- 7. Add-On Spend Share per Vibe
SELECT m.vibe_tag,
       SUM(m.base_price * o.qty)  AS base_revenue,
       SUM(a.extra_price * o.qty) AS addon_revenue
FROM   cafe_orders o
JOIN   cafe_menu m   ON o.item_id = m.item_id
JOIN   cafe_addons a ON o.addon_id = a.addon_id
GROUP  BY m.vibe_tag
ORDER  BY addon_revenue DESC;

-- 8. Top 2 Spenders (Oracle 10g DENSE_RANK Style)
SELECT cust_name, total_spend, spend_rank
FROM (
    SELECT c.cust_name,
           SUM((m.base_price + a.extra_price) * o.qty) AS total_spend,
           DENSE_RANK() OVER (ORDER BY SUM((m.base_price + a.extra_price) * o.qty) DESC) AS spend_rank
    FROM   cafe_orders o
    JOIN   cafe_customers c ON o.cust_id = c.cust_id
    JOIN   cafe_menu m      ON o.item_id = m.item_id
    JOIN   cafe_addons a    ON o.addon_id = a.addon_id
    GROUP  BY c.cust_name
)
WHERE spend_rank <= 2;

-- 9. Daily Order Count & Revenue Trend
SELECT TO_CHAR(o.order_date, 'YYYY-MM-DD') AS order_day,
       COUNT(o.order_id) AS orders_count,
       SUM((m.base_price + a.extra_price) * o.qty) AS daily_sales
FROM   cafe_orders o
JOIN   cafe_menu m   ON o.item_id = m.item_id
JOIN   cafe_addons a ON o.addon_id = a.addon_id
GROUP  BY TO_CHAR(o.order_date, 'YYYY-MM-DD')
ORDER  BY order_day;

-- 10. Reusable Receipt View (CREATE VIEW)
CREATE OR REPLACE VIEW v_cafe_receipts AS
SELECT o.order_id,
       o.order_date,
       c.cust_name,
       m.item_name,
       m.vibe_tag,
       a.addon_name,
       o.qty,
       (m.base_price + a.extra_price) * o.qty AS line_total
FROM   cafe_orders o
JOIN   cafe_customers c ON o.cust_id = c.cust_id
JOIN   cafe_menu m      ON o.item_id = m.item_id
JOIN   cafe_addons a    ON o.addon_id = a.addon_id;