create database mern_web_db;
use mern_web_db;

create table departments(department_id int primary key auto_increment,department_name varchar(50) unique not null, location varchar(50) not null);

create table users(id int primary key auto_increment, first_name varchar(50) not null, last_name varchar(50) not null, email varchar(100) unique not null, phone varchar(15) unique, city varchar(50) not null, role enum('ADMIN', 'STAFF') default('STAFF'), is_active boolean default(true), department_id int references departments(department_id), created_at timestamp default(current_timestamp));

insert into departments(department_name,location) values('IT', 'Pune'),('HR', 'Mumbai'),('Finance', 'Nashik'),('Marketing', 'Nagpur'),('Sales', 'Kolhapur');
insert into Users(first_name, last_name, email, phone, city, role, department_id) values('Rahul', 'Patil', 'rahul@example.com', '9000000001', 'Pune', 'ADMIN', '1'),('Priya', 'Sharma', 'priya@example.com', '9000000002', 'Mumbai', 'STAFF', '2'),('Amit', 'Deshmukh', 'amit@example.com', '9000000003', 'Pune', 'STAFF', '1'),('Sneha', 'Joshi', 'sneha@example.com', '9000000004', 'Nashik', 'STAFF', '3'),('Rohan', 'Shinde', 'rohan@example.com', '9000000005', 'Mumbai', 'ADMIN', '2'),('Neha', 'Pawar', 'neha@example.com', '9000000006', 'Pune', 'STAFF', '1'),('Akash', 'Kadam', 'akash@example.com', '9000000007', 'Nagpur', 'STAFF', '4'),('Pooja', 'Jadhav', 'pooja@example.com', '9000000008', 'Kolhapur', 'STAFF', '5'),('Aditya', 'More', 'aditya@example.com', '9000000009', 'Pune', 'STAFF', '1'),('Sakshi', 'Kulkarni', 'sakshi@example.com', '9000000010', 'Mumbai', 'ADMIN', '2');

select * from users;
select * from departments;

select first_name, last_name, email, phone from users;

Select *from users where city = 'pune';

Select *from users where city = 'pune' and is_active=true;

Select *from users where city = 'Mumbai' or city = 'Nashik';

select * from users order by first_name;

select * from users order by id desc limit 5;

select u.first_name, u.last_name, u.department_id, d.department_name from users u join departments d on u.department_id = d.department_id;

select u.first_name, u.last_name, u.email from users u join departments d on u.department_id = d.department_id where d.department_name = 'IT';

select u.first_name, u.last_name, d.location from users u join departments d on u.department_id = d.department_id where d.location = 'Mumbai';

select u.first_name, u.last_name, d.department_name from users u join departments d on u.department_id = d.department_id where u.role = 'ADMIN';

select u.first_name, u.last_name, u.city from users u join departments d on u.department_id = d.department_id where u.city = 'Pune';

select u.*, d.department_name from users u join departments d on u.department_id = d.department_id order by d.department_name;
