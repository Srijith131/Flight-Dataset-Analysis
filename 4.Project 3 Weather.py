import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
file=r"C:\Users\Srikant Nair\Downloads\Airport_Flight_Delay_Dataset.xlsx"
weather=pd.read_excel(file,sheet_name="Weather")
print(weather.head())
print(weather.shape)
print(weather.info())
print(weather.describe())
print(weather.dtypes)
print("Missing values:",weather.isnull().sum())
print("Duplicates:",weather.duplicated().sum())
print("duplicate",weather["Airport"].duplicated().sum())
print(repr(weather["Airport"].iloc[0])) #checking spaces
for value in weather["Airport"].head(10): #check spaces in first 10 rows
      print(repr(value))
print(repr(weather["Weather_Condition"].iloc[0]))
for b in weather["Weather_Condition"].head(10):
       print(repr(b))
#no spacing issue so we can just proceed with charts
#temperature trend over time using line chart date in airport
sns.lineplot(data=weather,x="Date",y="Avg_Temp_C",hue="Airport",marker="o")
plt.title("Airport wise tempearature trend over time")
plt.xlabel("Date")
plt.ylabel("Average Temperature")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()
#this is crowded data so we can extracr date and convert into months
weather["Month"]=weather["Date"].dt.to_period("M")
monthlytemp=weather.groupby("Month")["Avg_Temp_C"].mean()
monthlytemp.plot(marker="o")
plt.title("Monthly Average Temperature Trend")
plt.xlabel("Month")
plt.ylabel("Average Temperature (C)")
plt.tight_layout()
plt.xticks(rotation=45)
plt.show()
# Rainfall by Airport
sns.barplot(data=weather,x="Airport",y="Rainfall_mm") #sns barplot  always calculates avg
plt.xticks(rotation=45)
plt.title("Average Rainfall across Airports")
plt.tight_layout()
plt.show()
#Bombay Has highest average Rainfall among other airports,delhi has lowest
#Weather condition distribution
weathercount=weather["Weather_Condition"].value_counts() #it counts all possible output
plt.pie(weathercount,labels=weathercount.index,autopct="%1.1f%%",colors=sns.color_palette("pastel"),
        wedgeprops={"width":0.4})
plt.title("Weather Condition Distribution")
plt.show()
#after analyzing mostly weather conditions had clear weather at 61.4% and second is slight rain around 11%
#rest are in 6-9% zones and least one is fog
#Temperature vs humidity
sns.scatterplot(data=weather,x="Avg_Temp_C",y="Humidity_Pct",hue="Airport")
plt.title("Temperature vs humidity by Airport")
plt.xlabel("Average Temperature")
plt.ylabel("Humidity(%)")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()
#Windspeed by airport
sns.barplot(data=weather,x="Max_Wind_kts",y="Airport")
plt.title("Airport wise Max wind")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()
#cochin(cok) recrods highest max wind speed & dxb(dubai) records least max wind speed
#Weather Cor-relation Heatmap
#Select all numerical columns in Weather sheet
weathernum=weather[["Avg_Temp_C","Rainfall_mm","Min_Visibility_km","Max_Wind_kts","Humidity_Pct"]]
#print(weathernum)
#Create cor-relation Map
sns.heatmap(weathernum.corr(),annot=True,cmap="coolwarm")
plt.title("Weather Correlation Heatmap")
plt.show()
#Visibility Distribution airport wise
sns.boxplot(data=weather,x="Airport",y="Min_Visibility_km")
plt.title("Airport wise Visibility Data")
plt.tight_layout()
plt.show()
weather.to_excel("weather cleaned_file.xlsx",index=False)
print("Weather sheet cleaned successfully")
import os
print(os.getcwd())
print(os.path.exists("weather cleaned_file.xlsx"))
print(os.path.abspath("weather cleaned_file.xlsx"))
weather.to_excel("weather cleaned_file.xlsx",index=False)
print("File save on Desktop")