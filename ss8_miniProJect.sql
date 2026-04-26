create database ss8_minipj;

use ss8_minipj;

create table department (
    dept_id int auto_increment primary key,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table employee (
    emp_id int auto_increment primary key,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date,
    salary decimal(10,2),
    dept_id int,
    foreign key (dept_id) references department(dept_id)
    on update cascade
);

create table project (
    project_id int auto_increment primary key,
    project_name varchar(150) not null,
    emp_id int,
    start_date date default (current_date),
    end_date date,
    foreign key (emp_id) references employee(emp_id)
);

-- thêm cột email
alter table employee
add email varchar(100) unique;

-- sửa kiểu dữ liệu project_name
alter table project
modify project_name varchar(200);

-- thêm check
alter table project
add constraint chk_date
check (end_date >= start_date or end_date is null);

-- them du lieu
insert into department (dept_id, dept_name, location) values
(1, 'it', 'ha noi'),
(2, 'hr', 'hcm'),
(3, 'marketing', 'da nang');

insert into employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) values
(1, 'nguyen van a', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'tran thi b', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'le minh c', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'pham thi d', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

insert into project (project_id, project_name, emp_id, start_date, end_date) values
(101, 'website redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'recruitment system', 3, '2024-02-01', '2024-08-01'),
(103, 'marketing campaign', 4, '2024-03-01', null);

-- cập nhật dữ liệu

-- tăng lương it
update employee
set salary = salary + 200
where dept_id = 1;

-- update 
update project
set end_date = '2024-12-31'
where end_date is null;

-- xóa dữ liệu
delete from project
where start_date < '2024-02-01';

-- truy vấn nâng cao
-- case & as
select 
    emp_name,
    email,
    case 
        when gender = 1 then 'nam'
        else 'nữ'
    end as gender_name
from employee;

-- hàm hệ thống
select 
    upper(emp_name) as emp_name_upper,
    year(now()) - year(birth_date) as age
from employee;

-- inner join

select 
    e.emp_name,
    e.salary,
    d.dept_name
from employee e
inner join department d 
on e.dept_id = d.dept_id;

-- group by & having

select 
    dept_id,
    count(*) as total_emp
from employee
group by dept_id
having count(*) >= 2; 
-- 
select *
from employee
where salary > (select avg(salary) from employee);


