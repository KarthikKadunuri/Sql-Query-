Select * from Sales
    SELECT 
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    SUM(TotalAmount) AS TotalRevenue,
    COUNT(DISTINCT Order_id) AS OrderVolume
FROM Sales
GROUP BY 
    YEAR(OrderDate),
    MONTH(OrderDate)
ORDER BY 
    OrderYear DESC,
    OrderMonth DESC;

    SELECT 
    MONTH(OrderDate) AS MonthNumber,
    SUM(TotalAmount) AS TotalRevenue,
    COUNT(DISTINCT Order_id) AS OrderVolume
FROM Sales
WHERE YEAR(OrderDate) = 2020
GROUP BY MONTH(OrderDate)
ORDER BY TotalRevenue DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;

SELECT 
    ProductName,
    SUM(TotalAmount) AS TotalRevenue
FROM Sales
WHERE YEAR(OrderDate) = 2020
  AND MONTH(OrderDate) = 5
GROUP BY ProductName
ORDER BY TotalRevenue DESC;