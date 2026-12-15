create database ola;
use ola;

select * from booking;

-- 1. Retrieve all successful bookings:
create view Successful_Booking as 
select * 
from booking 
where Booking_Status = 'Success';

-- 2. Find the average ride distance for each vehicle type:
create view average_ride_distance as
select Vehicle_Type , avg(Ride_Distance) as Average_Distance
from booking 
group By Vehicle_Type;

-- 3. Get the total number of cancelled rides by customers:
create view  cancelled_rides_by_customers as
select count(*)
from booking
where Booking_Status = 'Canceled by Customer';

-- 4. List the top 5 customers who booked the highest number of rides:
create view top_5_customers as 
select Customer_ID , count(Booking_ID) as total_ride
from booking
group by Customer_ID 
order by total_ride desc limit 5;

-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
create view rides_cancelled_by_drivers_P_C_Issues as
select count(*) 
from booking
where Canceled_Rides_by_Driver ='Personal & Car related issue';

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
Create View Max_Min_Driver_Rating As
SELECT MAX(Driver_Ratings) as max_rating,
MIN(Driver_Ratings) as min_rating
FROM booking
 WHERE Vehicle_Type = 'Prime Sedan';

-- 7. Retrieve all rides where payment was made using UPI:
create view UPI_Payment as
select  * 
from booking 
where Payment_Method = 'UPI';

-- 8. Find the average customer rating per vehicle type:
create view avg_Customer_Rating as
select Vehicle_Type , avg(Customer_Rating) as avg_customer_rating
from booking 
group by Vehicle_Type;

-- 9. Calculate the total booking value of rides completed successfully:
create view total_successful_ride_value as
select count(*) as total_successful_ride_value
from booking 
where Booking_Status='Success';

-- 10. List all incomplete rides along with the reason:
Create View Incomplete_Rides_Reason As
SELECT Booking_ID, Incomplete_Rides_Reason
FROM booking
WHERE Incomplete_Rides = 'Yes';



-- 1. Retrieve all successful bookings:
select * from Successful_Booking;

-- 2. Find the average ride distance for each vehicle type:
select * from average_ride_distance;

-- 3. Get the total number of cancelled rides by customers:
select * from cancelled_rides_by_customers;

-- 4. List the top 5 customers who booked the highest number of rides:
select * from top_5_customers; 

-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
select * from rides_cancelled_by_drivers_P_C_Issues;

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
select * from Max_Min_Driver_Rating;

-- 7. Retrieve all rides where payment was made using UPI:
select * from UPI_Payment;

-- 8. Find the average customer rating per vehicle type:
select * from avg_Customer_Rating;

-- 9. Calculate the total booking value of rides completed successfully:
select * from total_successful_ride_value;

-- 10. List all incomplete rides along with the reason:
select * from Incomplete_Rides_Reason;
