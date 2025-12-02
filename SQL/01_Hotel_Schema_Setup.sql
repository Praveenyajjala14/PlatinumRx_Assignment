-- Creating hotel management system database

create database hotel;

use hotel;

-- users table
create table users (
  user_id varchar(50) PRIMARY KEY,
  name varchar(100),
  phone_number varchar(20),
  mail_id varchar(200),
  billing_address text
);

-- bookings table
create table booking (
	bookind_id varchar(50) PRIMARY KEY,
    booking_date timestamp,
    room_no varchar(50),
    user_id varchar(50)
);

-- booking_commercials table
create table booking_commercials (
	id varchar(50) PRIMARY KEY,
    booking_id varchar(50),
    bill_id varchar(50),
    bill_date timestamp,
    item_id varchar(50),
    item_quantity numeric
);

-- items table
create table items(
	item_id varchar(50) primary key,
    item_name varchar(50),
    item_rate numeric
);

-- Inserting the values into the table
insert into users values ('21wrcxuy-67erfn','John Doe','97XXXXXXXX','john.doe@example.com','Hyderabad');

insert into booking values ('bk-09f3e-95hj','2021-09-23 07:36:48','rm-bhf9-aerjn','21wrcxuy-67erfn');

insert into booking_commercials values('q3o4-ahf32-o2u4','bk-09f3e-95hj','bl-0a87y-q340','2021-09-23 12:03:22','itm-a07vh-aer8',1);
insert into booking_commercials values('q34r-3q4o8-q34u','bk-09f3e-95hj','bl-0a87y-q340','2021-09-23 12:03:22','itm-a9e8-q8fu',3);

insert into items values ('itm-a9e8-q8fu', 'Tawa Paratha', 18);
insert into items values ('itm-a07vh-aer8', 'Mix Veg', 89);

select * from users;
