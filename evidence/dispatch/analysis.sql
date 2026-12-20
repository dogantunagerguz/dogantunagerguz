-- Order-to-dispatch KPI, SQLite. Input columns are demonstrated in fixture.sql.
-- Times use the same fixed-width UTC format (YYYY-MM-DD HH:MM).
-- The original order and shipment tables remain unchanged.
DROP VIEW IF EXISTS temp.dispatch_orders;
DROP VIEW IF EXISTS temp.dispatch_scope;

CREATE TEMP VIEW dispatch_scope AS
SELECT order_id, week_no, site, channel, qty, due_at,
       CASE
           WHEN status = 'CANCELLED' THEN 'cancelled'
           WHEN due_at > '2026-06-28 23:59' THEN 'not_due'
           ELSE 'eligible'
       END AS cohort
FROM orders
WHERE phase = 'BASE' AND week_no BETWEEN 1 AND 20;

-- Count each eligible order once. Keep overdue orders with no shipments.
CREATE TEMP VIEW dispatch_orders AS
WITH rollup AS (
    SELECT o.order_id, o.week_no, o.site, o.channel, o.qty,
           SUM(CASE WHEN s.issued_at <= o.due_at THEN s.qty_out ELSE 0 END) AS sent_by_due
    FROM dispatch_scope AS o
    LEFT JOIN shipments AS s ON s.order_id = o.order_id
    WHERE o.cohort = 'eligible'
    GROUP BY o.order_id, o.week_no, o.site, o.channel, o.qty
)
SELECT *,
       CASE WHEN sent_by_due = 0 THEN 1 ELSE 0 END AS late_first,
       CASE WHEN sent_by_due < qty THEN 1 ELSE 0 END AS late_full,
       CASE WHEN sent_by_due > 0 AND sent_by_due < qty THEN 1 ELSE 0 END AS missed
FROM rollup;

-- 1. Check the denominator.
SELECT cohort, COUNT(*) AS orders FROM dispatch_scope GROUP BY cohort ORDER BY cohort;

-- 2. Compare definitions. Quantity issued is positive on each shipment row.
SELECT COUNT(*) AS eligible, SUM(late_first) AS late_first, SUM(late_full) AS late_full,
       SUM(missed) AS missed,
       ROUND(100.0 * AVG(late_first), 2) AS late_first_pct,
       ROUND(100.0 * AVG(late_full), 2) AS late_full_pct
FROM dispatch_orders;

-- 3. Rank site and channel pairs by number of late orders. Include group sizes.
SELECT site, channel, COUNT(*) AS eligible, SUM(late_full) AS late_full,
       ROUND(100.0 * AVG(late_full), 2) AS late_full_pct
FROM dispatch_orders
GROUP BY site, channel ORDER BY late_full DESC, site, channel;

-- 4. Weekly chart input. The center line is weighted by eligible orders.
SELECT week_no, COUNT(*) AS eligible, SUM(late_first) AS late_first,
       SUM(late_full) AS late_full, SUM(missed) AS missed,
       ROUND(100.0 * AVG(late_full), 2) AS late_full_pct
FROM dispatch_orders
GROUP BY week_no ORDER BY week_no;
