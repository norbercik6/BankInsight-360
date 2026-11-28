SELECT
    CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age < 50 THEN '30-49'
        ELSE '50+'
    END AS AgeSegment,
    COUNT(*) AS CustomerCount,
    AVG(RevenuePLN) AS AvgRevenue
FROM customers
GROUP BY AgeSegment
ORDER BY AgeSegment;