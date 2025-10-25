create database hotel
use hotel
CREATE TABLE employee (
    Job_number INT PRIMARY KEY,
    Name NVARCHAR(50),
    B_D DATE,
    Salary DECIMAL(10,2),
    Age AS (DATEDIFF(YEAR, B_D, GETDATE()))
	)
	DROP TABLE IF EXISTS employee;

	CREATE TABLE employee (
    Job_number int primary key,
    Name nvarchar(50),
    B_D DATE,
    Salary DECIMAL(10,2),
    Age AS (DATEDIFF(YEAR, B_D, GETDATE()))
)
insert into employee(Job_number , Name , B_D , Salary )
values (1 , 'mohamed' , '1995-04-10' , 4000 )

insert into employee(Job_number , Name , B_D , Salary )
values (2 , 'sara' , '2005-06-10' , 5000 )

create table guest
( ID_guest int primary key ,
Name_guest nvarchar(50) ,
ID_number nvarchar(30) ,
)
insert into guest(ID_guest , Name_guest , ID_number )
values (100 , 'amera' , 2301241)
insert into guest(ID_guest , Name_guest , ID_number )
values (101 , 'salah' , 2301242)

CREATE TABLE Food (
    Name_food NVARCHAR(40),
    code_food INT PRIMARY KEY,
    price DECIMAL(8,2),
    About_food NVARCHAR(100)
)
insert into Food(Name_food ,code_food , price , About_food )
values ('»Ì “« „«—Ã—Ì «' , 10 , 250 , '»Ì “« »«·Ã»‰ Ê«·ÿ„«ÿ„')
insert into Food(Name_food ,code_food , price , About_food )
values ('»—Ã— ·Õ„' , 11 , 200 , '»—Ã— „⁄ »ÿ«ÿ” „ﬁ·Ì…')
create table Reservations 
(serial_number int primary key ,
room_number int ,
end_date date ,
booking_date date ,
 ID_guest INT,
    FOREIGN KEY (ID_guest) REFERENCES guest(ID_guest)
	)
INSERT INTO Reservations (serial_number, room_number, booking_date, end_date, ID_guest)
VALUES
(500, 203, '2025-10-24', '2025-10-28', 100),
(501, 101, '2025-10-25', '2025-10-27', 101);

CREATE TABLE Guest_Buy_Food (
    ID_guest INT,
    code_food INT,
    Quantity INT DEFAULT 1,
    PRIMARY KEY (ID_guest, code_food),
    FOREIGN KEY (ID_guest) REFERENCES guest(ID_guest),
    FOREIGN KEY (code_food) REFERENCES Food(code_food)
	)
	INSERT INTO Guest_Buy_Food (ID_guest, code_food, Quantity)
VALUES
(100, 10, 2), 
(101, 11, 1);  

SELECT * FROM employee;
SELECT * FROM guest;
SELECT * FROM Food;
SELECT * FROM Reservations;
SELECT * FROM Guest_Buy_Food;

