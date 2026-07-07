select* from employee_career_data

SELECT "Department",
ROUND(AVG("PromotionGapRatio")::numeric, 3) AS avg_gap
FROM employee_career_data
GROUP BY "Department"
ORDER BY avg_gap DESC;

SELECT "Department",
COUNT(*) AS Retention_count
FROM employee_career_data
WHERE "RetentionOpportunity" = TRUE
GROUP BY "Department"
ORDER BY Retention_count DESC
LIMIT 3;

SELECT "JobRole",
       COUNT(*) FILTER (WHERE "PromotionGapScore" = 'High') AS high_gap_count,
       COUNT(*) AS total,
       ROUND(100.0 * COUNT(*) FILTER (WHERE "PromotionGapScore" = 'High') / COUNT(*), 2) AS high_gap_pct
FROM employee_career_data
GROUP BY "JobRole"
ORDER BY high_gap_pct DESC;

SELECT "CareerClusterLabel", "JobRole", "PromotionGapRatio",
       RANK() OVER (PARTITION BY "CareerClusterLabel" ORDER BY  "PromotionGapRatio" DESC) AS rank_in_cluster
FROM employee_career_data;


SELECT "ManagerStabilityImpact",
       ROUND(100.0 * SUM("Attrition") / COUNT(*), 2) AS attrition_rate_pct
FROM employee_career_data
GROUP BY "ManagerStabilityImpact";

SELECT "Department", "JobRole", "YearsAtCompany", "PromotionGapRatio"
FROM employee_career_data
WHERE "Attrition" = 0
ORDER BY "YearsAtCompany"DESC
LIMIT 5;

SELECT "Department", ROUND(AVG( "PromotionGapRatio")::numeric,3) AS avg_gap,
       LAG(ROUND(AVG( "PromotionGapRatio")::numeric,3)) OVER (ORDER BY "Department") AS prev_dept_gap
FROM employee_career_data
GROUP BY "Department"
ORDER BY "Department";

SELECT "Department", ROUND(AVG( "PromotionGapRatio")::numeric,3) AS avg_gap,
       LEAD(ROUND(AVG( "PromotionGapRatio")::numeric,3)) OVER (ORDER BY "Department") AS prev_dept_gap
FROM employee_career_data
GROUP BY "Department"
ORDER BY "Department";

SELECT "Department", "JobRole", "PromotionGapRatio",
       NTILE(4) OVER (ORDER BY "PromotionGapRatio") AS gap_quartile
FROM employee_career_data;


