create database ProjectManagement;
use ProjectManagement;
create table Employees(
EmployeeId varchar(10) primary key,
FullName varchar(100) not null,
HireDate date,
Salary decimal(10,2) default(5000),
Department enum('IT','KeToan', 'NhanSu')
);
create table Project(
ProjectId varchar(10) primary key,
ProjectName varchar(100) not null,
Budget decimal(15,2)
);
create table Assignment(
EmployeeId varchar(10),
foreign key (EmployeeId) references Employees(EmployeeId),
ProjectId varchar(10),
foreign key (ProjectId) references Project(ProjectId),
WorkedHours int not null,
primary key (EmployeeId,ProjectId)
);
-- Thêm dữ liệu vào bảng
insert into Employees values
('NV01', 'Nguyen Tuan Anh', '2022-01-10', 1500.00, 'IT'),
('NV02', 'Tran Thi Mai', '2021-05-20', 1200.00, 'KeToan'),
('NV03', 'Le Van Hung', '2023-03-15', 1400.00, 'IT'),
('NV04', 'Pham Minh Tuan', '2020-11-02', 1600.00, 'NhanSu'),
('NV05', 'Hoang Thi Lan', '2022-08-01', 1300.00, 'IT');
insert into Project values 
('DA01', 'Website Ban Hang', 50000.00),
('DA02', 'Phan Mem Noi Bo', 30000.00),
('DA03', 'Tuyen Dung Tai Nang', 10000.00);
insert into Assignment values
('NV01', 'DA01', 100),
('NV01', 'DA02', 50),
('NV02', 'DA02', 80),
('NV03', 'DA01', 120),
('NV03', 'DA03', 30),
('NV04', 'DA03', 60),
('NV05', 'DA01', 90);
-- Tăng ngân sách (Budget) của dự án có mã 'DA01' thêm 5000.
update Project
set Budget = Budget+ 5000 
where ProjectId = 'DA01';
-- Cập nhật số giờ làm (WorkedHours) của nhân viên 'NV01' tại dự án 'DA02' thành 60
update Assignment
set WorkedHours = 60
where EmployeeId = 'NV01' and ProjectId = 'DA02';
-- Xoá bản ghi phân công của nhân viên 'NV03' khỏi dự án 'DA03'
delete from Assignment
where EmployeeId = 'Nv03' and ProjectId = 'DA03';
-- Lấy danh sách nhân viên gồm (EmployeeId, FullName, Salary) thuộc phòng ban 'IT'
select EmployeeId, FullName, Salary from Employees
where Department = 'IT';
-- Lấy danh sách dự án gồm (ProjectId, ProjectName) có ngân sách lớn hơn hoặc bằng 40000
select ProjectId, ProjectName from Project
where Budget >= 40000;
-- Lấy danh sách phân công (EmployeeId, WorkedHours) của dự án có mã là 'DA01'
select EmployeeId, WorkedHours from Assignment
where ProjectId = 'DA01';
-- Tìm kiếm các nhân viên có tên chứa chữ 'Tuan'
select * from Employees
where FullName like '%Tuan%';
-- Lấy danh sách lương của nhân viên (EmployeeId, FullName, Department, Salary), sắp xếp theo thứ tự giảm dần
select EmployeeId, FullName, Department, Salary from Employees
order by Salary desc;
-- Lấy thông tin của 3 nhân viên đầu tiên trong bảng nhân viên có lương thấp nhất
select * from Employees
order by Salary asc
limit 3;
-- Tính tổng số lương mà công ty phải trả cho mỗi phòng ban. Hiển thị: Department, TotalSalary
select Department, sum(Salary) as TotalSalary 
from Employees
group by Department;
-- Tính số giờ làm trung bình của các nhân viên trong từng dự án. Hiển thị: ProjectId, AverageWorkedHours
select ProjectId, avg(WorkedHours) as AverageWorkedHours
from Assignment
group by ProjectId;
-- Tìm những dự án (ProjectId, ProjectName) có ít nhất 2 nhân viên tham gia
select ProjectId, ProjectName, 
count(*) as TotalProject
from Project
group by ProjectId, ProjectName
having count(*) < 2;
 