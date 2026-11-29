CREATE DATABASE weatherrrrrrrrrrrrrrrrrrrr;
USE weatherrrrrrrrrrrrrrrrrrrr;
 CREATE TABLE weather (
    Date DATE,
    Airport VARCHAR(10),
    Weather_Condition VARCHAR(20),
    Avg_Temp_C FLOAT,
    Rainfall_mm FLOAT,
    Min_Visibility_km FLOAT,
    Humidity_Pct FLOAT
);
 INSERT INTO weather VALUES
('2026-01-01','DEL','Sunny',28,0,10,45),
('2026-01-02','BOM','Rainy',29,15,4,85),
('2026-01-03','BLR','Cloudy',24,5,8,65),
('2026-01-04','DEL','Rainy',32,25,3,90),
('2026-01-05','BOM','Sunny',34,0,10,40),
('2026-01-06','BLR','Rainy',22,30,2,95),
('2026-01-07','DEL','Cloudy',27,8,6,70),
('2026-01-08','BOM','Cloudy',31,3,7,60),
('2026-01-09','BLR','Sunny',26,0,12,50),
('2026-01-10','DEL','Sunny',35,2,9,35),
('2026-01-11','BOM','Rainy',28,40,1,98),
('2026-01-12','BLR','Cloudy',25,12,5,75),
('2026-01-13','DEL','Rainy',NULL,18,4,88),
('2026-01-14','BOM','Sunny',33,0,11,42),
('2026-01-15','BLR','Rainy',23,22,3,92);
#DISPLAY ALL RECORDS
SELECT *
FROM weather;
#FIND record from delhi airport
SELECT *
FROM weather
WHERE Airport="DEL";
#find all records where weather condition is rainy
SELECT *
FROM weather
WHERE Weather_Condition="Rainy";
#Find day wehn avg temp was above 30c
SELECT *
FROM weather
WHERE Avg_Temp_C>30;
#Find records where visibility is less than 5km
SELECT *
FROM weather
WHERE Min_Visibility_km<5;
#find all sunny weather records from bom airport
SELECT *
FROM weather
WHERE Weather_Condition="Sunny" AND Airport="BOM";
#Display records sorted by temperature from lowest to highest
SELECT*
FROM weather
ORDER BY AVG_temp_C ASC;
#FIND records where temperature is between 25 c and 35c
SELECT*
FROM weather
WHERE Avg_Temp_C BETWEEN 25 AND 35;
#Find records where weather condition is either rainy or cloudy
SELECT *
FROM weather
WHERE Weather_Condition="Rainy" OR Weather_Condition="Cloudy";
#Display 5 records with highest rainfall
SELECT*
FROM weather
ORDER BY Rainfall_mm DESC
LIMIT 5;
#Display records sorted by temperature from lowest to highest
SELECT*
FROM weather
ORDER BY AVG_Temp_C ASC;
#FIND 3 recrods with lowest visibility
SELECT*
FROM weather
ORDER BY Min_Visibility_km ASC
LIMIT 3;
#Display record in Descending order of humidity
SELECT*
FROM weather
ORDER BY Humidity_Pct DESC;
#display all unique airport names
SELECT DISTINCT Airport
FROM weather;
#Count total number of weather records
SELECT COUNT(*) AS Weathersheetcount
FROM weather;
#count total records for each airport
SELECT Airport ,COUNT(*) AS totalrecairportwise
FROM weather
GROUP BY Airport;
# find avg temp across each airport
SELECT Airport,ROUND(AVG(Avg_Temp_C),2) AS Avgtempairportwise
FROM weather
GROUP BY Airport;
#find max rainfall recroded
SELECT MAX(Rainfall_mm) AS MAXRAINFALL
FROM weather;
#find minimum temperature recorded
SELECT MIN(AVG_Temp_C) AS Mintemp
FROM weather;
#Calculate avg humidity across airport
SELECT Airport,ROUND(AVG(Humidity_Pct),2) AS Averagehumidityairportwise
FROM weather
GROUP BY Airport;
#count how many times each weather  condition occured
SELECT Weather_Condition,COUNT(*) AS Countweatherconditon
FROM weather
GROUP BY Weather_Condition;
#Display airport whose avg temp is greater than 25c
SELECT Airport,ROUND(AVG(Avg_Temp_C),2) AS AVERAGETEMP
FROM weather
GROUP BY Airport
HAVING AVERAGETEMP>25;
#classify temp as hot,moderate or cold
#Above or equal to 30=Hot,25-29.99=moderate,below 25=cold
#USE CASE
SELECT Date,Airport,Avg_Temp_C,
CASE WHEN Avg_Temp_C>=30 THEN "HOT"
WHEN Avg_Temp_C>=25 THEN "Moderate"
WHEN Avg_Temp_C<25 THEN "Cold"
ELSE "Unknown"
END AS Temperature_Category
FROM weather;
#Classify Rainfall  30 or more=Heavy rain,10-29.99=moderate
#below 10 light rain
SELECT Date,Airport,Rainfall_mm,
CASE WHEN Rainfall_mm>=30 THEN "HEAVY RAIN"
WHEN Rainfall_mm>=10 THEN "MODERATE "
WHEN Rainfall_mm<10 THEN "LIGHT RAIN"
ELSE "unknown"
END AS RAINFALL_CATEGORY
FROM weather;
#Classify Humidity 80 or more high,50-79.99=moderate,below 50 low
SELECT Date,Airport,Humidity_Pct,
CASE WHEN Humidity_Pct>=80 THEN "HIGH HUMIDITY"
WHEN Humidity_Pct>=50 THEN "MODERATE HUMIDITY"
WHEN Humidity_Pct<50 THEN "LOW HUMIDITIY"
END AS HUMIDITY_CATEGORY
FROM weather;
#Classify visibility below 3km poor,3-7km=moderate,above7=good
SELECT Date,Airport,Min_Visibility_km,
CASE WHEN Min_Visibility_km>=7 THEN "GOOD VISIBILITY"
WHEN Min_Visibility_km>=3 THEN "MODERATE VISIBILITY"
WHEN Min_Visibility_km<3 THEN "POOR VISIBILITY"
END AS VISIBILITY_CATEGORY
FROM weather;
#Display weather alert if rainfall is above 10mm and visiblity is below5
#otherwise display normal
SELECT Date,Airport,Rainfall_mm,Min_Visibility_km,
CASE WHEN Rainfall_mm>10 AND Min_Visibility_km<5 THEN "WEATHER ALERT"
ELSE"NORMAL"
END AS WEATHER_ALERT
FROM weather;
#Categorize rainfall into three levels and count number of days 
#in each category
SELECT 
CASE WHEN Rainfall_mm>=30 THEN "HEAVY RAIN"
WHEN Rainfall_mm>=10 THEN "MODERATE "
WHEN Rainfall_mm<10 THEN "LIGHT RAIN"
END AS RAINFALL_CATEGORY,
COUNT(*) AS TOTAL_DAYS
FROM weather
GROUP BY RAINFALL_CATEGORY;
#Display high risk if humidity is above 80% or visibility is below 3km
SELECT Airport,Humidity_Pct,Min_Visibility_km,
CASE WHEN Humidity_Pct>80 OR Min_Visibility_km<3 THEN "HIGH RISK"
END AS RISK_STATUS
FROM weather;
#create a column airport category:del=north india,bom=west india,
#blr=south india
SELECT Airport,
CASE WHEN Airport="BOM" THEN "WEST INDIA"
WHEN Airport="DEL" THEN "NORTH INDIA"
WHEN Airport="BLR" THEN "SOUTH INDIA"
END AS AIRPORT_CATEGORY
FROM weather;
#Create column travel condition rainy weather with visibility below 5km
#Not recommended otherwise="Suitable"
SELECT Airport,Weather_Condition,Min_Visibility_km,
CASE WHEN Weather_Condition="Rainy" AND Min_Visibility_km<5 THEN "NOT RECOMMENDED"
ELSE "SUITABLE"
END AS TRAVEL_CONDITION
FROM weather;
#RANK,DENSE,ROW NUMBER
#rank airport based on their avg temp
SELECT Airport,
AVG(Avg_Temp_C) AS AVG_TEMP,
DENSE_RANK() OVER(ORDER BY AVG(AVG_Temp_C) DESC)
AS Temperature_Rank
FROM weather
GROUP BY Airport;
#row num:give each weather record a row number based on temperature
SELECT Airport,Avg_Temp_C,
ROW_NUMBER() OVER(ORDER BY Avg_Temp_C DESC) AS ROW_NUMTEMPWISE
FROM weather;
#Find rank of each weather record based on temperature
SELECT Airport,Date,Avg_Temp_C,
RANK() OVER(ORDER BY Avg_Temp_C DESC) AS RANKTEMP
FROM weather;


