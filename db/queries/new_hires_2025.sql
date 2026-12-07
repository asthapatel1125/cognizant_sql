-- S1: New hires of 2025.
-- Not written yet. The output contract is in docs/user-stories.md.
SELECT employee_id, first_name, last_name, hire_date, employment_type
FROM employees
WHERE hire_date BETWEEN '2025-01-01' AND '2025-12-31'
   AND employment_type IN ('FULL_TIME', 'PART_TIME')
ORDER BY hire_date ASC, last_name ASC, employee_id ASC;
