-- S2: Employee roster.
-- Not written yet. The output contract is in docs/user-stories.md.
SELECT 
  e.employee_id AS employee_id, 
  CONCAT(e.first_name," ", e.last_name) AS employee_name, 
  j.title AS job_title,
  d.department_name AS department_name,
  CONCAT(m.first_name, " ", m.last_name) AS manager_name
FROM employees AS e
INNER JOIN job_titles AS j ON j.job_title_id = e.job_title_id
LEFT JOIN departments AS d ON d.department_id = e.department_id
LEFT JOIN employees AS m ON e.manager_id = m.employee_id
ORDER BY e.employee_id ASC;
