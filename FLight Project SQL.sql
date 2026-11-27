CREATE DATABASE AirportttttttTtttttttttttttttttttt;
USE AirportttttttttttttTtttttttttttttt;
CREATE TABLE flights(
airline VARCHAR(50) NOT NULL,
flightid VARCHAR(50) NOT NULL,
tail_num VARCHAR(50),
origin VARCHAR(50) NOT NULL,
destination VARCHAR(50) NOT NULL,
sched_dep TIMESTAMP NOT NULL,
actual_dep TIMESTAMP ,
dep_delay_min INT,#DEP DELAY MIN CAN BE NULL BCUZ IT COULD BE ON TIME
arr_delay_min INT,
distance_km INT,
cancelled BOOLEAN NOT NULL);
#DISTANCE sched departure actual dept cant be null bcuz it has fixed time
#arrdelay dep delay can be null bcuz flight could be on time so that part maybe
#missing to fill but sched dep,actual dept has fixed time always
INSERT INTO flights (airline, flightid, tail_num, origin, destination, sched_dep, actual_dep, dep_delay_min, arr_delay_min, distance_km, cancelled) 
VALUES
('IndiGo', '6E159', 'VT-IGA', 'BOM', 'GOI', '2026-10-01 06:30:00', '2026-10-01 06:22:00', -8, -5, 430, FALSE),
('Akasa Air', 'QP606', 'VT-QPA', 'BOM', 'BLR', '2026-10-01 06:30:00', '2026-10-01 06:27:00', -3, -2, 840, FALSE),
('IndiGo', '6E160', 'VT-IGB', 'DEL', 'BOM', '2026-10-01 07:15:00', '2026-10-01 07:46:00', 31, 29, 1140, FALSE),
('Akasa Air', 'QP875', 'VT-QPB', 'HYD', 'DEL', '2026-10-01 07:30:00', '2026-10-01 07:53:00', 23, 13, 1260, FALSE),
('IndiGo', '6E326', 'VT-IGC', 'BOM', 'DEL', '2026-10-01 08:00:00', '2026-10-01 08:52:00', 52, 38, 1140, FALSE),
('Akasa Air', 'QP908', 'VT-QPC', 'BOM', 'GOI', '2026-10-01 08:30:00', '2026-10-01 08:50:00', 20, 23, 430, FALSE),
('Air India', 'AI935', 'VT-AIA', 'BOM', 'GOI', '2026-10-01 09:00:00', '2026-10-01 09:07:00', 7, 9, 430, FALSE),
('SpiceJet', 'SG960', 'VT-SGA', 'BLR', 'BOM', '2026-10-01 09:30:00', '2026-10-01 10:23:00', 53, 40, 840, FALSE),
('SpiceJet', 'SG691', 'VT-SGB', 'BLR', 'DEL', '2026-10-01 10:00:00', '2026-10-01 09:52:00', -8, -3, 1740, FALSE),
('Air India', 'AI164', 'VT-AIB', 'DEL', 'HYD', '2026-10-01 10:15:00', '2026-10-01 10:54:00', 39, 46, 1260, FALSE),
('Air India', 'AI470', NULL, 'BOM', 'GOI', '2026-10-01 11:00:00', '2026-10-01 13:00:00', 120, 119, 430, FALSE),
('SpiceJet', 'SG272', 'VT-SGC', 'BLR', 'BOM', '2026-10-01 11:45:00', '2026-10-01 12:23:00', 38, 34, 840, FALSE),
('IndiGo', '6E500', 'VT-IGA', 'GOI', 'BOM', '2026-10-01 13:00:00', NULL, NULL, NULL, 430, TRUE),
('Akasa Air', 'QP295', 'VT-QPA', 'BLR', 'DEL', '2026-10-01 13:45:00', '2026-10-01 14:31:00', 46, 32, 1740, FALSE),
('Akasa Air', 'QP100', 'VT-QPB', 'DEL', 'BOM', '2026-10-01 14:00:00', '2026-10-01 13:53:00', -7, -19, 1140, FALSE),
('IndiGo', '6E540', 'VT-IGB', 'BOM', 'BLR', '2026-10-01 14:45:00', '2026-10-01 14:47:00', 2, 13, 840, FALSE),
('Akasa Air', 'QP485', 'VT-QPC', 'GOI', 'BOM', '2026-10-01 15:15:00', '2026-10-01 15:24:00', 9, 13, 430, FALSE),
('IndiGo', '6E254', 'VT-IGC', 'DEL', 'HYD', '2026-10-01 15:30:00', '2026-10-01 16:29:00', 59, 51, 1260, FALSE),
('Air India', 'AI703', 'VT-AIA', 'GOI', 'BOM', '2026-10-01 16:00:00', '2026-10-01 16:30:00', 30, 41, 430, FALSE),
('SpiceJet', 'SG218', 'VT-SGA', 'BOM', 'DEL', '2026-10-01 16:15:00', '2026-10-01 17:09:00', 54, 42, 1140, FALSE),
('Air India', 'AI679', 'VT-AIB', 'HYD', 'DEL', '2026-10-01 17:15:00', '2026-10-01 17:09:00', -6, -2, 1260, FALSE),
('SpiceJet', 'SG450', 'VT-SGB', 'DEL', 'BLR', '2026-10-01 17:45:00', '2026-10-01 17:44:00', -1, 7, 1740, FALSE),
('Air India', 'AI991', 'VT-AIC', 'GOI', 'BOM', '2026-10-01 18:30:00', '2026-10-01 18:36:00', 6, 5, 430, FALSE),
('SpiceJet', 'SG470', 'VT-SGC', 'BOM', 'GOI', '2026-10-01 18:30:00', '2026-10-01 18:25:00', -5, -4, 430, FALSE),
('Akasa Air', 'QP901', 'VT-QPA', 'DEL', 'BLR', '2026-10-04 06:00:00', '2026-10-04 06:01:00', 1, -2, 1740, FALSE),
('IndiGo', '6E965', 'VT-IGA', 'GOI', 'BOM', '2026-10-04 06:15:00', '2026-10-04 06:14:00', -1, 6, 430, FALSE),
('Akasa Air', 'QP839', 'VT-QPB', 'BOM', 'GOI', '2026-10-04 07:15:00', '2026-10-04 07:18:00', 3, 13, 430, FALSE),
('IndiGo', '6E654', 'VT-IGB', 'BLR', 'BOM', '2026-10-04 07:30:00', '2026-10-04 07:25:00', -5, -3, 840, FALSE),
('IndiGo', '6E510', 'VT-IGC', 'HYD', 'BLR', '2026-10-04 08:30:00', '2026-10-04 08:45:00', 15, 26, 500, FALSE),
('Akasa Air', 'QP254', 'VT-QPC', 'BOM', 'GOI', '2026-10-04 08:45:00', '2026-10-04 08:37:00', -8, -23, 430, FALSE),
('Air India', 'AI365', 'VT-AIA', 'BOM', 'BLR', '2026-10-04 09:15:00', '2026-10-04 09:16:00', 1, 1, 840, FALSE),
('SpiceJet', 'SG661', 'VT-SGA', 'DEL', 'HYD', '2026-10-04 09:45:00', '2026-10-04 09:54:00', 9, -2, 1260, FALSE),
('Air India', 'AI182', 'VT-AIB', 'DEL', 'HYD', '2026-10-04 10:15:00', '2026-10-04 10:16:00', 1, -3, 1260, FALSE),
('SpiceJet', 'SG242', 'VT-SGB', 'BLR', 'HYD', '2026-10-04 10:15:00', NULL, NULL, NULL, 500, TRUE),
('Air India', 'AI724', 'VT-AIC', 'BOM', 'BLR', '2026-10-04 11:15:00', '2026-10-04 11:52:00', 37, 41, 840, FALSE),
('SpiceJet', 'SG613', 'VT-SGC', 'GOI', 'BOM', '2026-10-04 11:45:00', '2026-10-04 11:41:00', -4, -10, 430, FALSE),
('IndiGo', '6E857', 'VT-IGA', 'BOM', 'DEL', '2026-10-04 13:15:00', '2026-10-04 13:22:00', 7, -7, 1140, FALSE),
('Akasa Air', 'QP353', 'VT-QPA', 'BLR', 'BOM', '2026-10-04 13:15:00', '2026-10-04 14:05:00', 50, 51, 840, FALSE),
('IndiGo', '6E644', 'VT-IGB', 'BOM', 'GOI', '2026-10-04 14:30:00', '2026-10-04 15:12:00', 42, 31, 430, FALSE),
('Akasa Air', 'QP423', 'VT-QPB', 'GOI', 'BOM', '2026-10-04 14:30:00', '2026-10-04 15:12:00', 42, 41, 430, FALSE),
('Akasa Air', 'QP258', 'VT-QPC', 'GOI', 'BOM', '2026-10-04 15:00:00', '2026-10-04 14:56:00', -4, 5, 430, FALSE),
('IndiGo', '6E918', NULL, 'BLR', 'BOM', '2026-10-04 15:15:00', '2026-10-04 15:19:00', 4, 13, 840, FALSE),
('Air India', 'AI798', 'VT-AIA', 'BLR', 'HYD', '2026-10-04 16:15:00', '2026-10-04 16:24:00', 9, 4, 500, FALSE),
('SpiceJet', 'SG598', 'VT-SGA', 'HYD', 'BLR', '2026-10-04 16:30:00', '2026-10-04 16:24:00', -6, -9, 500, FALSE),
('SpiceJet', 'SG531', 'VT-SGB', 'BLR', 'BOM', '2026-10-04 17:15:00', '2026-10-04 17:58:00', 43, 38, 840, FALSE),
('Air India', 'AI890', 'VT-AIB', 'HYD', 'BLR', '2026-10-04 17:45:00', '2026-10-04 17:36:00', -9, -23, 500, FALSE),
('Air India', 'AI617', 'VT-AIC', 'BLR', 'BOM', '2026-10-04 18:00:00', '2026-10-04 17:50:00', -10, -6, 840, FALSE),
('SpiceJet', 'SG569', 'VT-SGC', 'BOM', 'GOI', '2026-10-04 18:15:00', '2026-10-04 18:28:00', 13, 15, 430, FALSE),
('Akasa Air', 'QP306', 'VT-QPA', 'BOM', 'DEL', '2026-10-07 06:00:00', '2026-10-07 05:53:00', -7, -17, 1140, FALSE),
('IndiGo', '6E165', 'VT-IGA', 'DEL', 'HYD', '2026-10-07 06:45:00', NULL, NULL, NULL, 1260, TRUE),
('IndiGo', '6E897', 'VT-IGB', 'GOI', 'BOM', '2026-10-07 07:00:00', '2026-10-07 06:53:00', -7, -21, 430, FALSE),
('Akasa Air', 'QP788', 'VT-QPB', 'BOM', 'DEL', '2026-10-07 07:30:00', '2026-10-07 07:59:00', 29, 30, 1140, FALSE),
('IndiGo', '6E252', 'VT-IGC', 'BOM', 'GOI', '2026-10-07 08:15:00', '2026-10-07 08:18:00', 3, 0, 430, FALSE),
('Akasa Air', 'QP850', 'VT-QPC', 'BOM', 'GOI', '2026-10-07 08:15:00', '2026-10-07 08:05:00', -10, -25, 430, FALSE),
('SpiceJet', 'SG606', 'VT-SGA', 'BLR', 'BOM', '2026-10-07 09:15:00', '2026-10-07 09:37:00', 22, 28, 840, FALSE),
('Air India', 'AI375', 'VT-AIA', 'HYD', 'DEL', '2026-10-07 09:45:00', '2026-10-07 10:45:00', 60, 47, 1260, FALSE),
('Air India', 'AI370', 'VT-AIB', 'BLR', 'BOM', '2026-10-07 10:00:00', '2026-10-07 09:58:00', -2, -15, 840, FALSE),
('SpiceJet', 'SG823', 'VT-SGB', 'BOM', 'DEL', '2026-10-07 10:45:00', '2026-10-07 10:41:00', -4, 7, 1140, FALSE),
('Air India', 'AI232', 'VT-AIC', 'BOM', 'GOI', '2026-10-07 11:00:00', NULL, NULL, NULL, 430, TRUE),
('SpiceJet', 'SG858', 'VT-SGC', 'GOI', 'BOM', '2026-10-07 11:15:00', '2026-10-07 11:06:00', -9, -4, 430, FALSE),
('Akasa Air', 'QP606', 'VT-QPA', 'DEL', 'HYD', '2026-10-07 13:15:00', '2026-10-07 13:30:00', 15, 23, 1260, FALSE),
('IndiGo', '6E618', 'VT-IGA', 'DEL', 'BLR', '2026-10-07 13:30:00', '2026-10-07 14:28:00', 58, 70, 1740, FALSE),
('Akasa Air', 'QP539', 'VT-QPB', 'DEL', 'BLR', '2026-10-07 14:15:00', '2026-10-07 14:40:00', 25, 30, 1740, FALSE),
('IndiGo', '6E375', 'VT-IGB', 'BOM', 'DEL', '2026-10-07 14:30:00', '2026-10-07 14:29:00', -1, -11, 1140, FALSE),
('Akasa Air', 'QP131', 'VT-QPC', 'GOI', 'BOM', '2026-10-07 15:15:00', '2026-10-07 15:23:00', 8, -5, 430, FALSE),
('IndiGo', '6E416', 'VT-IGC', 'GOI', 'BOM', '2026-10-07 15:45:00', '2026-10-07 15:45:00', 0, -14, 430, FALSE),
('SpiceJet', 'SG151', 'VT-SGA', 'BOM', 'BLR', '2026-10-07 16:00:00', '2026-10-07 16:40:00', 40, 42, 840, FALSE),
('Air India', 'AI614', 'VT-AIA', 'DEL', 'BLR', '2026-10-07 16:15:00', '2026-10-07 16:55:00', 40, 33, 1740, FALSE),
('SpiceJet', 'SG916', 'VT-SGB', 'DEL', 'HYD', '2026-10-07 17:00:00', '2026-10-07 16:57:00', -3, -4, 1260, FALSE),
('Air India', 'AI509', 'VT-AIB', 'BOM', 'BLR', '2026-10-07 17:15:00', '2026-10-07 17:05:00', -10, -21, 840, FALSE),
('Air India', 'AI641', 'VT-AIC', 'BOM', 'GOI', '2026-10-07 18:00:00', NULL, NULL, NULL, 430, TRUE),
('SpiceJet', 'SG863', NULL, 'BOM', 'DEL', '2026-10-07 18:00:00', '2026-10-07 18:21:00', 21, 8, 1140, FALSE),
('IndiGo', '6E857', 'VT-IGA', 'BLR', 'DEL', '2026-10-10 06:45:00', '2026-10-10 06:43:00', -2, -10, 1740, FALSE),
('Akasa Air', 'QP865', 'VT-QPA', 'HYD', 'DEL', '2026-10-10 06:45:00', '2026-10-10 06:41:00', -4, -15, 1260, FALSE),
('Akasa Air', 'QP473', 'VT-QPB', 'BLR', 'DEL', '2026-10-10 07:30:00', '2026-10-10 07:40:00', 10, 17, 1740, FALSE),
('IndiGo', '6E147', 'VT-IGB', 'DEL', 'BLR', '2026-10-10 07:45:00', '2026-10-10 07:37:00', -8, 1, 1740, FALSE),
('IndiGo', '6E681', 'VT-IGC', 'BOM', 'BLR', '2026-10-10 08:15:00', '2026-10-10 08:15:00', 0, 4, 840, FALSE),
('Akasa Air', 'QP603', 'VT-QPC', 'BOM', 'GOI', '2026-10-10 08:15:00', '2026-10-10 08:20:00', 5, -10, 430, FALSE),
('Air India', 'AI322', 'VT-AIA', 'BLR', 'HYD', '2026-10-10 09:15:00', '2026-10-10 09:20:00', 5, 12, 500, FALSE),
('SpiceJet', 'SG223', 'VT-SGA', 'BLR', 'DEL', '2026-10-10 09:45:00', '2026-10-10 10:27:00', 42, 37, 1740, FALSE),
('SpiceJet', 'SG112', 'VT-SGB', 'HYD', 'BLR', '2026-10-10 10:30:00', '2026-10-10 10:30:00', 0, 7, 500, FALSE),
('Air India', 'AI221', 'VT-AIB', 'BLR', 'DEL', '2026-10-10 10:45:00', '2026-10-10 11:30:00', 45, 54, 1740, FALSE),
('Air India', 'AI939', 'VT-AIC', 'BOM', 'GOI', '2026-10-10 11:15:00', '2026-10-10 11:32:00', 17, 4, 430, FALSE),
('SpiceJet', 'SG469', 'VT-SGC', 'DEL', 'BLR', '2026-10-10 11:30:00', '2026-10-10 14:22:00', 172, 159, 1740, FALSE),
('Akasa Air', 'QP440', 'VT-QPA', 'DEL', 'BOM', '2026-10-10 13:15:00', '2026-10-10 13:30:00', 15, 14, 1140, FALSE),
('IndiGo', '6E252', 'VT-IGA', 'DEL', 'BLR', '2026-10-10 13:45:00', '2026-10-10 13:43:00', -2, 3, 1740, FALSE),
('IndiGo', '6E538', 'VT-IGB', 'BLR', 'DEL', '2026-10-10 14:15:00', '2026-10-10 14:15:00', 0, 10, 1740, FALSE),
('Akasa Air', 'QP669', 'VT-QPB', 'DEL', 'BLR', '2026-10-10 14:45:00', '2026-10-10 14:41:00', -4, -9, 1740, FALSE),
('IndiGo', '6E849', 'VT-IGC', 'BLR', 'BOM', '2026-10-10 15:00:00', '2026-10-10 15:07:00', 7, -7, 840, FALSE),
('Akasa Air', 'QP991', 'VT-QPC', 'GOI', 'BOM', '2026-10-10 15:00:00', '2026-10-10 14:58:00', -2, 6, 430, FALSE),
('Air India', 'AI150', 'VT-AIA', 'HYD', 'DEL', '2026-10-10 16:45:00', '2026-10-10 16:39:00', -6, -6, 1260, FALSE),
('SpiceJet', 'SG870', 'VT-SGA', 'DEL', 'BLR', '2026-10-10 16:45:00', '2026-10-10 16:51:00', 6, 1, 1740, FALSE),
('SpiceJet', 'SG744', 'VT-SGB', 'BLR', 'DEL', '2026-10-10 17:00:00', '2026-10-10 17:24:00', 24, 25, 1740, FALSE),
('Air India', 'AI856', 'VT-AIB', 'DEL', 'BOM', '2026-10-10 17:15:00', '2026-10-10 17:15:00', 0, 8, 1140, FALSE),
('SpiceJet', 'SG419', 'VT-SGC', 'BLR', 'HYD', '2026-10-10 18:15:00', '2026-10-10 18:55:00', 40, 38, 500, FALSE),
('Air India', 'AI271', 'VT-AIC', 'GOI', 'BOM', '2026-10-10 18:30:00', '2026-10-10 19:16:00', 46, 34, 430, FALSE),
('IndiGo', '6E174', 'VT-IGA', 'BLR', 'HYD', '2026-10-13 06:00:00', NULL, NULL, NULL, 500, TRUE),
('IndiGo', '6E258', 'VT-IGB', 'DEL', 'HYD', '2026-10-13 07:45:00', '2026-10-13 07:49:00', 4, -4, 1260, FALSE),
('IndiGo', '6E664', 'VT-IGC', 'BOM', 'DEL', '2026-10-13 08:15:00', '2026-10-13 09:15:00', 60, 47, 1140, FALSE),
('Air India', 'AI832', 'VT-AIA', 'DEL', 'BOM', '2026-10-13 09:00:00', '2026-10-13 08:57:00', -3, 2, 1140, FALSE);
#1. Count,avg,max,filter,having
#Count airline sub query you want airlines count,delay,max and cancellations
#thats why after select you arent writting ,other columns sub query
SELECT airline,
COUNT(*) AS Total_flights,ROUND(AVG(dep_delay_min),2) AS Avgdelay,
MAX(dep_delay_min) AS WORSTDELAY,
SUM(CASE
WHEN cancelled=TRUE THEN 1 ELSE 0
END) AS CANCELLATIONS
FROM flights
GROUP BY airline
HAVING COUNT(*)>22
ORDER BY Avgdelay DESC;
#this will count only airline having more than 22 flights
#tota 100 flights with indigo 27,airindia 25,spicejet 24,akasa air 24
#but if you want total calculations of all flights select count (*)
SELECT COUNT(*) AS TOTALFLIGHTCOMBINED
FROM flights;
#show all the table
SELECT * 
FROM flights;
#Show only airline,flightid,origin,destination
SELECT airline,flightid,origin,destination
FROM flights;
#Find all flights departing from delhi
SELECT*
FROM flights
WHERE origin='DEL';
#find all cancelled flights
SELECT *
FROM flights
WHERE cancelled='YES';
#find flights with departure delay of more than 30 minutes
SELECT *
FROM flights
WHERE dep_delay_min>30;
#show 5 flights with longest departure delays leaving out missing values
SELECT *
FROM flights
WHERE dep_delay_min IS NOT NULL
ORDER BY dep_delay_min DESC
LIMIT 5;
#List each airline name once
SELECT DISTINCT airline #distinct uses to count only once for airline
FROM flights;
#count total number of flights
SELECT COUNT(*) AS TOTALFLIGHTS #total number of flights not airline else
FROM flights;
#count flights of each airline
SELECT airline, COUNT(*) AS TOTALAIRLINEwiseflight
FROM flights
GROUP BY airline;
#find avg departure delay for airline
SELECT airline,AVG (dep_delay_min)AS AVGAIRLINEDEP_DELAYMIN
#SELECT airline,ROUND(AVG(dep_delay_min),2)AS AVGDEPDELAYMIN
#Round is used to round a number of decimal places
#2 means keep 2 digits after decimal point like 15.66666 will be
#15.67 18.38642 will be 18.39
FROM flights
GROUP BY airline;
#find Flights where tail number is missing
SELECT *
FROM flights
WHERE tail_num IS NULL;






