create database projectmanagement;
use projectmanagement;

create table employees(
   employeeid varchar(100) primary key,
   fullname varchar(100) not null,
   hiredate date,
   salary decimal(10,2) default(5000),
   department enum('it','ketoan','nhansu')
   );
   
create table project(
   projectid varchar(10) primary key,
   projectname varchar(100),
   budget decimal(15,2)
   );
   
create table assignment(
   employeeid varchar(10),
     foreign key(employeeid) references employees(employeeid),
   projectid varchar(10),
	 foreign key(projectid) references project(projectid),
   workhours int not null
);

insert into employees(employeeid,fullname,hiredate,salary,department)
values
('NV01', 'Nguyen Tuan Anh', '2022-01-10', 1500.00, 'IT'),
('NV02', 'Tran Thi Mai', '2021-05-20', 1200.00, 'KeToan'),
('NV03', 'Le Van Hung', '2023-03-15', 1400.00, 'IT'),
('NV04', 'Pham Minh Tuan', '2020-11-02', 1600.00, 'NhanSu'),
('NV05', 'Hoang Thi Lan', '2022-08-01', 1300.00, 'IT');

insert into project(projectid,projectname,budget)
values
('DA01', 'Website Ban Hang', 50000.00),
('DA02', 'Phan Mem Noi Bo', 30000.00),
('DA03', 'Tuyen Dung Tai Nang', 10000.00);

insert into assignment(employeeid,projectid,workhours)
values
('NV01', 'DA01', 100),
('NV01', 'DA02', 50),
('NV02', 'DA02', 80),
('NV03', 'DA01', 120),
('NV03', 'DA03', 30),
('NV04', 'DA03', 60),
('NV05', 'DA01', 90);


update project
set budget= budget+5000
where projectid= 'NV01' and projectid= 'DA02';

update assignment
set workhours= 60
where employeeid= 'NV01' and projectid = 'DA02';

delete from assignment
where employeeid = 'NV03' and projectid= 'DA03';

select employeeid,fullname,salary
from employees
where department= 'it';

select projectid, projectname
from project
where budget>=40000;
