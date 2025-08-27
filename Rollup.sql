-- Query to generate sales report with subtotals and grand total using ROLLUP
SELECT
    ISNULL(ProductCategory, 'Total') AS ProductCategory,
    CASE 
        WHEN ProductCategory IS NULL THEN 'Total'
        WHEN ProductName IS NULL THEN 'Total'
        ELSE ProductName
    END AS ProductName,
    SUM(SaleAmount) AS TotalSales
FROM Sales
GROUP BY ROLLUP(ProductCategory, ProductName)
ORDER BY 
    GROUPING(ProductCategory), 
    ProductCategory,
    GROUPING(ProductName),
    ProductName;
