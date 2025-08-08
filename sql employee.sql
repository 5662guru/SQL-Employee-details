create database Employee;
use Employee;
create table Employee_table( Employee_id int,First_Name varchar(50),Last_Name varchar(50),Salary int,Joining_Date varchar(50),Department varchar(50),primary key(Employee_id));
show databases;
select * from Employee_table;
insert into Employee_table(Employee_id,First_Name,Last_Name,Salary,Joining_Date,Department) value 
(1,"Venkatesh",'S',100000,"08/28/2015","Banking"),
(2,"Rangavi",'P',75000,"08/28/2015","Business"),
(3,"Gopinath",'C',50000,"03/02/2016","Pharma"),
(4,"Dinesh",'G',50000,"03/02/2016","Insurance"),
(5,"Saibabu",'E',40000,"07/08/2017","Software"),
(6,"Hasan",'S',29000,"07/08/2027","Manufacturing"),
(7,"Divya",'P',33000,"07/08/2017","Healthcare"),
(8,"Aravindan",'R',40000,"07/08/2017","Healthcare"),
(9,"Sathish",'MD',45000,"03/02/2016","Automoblie"),
(10,"Prasanth",'PKP',34000,"03/02/2016","Insurance"),
(11,"Vijay",'R',25684,"03/02/2016","Business"),
(12,"Sivakumar",'K',54789,"03/02/2016","Software");
create table EmployeeIncentive_table(Employee_Ref_id int,Incentive_Date varchar(50),Incentive_Amount int,foreign key(Employee_Ref_id) references Employee_table(Employee_id));
insert into EmployeeIncentive_table(Employee_Ref_id,Incentive_Date,Incentive_Amount) value
(1,"01-Feb-16",5000),
(2,"01-Feb-16",3000),
(3,"01-Feb-16",4000),
(1,"01-Jan-17",4500),
(2,"01-Jan-17",3500);
select * from EmployeeIncentive_table;
-- 01.get all employee details from employee table.
select * from Employee_table;
-- 02.get first_name, Last_name from empolyee table.
select First_Name,Last_Name from employee_table;
-- 03. get first_name from employee table using alias name "Employee name".
select First_Name as "Employee name" from employee_table;
-- 04.get first_name from employee table in upper case.
select upper(First_Name) from Employee_table;
-- 05 get first_name from employee table in lower case.
select lower(First_Name) from Employee_table;
-- 06.get unique  from employee table.
select distinct Department from Employee_table;
 -- 07. select first 3 characters of first_name from employee table .
select substring(First_Name,1,3) from Employee_table;
-- 08. get position of a in name rangavi  from employee table.
select position('a'in 'Rangavi') from Employee_table where first_name="Rangavi" ;
-- 09. get first_name from employee table after removing white space from rigth side.
select rtrim(First_Name) from Employee_table;
-- 10. get first_name from employee table after removing white space from left side.
select ltrim(First_Name) from Employee_table;
-- 11.get length first_name from employee table.
select length(First_Name) from Employee_table;
-- 12. get first_name from employee table after replace a with $.
select replace(First_Name,'a','$') from Employee_table;
-- 13.get  first_name and Last_name as a single column  from employee table separated by a '_'.
select concat(First_Name,'_',Last_Name) from Employee_table;
-- 14. get first_name,joining year,joining month,joining date from employee table.
select FIRST_NAME,substring(joining_date,7,4) AS JoiningYear,substring(joining_date,1,2) AS JoiningMonth,substring(joining_date,4,2) AS JoiningDate from employee_table;
-- 15.get all employee details from the employee table order by  first_name ascending.
select First_Name from employee_table
order by First_Name  asc;
-- 16.get all employee details from the employee table order by  first_name descending.
select First_Name from employee_table
order by First_Name  desc;
-- 17.get all employee details from the employee table order by  first_name ascending and salary decending.
select * from employee_table
order by First_Name  asc,
 salary desc;
-- 18.get employee details from employee whose employee name is "Dinesh".
select * from employee_table where First_Name = "Dinesh"; 
-- 19. get employee details from employee whose employee name is "Dinesh" and "Roy".
select * from employee_table where First_Name = "Dinesh" or first_name = "Roy"; 
-- 20. get employee details from employee whose employee name is not "Dinesh" and "Roy".
select * from employee_table where First_Name <> "Dinesh" and first_name<>"roy";
-- 21.get employee details from employee whose first_name is starts with 's'.
select * from employee_table where First_Name like 's%';  
-- 22.get employee details from employee whose first_name is cointains 'v'.
select * from employee_table where First_Name like '%v%';  
-- 23.get employee details from employee whose first_name is ends  with 'n'.
select * from employee_table where First_Name like '%n';  
-- 24.get employee details from employee whose first_name is ends  with 'n' and name cointains 4 leters.
select * from employee_table where First_Name like '___n';  
-- 25.get employee details from employee whose first_name is starts  with 'j' and name cointains 4 leters.
select * from employee_table where First_Name like 'j___';  
-- 26.get employee details from employee who's salary greater than 60000.
select * from employee_table where salary>60000;
-- 27.get employee details from employee who's salary less than 80000.
select * from employee_table where salary<80000;
-- 28.get employee details from employee who's salary betweeen 50000 and 80000.
select * from employee_table where salary>50000 and salary<80000;
-- 29.get employee details from employee whose  salary name is venkatesh and rangavi.
select * from employee_table where First_name = "venkatesh" or First_name="rangavi";
-- 30. get names of employee from employee table who is '%' in last name;
select First_name from employee_table where First_Name like '%!%%' escape('!');
-- 31. get last_names  from employee table after replacing special character with white spaces;
select last_name replace() from employee_table;
-- 32.get department,total salary with respect to a depatment from employee table.
select department,sum(salary) from employee_table group by department; 
-- 33.get department,total salary with respect to a depatment from employee table order by total salary descending.
select department,sum(salary) from employee_table group by department order by sum(salary) desc; 
-- 34.get department,no of employee,total salary with respect to a depatment from employee table order by total salary descending.
select department,count(department),sum(salary) from employee_table group by department order by sum(salary) desc; 
