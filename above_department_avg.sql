SELECT name, department_name, salary
FROM (
      SELECT e.name, d.department_name, e.salary,
      AVG(e.salary) OVER (PARTITION BY e.department_id) AS avg_salary
      FROM employees e
      INNER JOIN departments d
      ON e.department_id = d.department_id
  ) t
WHERE salary > avg_salary;
