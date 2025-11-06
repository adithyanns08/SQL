--Trips Table--

CREATE TABLE Trips (
ID NUMERIC,
Client_ID NUMERIC,
Driver_ID NUMERIC,
City_ID NUMERIC,
Status VARCHAR(50),
Request_At DATE)

INSERT INTO public.trips(ID, client_id, driver_id, city_id, status, request_at)
VALUES(1, 1, 10, 1, 'Completed', '2023-07-12'),
(2, 2, 11, 1, 'Cancelled_by_client', '2023-07-12'),
(3, 3, 12, 6, 'Completed', '2023-07-12'),
(4, 4, 13, 6, 'Cancelled_by_client', '2023-07-12'),
(5, 1, 10, 1, 'Completed', '2023-07-13'),
(6, 2, 11, 6, 'Completed', '2023-07-13'),
(7, 3, 12, 6, 'Completed', '2023-07-13'),
(8, 2, 12, 12, 'Completed', '2023-07-14'),
(9, 3, 10, 12, 'Completed', '2023-07-14'),
(10, 4, 13, 12, 'Cancelled_by_driver', '2023-07-14')

SELECT * FROM public.trips

CREATE TABLE Users (
User_ID NUMERIC,
Banned VARCHAR(50),
ROLE VARCHAR(20))

INSERT INTO public.users(user_id, banned, "role")
VALUES(1, 'No', 'client'),
(2, 'Yes', 'client'),
(3, 'No', 'client'),
(4, 'No', 'client'),
(10, 'No', 'driver'),
(11, 'No', 'driver'),
(12, 'No', 'driver'),
(13, 'No', 'driver')

SELECT * FROM public.users

SELECT t.request_at,
ROUND(SUM(CASE WHEN t.status IN ('cancelled_by_driver', 'cancelled_by_client') THEN 1 ELSE 0 END) * 1.0 / COUNT(*), 2)AS cancellation_rate
FROM Trips t
JOIN Users c ON t.client_id = c.user_id AND c.banned = 'No'
JOIN Users d ON t.driver_id = d.user_id AND d.banned = 'No'
GROUP BY t.request_at
ORDER BY t.request_at;



