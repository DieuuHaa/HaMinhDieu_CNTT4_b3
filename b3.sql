create database b3;
use b3;
-- 1 khởi tạo 
create table departments (
    dept_id int primary key,
    dept_name varchar(100)
);

create table invoices (
    invoice_id int primary key,
    patient_id int,
    dept_id int,
    amount decimal(10, 2)
);
-- chèn dữ liệu 
insert into departments values
    (1, 'Nội'),
    (2, 'Ngoại');

insert into invoices values
    (101, 1, 1, 500.00),
    (102, 2, 1, 300.00),
    (103, 3, 2, 1000.00);
-- tạo view báo cáo 
create view department_revenue_view as
select
    d.dept_name as `tên khoa`,
    count(distinct i.patient_id) as `tổng số bệnh nhân`,
    sum(i.amount) as `tổng doanh thu`
from departments d
join invoices i on d.dept_id = i.dept_id
group by d.dept_id, d.dept_name;
-- 3 
select * from department_revenue_view;
-- giỉa lập hành vi của kế toán 
update department_revenue_view
set `tổng doanh thu` = 9999.00
where `tên khoa` = 'Nội';