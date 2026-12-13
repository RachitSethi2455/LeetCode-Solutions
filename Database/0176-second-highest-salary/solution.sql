# Write your MySQL query statement below
#select max(salary) as secondhighestsalary from Employee 
#where salary < (select max(salary) from Employee);
##select (
##    select salary from Employee
##    order by salary desc
##    limit 1 OFFSET 1) as secondhighestsalary;
select max(salary) as secondhighestsalary
from(
    select salary,dense_rank() over (order by salary desc) as rnk
    from employee
) x where rnk =2; # x can also be writtten --> as ranked salaries where rnk=2;