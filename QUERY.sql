-- =========================================================================
-- SYSTEM: Football Ticket Booking System Database Setup Template
-- DESCRIPTION: Pseudo-DDL Template for Table Creation & Data Insertion
-- INSTRUCTIONS: Replace 'TYPE' and the constraint placeholders with your own
--               actual data types, relational keys, and check criteria.
-- =========================================================================

-- DROP TABLES IF THEY ALREADY EXIST TO PREVENT CONFLICTS
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Matches;
DROP TABLE IF EXISTS Users;

-- =========================================================================
-- 1. CREATE USERS TABLE
-- =========================================================================
create table Users (
  user_id int primary key,
  full_name varchar(100) unique,
  email varchar(50),
  role varchar(50),
  phone_number varchar(20),

  check (role in ('Ticket Manager', 'Football Fan'))
);

-- =========================================================================
-- 2. CREATE MATCHES TABLE
-- =========================================================================
CREATE TABLE Matches (
match_id INT primary key,
    fixture VARCHAR(100),
    tournament_category VARCHAR(50),
    base_ticket_price DECIMAL(10,2),
    match_status VARCHAR(20),

  check (base_ticket_price >=0),
  check (match_status in ('Available', 'Selling Fast', 'Sold Out','Postponed'  ))
  
);

-- =========================================================================
-- 3. CREATE BOOKINGS TABLE
-- =========================================================================
create table Bookings(
  booking_id INT PRIMARY KEY,
    user_id INT,
    match_id INT,
    seat_number VARCHAR(20),
    payment_status VARCHAR(50),
    total_cost DECIMAL(10,2),

  foreign key (user_id) references users(user_id),
  foreign key (match_id) references matches(match_id),
  check (total_cost >=0),

  CHECK (payment_status IN ('Pending', 'Confirmed', 'Cancelled', 'Refunded'))
)


-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO USERS
-- =========================================================================
INSERT INTO Users (user_id, full_name, email, role, phone_number) VALUES
(1, 'Tanvir Rahman', 'tanvir@mail.com', 'Football Fan', '+8801711111111'),
(2, 'Asif Haque', 'asif@mail.com', 'Football Fan', '+8801722222222'),
(3, 'Sajjad Rahman', 'sajjad@mail.com', 'Ticket Manager', '+8801733333333'),
(4, 'Jannat Ara', 'jannat@mail.com', 'Football Fan', NULL);

-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO MATCHES
-- =========================================================================
INSERT INTO Matches (match_id, fixture, tournament_category, base_ticket_price, match_status) VALUES
(101, 'Real Madrid vs Barcelona', 'Champions League', 150.00, 'Available'),
(102, 'Man City vs Liverpool', 'Premier League', 120.00, 'Selling Fast'),
(103, 'Bayern Munich vs PSG', 'Champions League', 130.00, 'Available'),
(104, 'AC Milan vs Inter Milan', 'Serie A', 90.00, 'Sold Out'),
(105, 'Juventus vs Roma', 'Serie A', 80.00, 'Available');

-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO BOOKINGS
-- =========================================================================
INSERT INTO Bookings (booking_id, user_id, match_id, seat_number, payment_status, total_cost) VALUES
(501, 1, 101, 'A-12', 'Confirmed', 150.00),
(502, 1, 102, 'B-04', 'Confirmed', 120.00),
(503, 2, 101, 'A-13', 'Confirmed', 150.00),
(504, 2, 101, NULL, NULL, 150.00),
(505, 3, 102, 'C-20', 'Pending', 120.00);


-- Query 1
select match_id,fixture,base_ticket_price from matches
where tournament_category = 'Champions League' and
match_status = 'Available'

-- Query 2
select user_id,full_name,email from users
where full_name like ('Tanvir%') or full_name ilike('%haque%')

--Query 3
select booking_id,user_id,match_id, 
  coalesce(payment_status,'Action Required')
  as systematic_status from bookings
where payment_status is null 

-- Query 4
select bookings.booking_id,
users.full_name,
matches.fixture,
bookings.total_cost from bookings
inner join users on bookings.user_id= users.user_id
inner join matches
on bookings.match_id=matches.match_id

-- Query 5
select u.user_id, u.full_name, b.booking_id from users as u
left join bookings as b on u.user_id= b.user_id;

-- Query 6
select booking_id,match_id,total_cost
from bookings where total_cost> (select avg(total_cost)
  from bookings)

  -- Query 7
  select match_id,fixture,base_ticket_price
from matches order by base_ticket_price desc
limit 2 offset 1
