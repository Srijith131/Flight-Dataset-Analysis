import pandas as pd
import matplotlib.pyplot as plt
import numpy as np
import seaborn as sns
file=r"C:\Users\Srikant Nair\Downloads\Airport_Flight_Delay_Dataset.xlsx"
flight=pd.read_excel(file,sheet_name="Flights")
Weather=pd.read_excel(file,sheet_name="Weather")
Airports=pd.read_excel(file,sheet_name="Airports")
print(flight.shape)
print(flight.info()) #Non null count,data type
print(flight.head())
print(flight.describe()) #count,min,std
print(flight.dtypes)
print("Missing values",flight.isnull().sum().sort_values(ascending=False).head(10))#10 most
#10 most missing values will be highlighted to check most missing 10 columns
print("Overall missing:",flight.isnull().sum()) #to check all columns
print("Duplicateflight ID",flight["Flight_ID"].duplicated().sum()) #whenever ID is there
#always check duplicates for ids bcuz id number shouldnt be repeated
print("Overall Duplicates",flight.duplicated().sum())
#split into operated vs cancelled flights in cancelled column there are yes & No
#so we are splitting that one column into 2 conditions and counting how many cancelled
#.copy()
operated=flight[flight["Cancelled"]=="No"].copy() #copy allows you to not touch original data
cancelled=flight[flight["Cancelled"]=="Yes"].copy()
print("Operated:",len(operated))
print("Cancelled:",len(cancelled))
#clean two columns cancellation reason has lot of missing values(empty)for the one not
#cancelled so fill some with not cancelled and primary delay cause has weather,none,atc
#and 10595 missing values so that means delay cause empty logically flight is not delayed
#so fill thos empty with not delayed to clean data but you rather right not recorded reason

flight["Cancellation_Reason"]=flight["Cancellation_Reason"].fillna("Not Cancelled")
#it will fill empty values with not cancelled
flight["Primary_Delay_Cause"]=flight["Primary_Delay_Cause"].fillna("Not Recorded reason")
print("New missing values:",flight["Cancellation_Reason"].isnull().sum())
print("New missing val",flight["Primary_Delay_Cause"].isnull().sum())
#Recheck whether youre cleaned column has worked
print(flight.isnull().sum()) #notice changes in 2 columns primary delay cause & can reason
#fill by group average taxi out per airport but taxi out per min is for aircraft 
#moving into runway from its parking position using transform.median means it seperates
#all origin wise flight together like bombay,hyderabad,bangalaroe all are seperated and
#bombay all each together,hyd,bangalore in groups as per that taxi out(parking to runway)
#for each is filled by using median calculation
#for missing we use available bombay flight times
#also remember there are flights which have cancelled so you cannot blindly fill it withmedian
#so make code accordingly
#flight["Taxi_Outmin"]=flight["Taxi_Outmin"].fillna(flight.groupby("Origin")["Taxi_outmin"]
#.transform(("median")) this is right but not for cancelled flight
airportmedian=flight[flight["Cancelled"]=="No"].groupby("Origin")["Taxi_Out_Min"].transform("median")
missingtaxioutforoperatingflightcity=((flight["Cancelled"]=="No")&(flight["Taxi_Out_Min"].isnull()))
print(flight["Taxi_Out_Min"].isnull().sum()) #checking if cleaning made any changes
#check missing values for operated flights
print(flight.loc[flight["Cancelled"]=="No","Taxi_Out_Min"].isnull().sum()) #
#Here we are checking using loc that flight.location of cancelled is No and taxi outmin
# null values for that, should be zero
#check missing values for cancelled flight
print(flight.loc[flight["Cancelled"]=="Yes","Taxi_Out_Min"].isnull().sum())
#missing values belong to cancelled flight no need to clean that data
#check number of flights arrival delayed by minutes using histogram
sns.histplot(data=flight,x="Arr_Delay_Min",bins=30)
plt.title("Arrival Delay Distribution")
plt.xlabel("Arrival Delay(Minutes)")
plt.ylabel("Number of flights")
plt.show()
#it shows max flights were on time or had minimum delay as per graph few before 0 minutes
#means they arrived before time some where late after 150-200 ,300 minutes
#Now check departure delay by airline
sns.barplot(data=flight,x="Airline",y="Dep_Delay_Min")
plt.title(" Departure Delay by Airline")
plt.xlabel("Airline")
plt.ylabel("Dept delay by minute")
plt.xticks(rotation=45) #45% easier to read
plt.show()
#this bar shows Spiceject have highest average delay indigo has lowest however
#all are realtively in similar range so there isnt much of difference between all airlines
#Now check number of flights by airlineccount
sns.countplot(data=flight,x="Airline")
plt.title("Flights by Airline")
plt.xticks(rotation=45)
plt.xlabel("airline")
plt.ylabel("Number of flights")
plt.show()
# this graph shows Indigo has most flights & spicejet has least number of flights
#now use countplot to check cancelled vs operating flight in each airline
sns.countplot(data=flight,x="Airline",hue="Cancelled") #hue=colour segreation
plt.title("Operated vs Cancelled Flights")
plt.xlabel("Airline")
plt.ylabel("Number of flights")
plt.xticks(rotation=45)
plt.show()
#indigo has highest operating as well as cancelled flight

#Now check difference between schedule departure vs delay in departure
sns.lineplot(data=flight,x="Sched_Dep_Hour",y="Dep_Delay_Min")
plt.title("Departure Delay by hour")
plt.xticks(rotation=45)
plt.show()
#Based on analysis departure delays generally increases during later hours of day.flight 
#scheduled around 9 to 11pm show higher avg delays.Airline should investigate possible reasons
#such as accumulated operational delays,aircraft turnaround time & airport congestion
#Now check departure delay by weather
sns.barplot(data=flight,x="Origin_Weather",y="Dep_Delay_Min")
plt.title("Weather vs Departure Delay")
plt.xticks(rotation=45)
plt.show()
# because of thunderstorm has max departure
print(flight.dtypes)
#outliers,date format monthly flight,cancellation percentage
#avg dep delay by origin will identify destination with higher delay
flight.to_excel("Cleaned flight sheet_file.xlsx",index=False)
print("Excel file Cleaned Successfully")
import os
print(os.getcwd())
#C:\Users\Srikant Nair\Videos\Project
flight.to_excel(
    r"C:\Users\Srikant Nair\Videos\Project\Cleanedfile.xlsx",
    index=False
)

print("File saved on Desktop!")