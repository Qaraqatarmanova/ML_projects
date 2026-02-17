-- Database: TRAVEL AGENCY

-- DROP DATABASE IF EXISTS "TRAVEL AGENCY";

CREATE DATABASE "TRAVEL AGENCY"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'ru-RU'
    LC_CTYPE = 'ru-RU'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;

create table Clients(
	client_id int primary key,
	fname varchar (50) not null,
	lname varchar (50) not null,
	age int check (age <= 75),
	gender varchar (50) not null,
	nationality varchar (50) not null,
	phone_number int unique,
	email varchar (50) unique,
	country varchar (50), 
	city varchar (50) not null
);

create table Hotels(
	hotel_id int Primary key,
	hotel_name varchar (50) not null,
	address varchar (50) not null,
	rating int check (rating<5),
	contacts varchar (255) not null
);

create table Guides (
	guide_id int primary key,
	first_name varchar (50) not null,
	last_name varchar(50) not null,
	age int check (age<=50),
	gender varchar (50) not null,
	nationality varchar (50) not null,
	language varchar (50) not null,
	contacts varchar (255) not null
);

create table flights (
	flight_id int primary key,
	airline varchar(50) not null,
	departure_city varchar(50) not null,
	arrival_city varchar(50) not null,
	departure_date_time date not null,
	arrival_date_time date not null
);

create table Tours (
	tour_id int primary key,
	country varchar(50) not null,
	city varchar(50) not null,
	start_date date not null,
	end_date date not null,
	duration int not null,
	hotel_id int,
	foreign key (hotel_id) references Hotels (hotel_id),
	flight_id int,
	foreign key (flight_id) references Flights (flight_id),
	Guide_id int, 
	foreign key (guide_id) references Guides (guide_id),
	description text,
	price int not null
);

create table Bookings(
booking_id int primary key,
client_id int,
foreign key (client_id) references Clients (client_id),
tour_id int,
foreign key(tour_id) references Tours (tour_id),
booking_date date
);

create table Payments(
	payment_id int primary key,
	booking_id int,
	foreign key(booking_id) references Bookings (booking_id),
	amount int not null,
	method varchar (50) default 'QR',
	date date not null,
	payer varchar(50) not null
);

create table Reviews(
	review_id int primary key,
	client_id int,
	foreign key(client_id) references Clients(client_id),
	tour_id int,
	foreign key(tour_id) references Tours (tour_id),
	rating int check(rating<=10),
	comments text
);

create table Managers(
	manager_id int primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	booking_id int,
	foreign key (booking_id) references Bookings(booking_id),
	deal_price int not null
);

create table Assistants (
	assistant_id int primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	manager_id int,
	foreign key (manager_id) references Managers(manager_id),
	notes text
);

alter table Clients alter column phone_number type varchar(15);

insert into Clients values (1, 'John', 'Doe', 30, 'male', 'American', +15551234567, 'mailto:john.doe@email.com', 'USA', 'New York');
insert into Clients values (2, 'Jane', 'Smith', 27, 'female', 'British', +447700900123 , 'jane.smith@email.co.uk', 'UK', 'London');
insert into Clients values (3, 'Ahmed', 'Ali', 65, 'male', 'Egyptian', +201002345678, 'ahmed.ali@email.com', 'Egypt', 'Cairo');

alter table Tours alter column duration type varchar(50);

--alter table Tours alter column flight_id type varchar(50);
--alter table Flights alter column flight_id type varchar(50);

ALTER TABLE Hotels ALTER COLUMN rating TYPE DECIMAL(2,1);

insert into Hotels values (201, 'Hotel Parisian', '123 Champs-Élysées, Paris', 4.5, +33123456789);
insert into Hotels values (202, 'Roman Retreat', '456 Via Roma, Rome', 4.7, +390698765432);
insert into Hotels values (203, 'Tokyo Tower Inn', '789 Shibuya, Tokyo', 4.8, +81312345678);

insert into Guides values (9801, 'Pierre', 'Dupont', 45, 'male', 'French', 'French, English', +33123456789);
insert into Guides values (1234, 'Giulia', 'Rossi', 38, 'female', 'Italian', 'Italian, English', +390698765432);
insert into Guides values (6554, 'Hiroshi', 'Tanaka', 50, 'male', 'Japanese', 'Japanese, English', +81312345678);

insert into Flights values (3465, 'Air France', 'New York', 'Paris', '2025-06-01 15:00', '2025-06-02 06:00');
insert into Flights values (7398, 'Alitalia', 'London', 'Rome', '2025-07-10 10:00', '2025-07-10 13:30');
insert into Flights values (9530, 'Japan Airlines', 'Los Angeles', 'Tokyo', '2025-08-05 12:00', '2025-08-06 16:00');

insert into Tours values (101, 'France', 'Paris', '2025-06-01', '2025-06-07', '7 days', 201, 3465, 9801, 'city of lights tour', 1500);
insert into Tours values (102, 'Italy', 'Rome', '2025-07-10', '2025-07-15', '5 days', 202, 7398, 1234, 'Ancient Rome Experience', 1200);
insert into Tours values (103, 'Japan', 'Tokyo', '2025-08-05', '2025-08-12', '7 days', 203, 9530, 6554, 'Samurai and Sushi Tour', 2000);

insert into Bookings values (1001, 1, 101, '2025-04-15');
insert into Bookings values (1002, 2, 102, '2025-04-16');
insert into Bookings values (1003, 3, 103, '2025-04-17');
insert into Bookings values (1004, 3, 103, '2025-04-18');

insert into Payments values (5001, 1001, 1500, 'credit', '2025-04-15', 'John Doe');
insert into Payments values (5002, 1002, 1200, 'paypal', '2025-04-16', 'Jane Smith');
insert into Payments (payment_id, booking_id, amount, date, payer) values (5003, 1003, 2000, '2025-04-17', 'Ahmed Ali');

insert into Reviews values (8520, 1, 101, 9, 'Amazing experience!');
insert into Reviews values (3654, 2, 102, 8, 'Great tour but a bit rushed.');
insert into Reviews values (7896, 3, 103, 10, 'Absolutely loved it!');

insert into Managers values (9630, 'Robert', 'Johnson', 1001, 1450);
insert into Managers values (9852, 'Laura', 'Williams', 1002, 1150);
insert into Managers values (9412, 'Daniel', 'Anderson', 1003, 1950);
insert into Managers values (9565, 'Nurly', 'Turebayeva', 1004, 2500);

insert into Assistants values (7552, 'Lucas', 'Martinez', 9630, 'Booked hotel and flights, need to arrange with guide');
insert into Assistants values (7553, 'Sophie', 'Dubois', 9852, 'Have done all things which needed');
insert into Assistants values (7554, 'Kenji', 'Yamamoto', 9412, 'Waiting for visa answer');

select *
from Tours;

select *
from Tours
where city='Tokyo';

select fname as first_name, lname as last_name, b.booking_id, b.booking_date
from Clients c
inner join Bookings b
on c.client_id=b.client_id
where c.fname='Jane';

select *
from hotels
where rating not between 4.6 and 5.0;

select sum(amount) as total
from Payments
where date>='2025-04-15';

select fname, lname
from Clients
where client_id in (
    select client_id from Reviews
	where rating>8);

select b.tour_id, t.country, t.city, count(*) as booking_count
from Bookings b
inner join Tours t on t.tour_id=b.tour_id
group by b.tour_id, t.country, t.city
having count(*) = (
    select max(tour_count)
    from(
        select count(*) as tour_count
        from Bookings
        group by tour_id
    ) as counts);

select payment_id, amount, date, payer, method
from Payments
where method!='QR';

insert into clients (client_id, fname, lname, gender, nationality, city)
	(select 4, first_name, last_name, 'male', 'kazakh', 'Almaty'
	from Managers
	where manager_id=9852);

create view clients_info
as select fname, lname
from Clients;

select*
from clients_info;

with GuideTourCount as (
    select guide_id, count(*) as tour_count
    from Tours
    group by guide_id)
select g.guide_id, g.first_name, g.last_name, gtc.tour_count
from Guides g
join GuideTourCount gtc on g.guide_id = gtc.guide_id;

select *
from Bookings b
right join Tour t on b.

select *
from Tours t
full outer join Bookings b on b.tour_id=t.tour_id;

select distinct city from Clients
union
select distinct city from Tours;

select *
from Clients c
where c.age>any(
	select g.age
	from Guides g);

select manager_id, first_name, last_name
from Managers
where manager_id not in (
	select manager_id from Assistants);

select c.client_id, c.fname, c.lname
from Clients c
left join Reviews r on c.client_id=r.client_id
where r.review_id is null;

select nationality, count(*) as client_count
from Clients
group by nationality
order by client_count desc;

select a.assistant_id, a.first_name as assistant_name, m.first_name as manager_name, m.last_name as manager_lastname
from Assistants a
right join Managers m on a.manager_id = m.manager_id;

select flight_id, airline, departure_city, arrival_city
from Flights
where departure_city!='Almaty'
and departure_date_time>='2025-07-10';

select f.flight_id, f.departure_city, f.arrival_city, t.country, t.city AS tour_city
from Flights f
inner join Tours t on f.flight_id = t.flight_id;

