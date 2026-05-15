drop database quan_ly_nhan_vien;
create database quan_ly_nhan_vien;
use quan_ly_nhan_vien;

-- Bảng Employees (Nhân viên)
create table Employees(
employee_id int auto_increment primary key,
full_name varchar(255) not null,
email varchar(255) not null unique,
phone_number varchar(15) unique,
hire_date date default (CURRENT_DATE()),
salary decimal(10,2) check (salary > 0)
);

-- Bảng Employee_Details (Thông Tin Nhân Viên)
create table Employee_Details (
detail_id int auto_increment primary key,
employee_id int not null,
citizen_id varchar(10) not null unique,
address varchar(100) not null,
working_status varchar (100) check ( working_status in ('Active','Inactive')),
foreign key (employee_id) references Employees(employee_id)
);

-- Bảng  Departments (Phòng ban)
create table  Departments (
department_id int auto_increment primary key,
department_name varchar (100) not null unique,
description varchar(255) 
);

-- Bảng Projects (Dự án)
create table Projects (
project_id int auto_increment primary key,
project_name varchar(255) not null ,
department_id int not null,
budget decimal(10,2) check (budget > 0),
project_status varchar (100) check(project_status in ('Pending','Doing','Done')),
foreign key (department_id) references Departments (department_id)
);

-- Bảng Work_Assignments (Phân công công việc)
create table Work_Assignments (
assignment_id int primary key,
employee_id int,
project_id int, 
start_date date not null,
deadline date not null,
completed_date date,
foreign key (employee_id) references Employees(employee_id),
foreign key (project_id) references Projects(project_id)
);

-- PHẦN 2: DML – INSERT, UPDATE, DELETE

-- Câu 1: INSERT

-- Chèn dữ liệu cho bảng Employees
insert into  Employees(full_name, email, phone_number, hire_date, salary)
values 
('Nguyen Van A','anv@gmail.com','0901234567','2022-01-15',12000000),
('Tran Thi B','btt@gmail.com','0912345678','2021-05-20',18000000),
('Le Van C','cle@yahoo.com','0922334455','2023-02-10',9500000),
('Pham Minh D','dpham@hotmail.com','0933445566','2020-11-05',22000000),
('Hoang Anh E','ehoang@gmail.com','0944556677','2023-01-12',15000000);

-- Chèn dữ liệu cho bảng Employee_Details
insert into Employee_details(employee_id, citizen_id, address, working_status)
values 
(1,'123456789','Ha Noi','Active'),
(2,'234567890','Hai Phong','Active'),
(3,'345678901','Da Nang','Inactive'),
(4,'456789012','Ho Chi Minh','Active'),
(5,'567890123','Can Tho','Active');

-- Chèn dữ liệu cho bảng Departments
insert into  Departments(department_name, description)
values 
('IT','Phòng công nghệ thông tin'),
('HR','Phòng nhân sự'),
('Marketing','Phòng marketing'),
('Finance','Phòng tài chính'),
('Sales','Phòng kinh doanh');

-- Chèn dữ liệu cho bảng Bảng Projects
insert into  Projects(project_name, department_id, budget, project_status)
values 
('Website Company',1,50000000,'Doing'),
('Recruitment 2025',2,20000000,'Pending'),
('Ads Campaign',3,30000000,'Doing'),
('Accounting System',4,45000000,'Done'),
('Customer Expansion',5,45000000,'Pending');

-- Chèn dữ liệu cho bảng Work_Assignments
insert into  Work_Assignments(assignment_id, employee_id, project_id, start_date, deadline, completed_date)
values 
('101',1,1,'2024-01-10','2024-02-10',null),
('102',2,2,'2024-02-01','2024-03-01','2024-02-25'),
('103',3,3,'2024-02-01','2024-04-05',null),
('104',4,4,'2023-10-10','2023-12-10','2023-12-05'),
('105',5,5,'2024-04-01','2024-05-01',null);

-- Câu 2: UPDATE & DELETE
-- Tăng thêm 5.000.000 ngân sách cho các dự án thuộc phòng ban 'IT' (mã phòng 1)
update Projects
set budget = budget + 5000000
where department_id = 1;

-- Xóa các bản ghi trong Work_Assignments đã hoàn thành và có ngày bắt đầu trước năm 2024
delete from Work_Assignments 
where completed_date is not null 
and start_date < '2024-01-01';

-- PHẦN 3: TRUY VẤN CƠ BẢN

-- Câu 1: Liệt kê các thông tin dự án gồm project_id, project_name, budget của những dự án thuộc phòng ban 'IT' và có ngân sách lớn hơn 30.000.000.
select project_id,project_name,budget 
from projects
where department_id = 1
and budget > 30000000;

-- Câu 2: Liệt kê các thông tin nhân viên gồm employee_id, full_name, email của những nhân viên có ngày vào làm trong năm 2022 và email thuộc tên miền '@gmail.com'
select employee_id, full_name, email 
from employees
where (hire_date between '2022-01-01' and '2022-12-31')
and email like '%@gmail.com';

-- Câu 3:Liệt kê danh sách nhân viên gồm employee_id, full_name, salary, trong đó danh sách được sắp xếp theo lương giảm dần và chỉ hiển thị 3 nhân viên bắt đầu từ người thứ 2 (bỏ qua người lương cao nhất).
select employee_id, full_name, salary
from employees
order by salary desc
limit 3 offset 2;

-- PHẦN 4: TRUY VẤN NÂNG CAO 

-- Câu 1: Liệt kê các thông tin phân công gồm mã phân công, tên nhân viên, tên dự án, ngày bắt đầu, hạn hoàn thành, với dữ liệu được lấy từ các bảng liên quan và chỉ hiển thị các công việc chưa hoàn thành (completed_date IS NULL).
select w.assignment_id, e.full_name, p.project_name, w.start_date, w.deadline
from work_assignments w
inner join employees e on e.employee_id = w.employee_id
inner join projects p on p.project_id = w.project_id
where completed_date is null;

-- Câu 2: Liệt kê tổng ngân sách dự án theo từng phòng ban gồm department_name và total_budget, chỉ hiển thị những phòng ban có tổng ngân sách lớn hơn 40.000.000.
select sum(p.budget) as total_budget , d.department_name
from projects p
inner join departments d on d.department_id = p.department_id
group by  p.department_id, d.department_name
having total_budget > 4000000;


-- Câu 3: Liệt kê các thông tin nhân viên gồm employee_id, full_name, working_status của những nhân viên có trạng thái làm việc là 'Active' nhưng chưa từng tham gia dự án nào có ngân sách lớn hơn 40.000.000.
-- select e.employee_id, e.full_name, ed.working_status
-- from  employee_details ed
-- inner join employees e on e.employee_id = ed.employee_id
-- inner join projects p on p.department_id = ed.department_id
-- where working_status = 'Active'
-- and budget < 40000000;

-- PHẦN 5: INDEX & VIEW

-- Câu 1: Tạo một chỉ mục (index) tên idx_assignment_dates trên bảng Work_Assignments dựa trên hai cột start_date và completed_date nhằm tối ưu truy vấn.
create index  idx_assignment_datesn 
on  Work_Assignments (start_date, completed_date);

-- Câu 2:Tạo một khung nhìn (view) tên vw_overdue_assignments hiển thị mã phân công, tên nhân viên, tên dự án, ngày bắt đầu và hạn hoàn thành, trong đó chỉ chứa các công việc chưa hoàn thành và đã quá hạn so với ngày hiện tại (CURDATE()).
create view vw_overdue_assignments as
select w.assignment_id, e.full_name, p.project_name, w.start_date, w.deadline
from work_assignments w
inner join employees e on e.employee_id = w.employee_id
inner join projects p on p.project_id = w.project_id
where completed_date is null 
and deadline < (CURDATE());

-- PHẦN 6: TRIGGER
-- Câu 1: Viết một trigger tên trg_after_assignment_insert sao cho khi thêm mới một phân công vào bảng Work_Assignments, hệ thống tự động cập nhật trạng thái dự án tương ứng thành 'Doing'.
delimiter $$
create trigger trg_after_assignment_insert 
after insert on Work_Assignments
for each row
begin 
	update projects
    set project_status = 'Doing'
	where project_id = new.project_id;
end $$
delimiter ;

-- Câu 2: Viết một trigger tên trg_prevent_delete_employee ngăn chặn việc xóa nhân viên nếu nhân viên đó vẫn còn công việc chưa hoàn thành (completed_date IS NULL).
drop trigger trg_prevent_delete_employee ;
delimiter $$
create trigger trg_prevent_delete_employee 
after delete on employees
for each row 
begin 
	if completed_date is null 
    then signal sqlstate '45000' 
    set message_text = 'Không thể xóa nhân viên vì nhân viên đó vẫn còn công việc chưa hoàn thành';
    end if;
end $$
delimiter ;
    