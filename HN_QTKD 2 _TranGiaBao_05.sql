create database AirlineManagement;
use AirlineManagement;
create table Passengers (
PassengerId varchar(10) primary key ,
FullName varchar (100) not null,
PassportNumber varchar(20) unique,
Nationality varchar (50) default  'Viet Nam'
);
create table Flights(
FlightId varchar(10) primary key,
DepartureCity varchar(50) not null,
ArrivalCity varchar(50) not null,
FlightDate datetime ,
FlightTime time 
);

CREATE TABLE Tickets (
    PassengerId varchar(10),
    FlightId   varchar(10),
    Class   ENUM('PhoThong', 'ThuongGia') DEFAULT 'PhoThong',
    Price    DECIMAL(15,2),
    PRIMARY KEY (PassengerId, FlightId),
foreign key (PassengerId) references Passengers(PassengerId),
   foreign key (FlightId) references Flights(FlightId)
);

insert into Passengers
value ('HK01', 'Nguyen Van Hung', 'B1234567', 'Viet Nam'),
('HK02', 'John Smith', 'C9876543', 'USA'),
('HK03', 'Tran Thi Mai', 'B2345678', 'Viet Nam'),
('HK04', 'Lee Min Ho', 'K1122334', 'Korea'),
('HK05', 'Pham Van Tuan', 'B3456789', 'Viet Nam');
insert into Flights
values ('VN100', 'Ha Noi', 'Da Nang', '2023-10-20', '08:00:00'),
('VN200', 'Ho Chi Minh', 'Ha Noi', '2023-10-21', '14:30:00'),
('VJ300', 'Ha Noi', 'Tokyo', '2023-10-22', '23:00:00');
insert into Tickets
value ('HK01', 'VN100', 'PhoThong', 1500000),
('HK01', 'VN200', 'ThuongGia', 3000000),
('HK02', 'VN100', 'PhoThong', 1500000),
('HK03', 'VN200', 'PhoThong', 1200000),
('HK03', 'VJ300', 'PhoThong', 5000000),
('HK04', 'VJ300', 'ThuongGia', 10000000),
('HK05', 'VN100', 'PhoThong', 1400000);

update Flights 
set FlightTime ='09:00:00'
where FlightId='VN100';


update Tickets
set Price = Price + 500000
where PassengerId = 'HK04' AND FlightId = 'VJ300';

delete from Tickets
where PassengerId = 'HK02' AND FlightId = 'VN100';

select PassengerId,FullName
from Passengers
where Nationality = 'Viet Nam';
select FlightId, ArrivalCity
from  Flights
where ArrivalCity= 'Ha Noi';
select PassengerId, FlightId, Price
from Tickets
where Class = 'ThuongGia';
select *
from  Flights 
where FlightDate <=  '2023-10-22'; 
select *
from Tickets
order by   Price desc;
select *
 from Passengers
 limit 2;
 









