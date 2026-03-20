SELECT name, department_name, salary
FROM (
      SELECT e.name, d.department_name, e.salary,
      DENSE_RANK() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC)AS top_2
      FROM employees e
      INNER JOIN departments d
      ON e.department_id = d.department_id
) t
WHERE top_2 <= 2;                                                        
