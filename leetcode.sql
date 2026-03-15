select *
from (
  select
    B.name as Department,
    A.name as Employee,
    A.salary as Salary,
    DENSE_RANK() OVER(PARTITION BY B.id ORDER BY A.salary desc) as rnk
  from Employee A
    join Department B
    on A.departmentId = B.id
)as ranked
where rnk <= 3
