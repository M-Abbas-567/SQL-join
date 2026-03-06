CREATE TABLE MonthlySales (
    SalespersonName VARCHAR(50),
    RevenueGenerated DECIMAL(12,2)
);
INSERT INTO MonthlySales (SalespersonName, RevenueGenerated) VALUES
('Ali', 1200000),
('Ahmed', 750000),
('Hassan', 300000),
('Sara', 500000),
('Zain', 1500000);
SELECT 
    SalespersonName,
    RevenueGenerated,
    CASE
        WHEN RevenueGenerated > 1000000 THEN 'Star Performer'
        WHEN RevenueGenerated BETWEEN 500000 AND 1000000 THEN 'Solid'
        ELSE 'Needs Improvement'
    END AS PerformanceStatus
FROM MonthlySales;