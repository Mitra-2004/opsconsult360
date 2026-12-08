-- SQLite demonstration with fictional values; does not modify tables.
WITH finance(project_id, cost) AS (VALUES (1, 100), (1, 200)),
     tasks(project_id, task_id) AS (VALUES (1, 10), (1, 11)),
     finance_totals AS (SELECT project_id, SUM(cost) AS total_cost FROM finance GROUP BY project_id),
     task_totals AS (SELECT project_id, COUNT(*) AS task_count FROM tasks GROUP BY project_id)
SELECT f.project_id, f.total_cost, t.task_count
FROM finance_totals f JOIN task_totals t USING (project_id);
-- Expected: 1, 300, 2. Joining raw rows first would count cost twice (600).
