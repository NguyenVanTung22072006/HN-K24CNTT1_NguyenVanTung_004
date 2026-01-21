create database ket_thuc_mon_it202_de_004;
use ket_thuc_mon_it202_de_004;

-- Bảng Độc giả
create table Readers (
reader_id int primary key auto_increment,
full_name varchar(100) not null,
email varchar(100) not null unique,
phone_number varchar(10) not null,
created_at date
);

-- Bảng Chi tiết thẻ thành viên
create table Membership_Details (
card_number varchar(20) primary key,
reader_id int,
ranks varchar(20) check (ranks in ('Standard', 'VIP')),
expiry_date date,
citizen_id varchar(9),
foreign key (reader_id) references Readers(reader_id)
);

-- Bảng Danh mục sách
create table Categories (
category_id int primary key auto_increment,
category_name varchar(100) not null,
description varchar(200)
);

-- Bảng Sách
create table Books(
book_id int primary key auto_increment,
title varchar(100) not null,
author varchar(200),
category_id int,
price int,
stock_quantity int,
foreign key (category_id) references Categories(category_id)
);

-- Bảng Hồ sơ mượn trả
create table Loan_Records (
loan_id int primary key auto_increment,
reader_id int,
book_id int,
borrow_date date,
due_date date,
return_date date,
foreign key (reader_id) references Readers(reader_id),
foreign key (book_id) references Books(book_id)
);


insert into Readers(full_name, email, phone_number, created_at) value
('Nguyen Van A', 'anv@gmail.com', '901234567', '2022-1-15'),
('Tran Thi B', 'btt@gmail.com', '912345678', '2022-5-20'),
('Le Van C', 'cle@yahoo.com', '922334455', '2023-2-10'),
('Pham Minh D', 'dpham@hotmail.com', '933445566', '2023-11-5'),
('Hoang Anh E', 'ehoang@gmail.com', '944556677', '2024-1-12');


insert into Membership_Details value 
('CARD-001', '1', 'Standard', '2022-1-15', '123456789'),
('CARD-002', '2', 'VIP', '2025-5-20', '234567890'),
('CARD-003', '3', 'Standard', '2024-2-10', '345678901'),
('CARD-004', '4', 'VIP', '2025-11-5', '456789012'),
('CARD-005', '5', 'Standard', '2026-1-12', '567890123');


insert into Categories(category_name, description) value
('IT', 'Sách về công nghệ thông tin và lập trình'),
('Kinh Te', 'Sách kinh doanh, tài chính, khởi nghiệp'),
('Van Hoc', 'Tiểu thuyết, truyện ngắn, thơ'),
('Ngoai Ngu', 'Sách học tiếng Anh, Nhật, Hàn'),
('Lich Su', 'Sách nghiên cứu lịch sử, văn hóa');


insert into Books(title, author, category_id, price, stock_quantity) value
('Clean Code', 'Robert C. Martin', '1', '450000', '10'),
('Dac Nhan Tam', 'Dale Carnegie', '2', '150000', '50'),
('Harry Potter 1', 'J.K. Rowling', '3', '250000', '5'),
('IELTS Reading	Cambridge', '4', '180000', '0'),
('Dai Viet Su Ky', 'Le Van Huu', '5', '300000', '20');


insert into Loan_Records value
('101', '1', '1', '2023-11-15',	'2023-11-22', '2023-11-20'),
('102', '2', '2', '2023-12-1', '2023-12-8',	'2023-12-5'),
('103', '1', '3', '2024-1-10', '2024-1-17', NULL),
('104',	'3', '4', '2023-5-20', '2023-5-27', NULL),
('105',	'4', '1', '2024-1-18', '2024-1-25', NULL);

update Loan_Records
set due_date = '2023-6-4'
where loan_id = 103;




-- TRUY VAN DU LIEU CO BAN
-- Cau 1 
select book_id, title, price from Books
where category_id = '1' and (price > 200000);

-- Cau 2 
select reader_id, full_name, email
from Readers
where email like '%@gmail.com';

