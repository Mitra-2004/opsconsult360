-- SQLite: run against sql/opsconsult.db. Zero exceptions is the expected integrity result, not a verified result.
SELECT f.project_id, COUNT(*) AS orphan_rows
FROM financials f LEFT JOIN projects p ON p.project_id = f.project_id
WHERE p.project_id IS NULL GROUP BY f.project_id;

SELECT project_id, COUNT(*) AS duplicate_rows
FROM projects GROUP BY project_id HAVING COUNT(*) > 1;

SELECT employee_id, COUNT(*) AS invalid_rows
FROM timesheets WHERE available_hours IS NULL OR available_hours <= 0 OR hours_logged IS NULL OR hours_logged < 0
GROUP BY employee_id;

SELECT ROUND(SUM(actual_cost_inr),2) AS actual,
       ROUND(SUM(planned_cost_inr),2) AS planned,
       ROUND(SUM(actual_cost_inr)-SUM(planned_cost_inr),2) AS variance
FROM financials;
