-- a
SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURRENT_DATE(), INTERVAL 30 DAY);

-- b
SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS ym, COUNT(*) AS total
FROM Orders
GROUP BY ym
ORDER BY ym;
