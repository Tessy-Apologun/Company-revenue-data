--- creating Employees table
Create table Employees #Table name
(
Employee_id int primary key, 
 First_Name varchar(53),
 Last_Name varchar(53),
Department varchar(255),
Salary decimal(10,2) 
);
insert Into Employees  (Employee_id,First_Name,Last_Name,Department,Salary) values
(1, 'John', 'Doe' ,'Sales', 50000.00),
(2, 'Jane', 'Smith', 'Marketing', 60000.00),
(3, 'Bob', 'Johnson', 'IT', 70000.00),
(4, 'Alice', ' Brown', 'HR', 55000.00),
(5, 'Mike', 'Davis', 'Finance', 65000.00),
(6, 'Tessy', 'Apologun', 'Data', 200000.00),
(7, 'Matthew', 'Simon', 'Sales', 165000.00),
(8, 'John', 'Ola', 'Finance', 80000.00),
(9, 'Bobby','Timothy', 'IT', 95000.00),
(10, 'Michael', 'Ayeni', 'Data',150000),
(11,'Micahael', 'Martins', 'Marketing', 70000.00),
(12, 'Anthony', 'Williams','HR', 90000.00),
(13, 'Wales', 'David', 'Sales', 45000.00),
(14, 'Dare', 'Tomi', 'Finance', 68000.00),
(15, 'Samuel', 'Victor', 'Data', 120000.00);

select *
from employees;

select *
from employees
where salary > 55000 and Department = 'Sales' ;

SELECT *
FROM employees
order by First_Name asc, salary desc;

select Department ,round(AVG(Salary),2)  AS Averege_salary
from employees
group by department;

select Department   ,max(Salary) AS Maximum_salary
from employees
where Department ='marketing';

select Department, sum(salary) AS Total_salary
from employees 
group by Department;

select*
from employees
where salary 
between 70000.00 and 150000;

select First_Name, Last_Name,Department
from employees
where Department IN ('IT','HR');

select Department , round(avg(salary),2) AS AV_Salary
FROM employees
group by Department
HAVING avg(salary) > 60000.00;

select *
FROM employees
WHERE Salary >  
(select avg(Salary) 
from employees);

select*
from employees;

select Department, salary
from employees
order by Salary desc 
limit 2;

select concat(first_name, ' ', last_name), Salary
from employees;

select *
from employees
where Salary <> 50000;

select *
from employees
where Department in ('Marketing', 'Data');

select *
from employees
where First_Name like 'J%' AND Last_Name like '%I%';

select *
from employees
where First_Name LIKE '_____' AND Department LIKE '_____';

select *
from employees
where Salary IS NOT NULL;

select count(Employee_id) AS NUMBER_OF_EMPLOYEES, Department
from employees
group by Department
having NUMBER_OF_EMPLOYEES >2;

select *
from employees
order by Employee_id desc;

select *
from employees
limit 7
offset 4;

select Salary, Salary+10000 AS INCREASED_SALARY, First_Name,Department
from employees;
