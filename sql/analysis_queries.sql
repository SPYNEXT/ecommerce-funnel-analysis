-- KPI summary
SELECT SUM(sessions) AS sessions_total,
       SUM(orders) AS orders_total,
       ROUND(AVG(rate_pct),2) AS average_rate_pct
FROM data;

-- Performance by channel
SELECT channel, SUM(sessions) AS sessions_total,
       SUM(orders) AS orders_total,
       ROUND(AVG(rate_pct),2) AS average_rate_pct
FROM data GROUP BY channel ORDER BY average_rate_pct DESC;

-- Monthly trend
SELECT month, SUM(sessions) AS sessions_total, SUM(orders) AS orders_total
FROM data GROUP BY month ORDER BY month;
