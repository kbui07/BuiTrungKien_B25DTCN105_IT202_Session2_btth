create database books_management;
use books_management;

create table books (
	bookId char(5) primary key,
    bookName varchar(200) not null,
    quantity int check (quantity >=0),
    price decimal(10,2) default 5000
);

alter table books
add ngayNhap date;

create table borrow_books (
	borrowId int auto_increment primary key,
    bookId char(5) not null unique, 
    foreign key (bookId) references books (bookId),
    borrowDate datetime default (current_timestamp())
);