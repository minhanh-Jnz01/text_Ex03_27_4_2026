drop database bookShop_db;
create database bookShop_db; 
use bookshop_db;

create table authors (
author_id int primary key auto_increment,
full_name varchar(255),
birth_year smallint,
nationality varchar(255)
);

create table books (
book_id int primary key auto_increment,
book_name varchar(500),
category varchar (50),
author_id int,
price decimal(18, 2) not null default 0,
publish_year smallint,
check (price >= 0),
foreign key (author_id) references authors(author_id)
);

create table customers (
customer_id int primary key auto_increment,
full_name varchar(255),
email varchar(255) not null unique,
check (email regexp '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
phone varchar(10) unique,
registration_date timestamp default current_timestamp
);

insert into authors (full_name, birth_year, nationality)
values 
('Nguyễn Nhật Ánh',  1955, 'Việt Nam'),
('Tố Hữu', 1920, 'Việt Nam'),
('Xuân Diệu', 1916, 'Việt Nam');

insert into books (book_name, category, author_id, price, publish_year)
values 
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 75000, 2008),
('Mắt biếc', 'Văn học', 1, 80000, 1990),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 90000, 2010),
('Việt Bắc', 'Thơ', 2, 70000, 1954),
('Từ ấy', 'Thơ', 2, 65000, 1938),
('Gió lộng', 'Thơ', 2, 72000, 1961),
('Vội vàng', 'Thơ', 3, 68000, 1938),
('Yêu', 'Thơ', 3, 75000, 1938),
('Thám tử conan', 'Trinh thám', 2, 52000, 2022);

insert into customers ( full_name, email, phone)
values
('Nguyễn Văn A', 'nguyenvana@gmail.com', '0987654321'),
('Trần Thị B', 'tranthib@gmail.com', '0998756432'),
('Dương Ái C', 'duongaic@gmail.com', '0898745685'),
('Lê Trần Minh D', 'minhd@gmail.com', '0526341897'),
('Hồ Minh N', 'hominhn@gmail.com', '0852461379');

-- insert into customers (full_name, email, phone)
-- value
-- ('Lê Hồ Minh N', 'hominhn@gmail.com', '0897564521');

--  lỗi vi phạm ràng buộc unique của email do email này đã tồn tại ở lần insert
-- trước nên không thể thêm email giống một lần nữa sẽ gây lỗi:
-- Duplicate entry 'hominhn@gmail.com' for key 'customers.email'

 select * from books 
 where category = 'Trinh thám' and price < 100000;
 
select * from customers 
where email like '%@gmail.com';

select * from books
order by price desc -- sắp xếm giảm dần
limit 3; -- lấy 3 dòng đầu tiên

update books
set price = price * 0.9
where publish_year < 2020 and book_id > 0;

select * from books;

