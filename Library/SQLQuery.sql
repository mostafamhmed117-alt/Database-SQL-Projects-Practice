create database Library_DB;
Go

use Library_DB;
Go

create table Books
(
BookID int identity Primary key,
Title nvarchar(150) not null,
AuthorName nvarchar(100) not null,
ISBN nvarchar(20) unique not null,
PublicationDate Date null,
Genre nvarchar(30)not null,
AdditionalDetails nvarchar(max)

);


create table BookCopies
(
BookCopyID int identity primary key,
BookID int references Books(BookID) not null,
AvailableStatus bit not null

);

create table Users
(
UserID int identity primary key,
FullName nvarchar(100) not null,
PhoneNumber nvarchar(20) not null,
Email nvarchar(100) null,
LipraryCardNumber nvarchar(100) Unique not null
);

create table BorrowRecord
(
BorrowRecordID int identity primary key,
BookCopyID int references BookCopies(BookCopyID) not null,
UserID int references Users(UserID) not null,
BorrowingDate SmallDateTime not null ,
DueDate Date not null,
ActualReturnDate Date not null
);


create table Settings
(
DefaultBorrowDays tinyInt null,
DefaultFinePerDay tinyInt null
);

create table Reservations 
(
ReservationID int identity primary key,
BookCopyID int references BookCopies(BookCopyID) not null,
UserID int references Users(UserID) not null,
ReservationDate Date not null
);


Create Table Fines
(
FineID int identity primary key,
BorrowRecordID int references BorrowRecord(BorrowRecordID) not null,
UserID int references Users(UserID) not null,
FineAmount SmallMoney not null,
FineStatus bit not null,
NumberOfLateDays int not null

);