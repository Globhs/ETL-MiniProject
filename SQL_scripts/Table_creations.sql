IF DB_ID(N'ETL_Miniproject') IS NULL
    EXEC(N'CREATE DATABASE ETL_Miniproject');
GO

USE ETL_Miniproject;
GO

IF SCHEMA_ID(N'dw') IS NULL 
    EXEC(N'CREATE SCHEMA dw;');

IF SCHEMA_ID(N'db') IS NULL 
    EXEC(N'CREATE SCHEMA db;');
GO

DROP TABLE IF EXISTS dw.Fact_report;
DROP TABLE IF EXISTS dw.Dim_Date;
DROP TABLE IF EXISTS dw.Dim_Location;
GO

CREATE TABLE dw.[Dim_Location]
(
 [location_id] int IDENTITY(1,1) NOT NULL ,
 [city]        varchar(50) NOT NULL ,
 [country]     varchar(50) NOT NULL ,

 CONSTRAINT [locationID] PRIMARY KEY CLUSTERED ([location_id] ASC)
);
GO

CREATE TABLE dw.[Dim_Date]
(
 [date_id]   int IDENTITY(1,1) NOT NULL ,
 [full_date] datetime NOT NULL ,
 [hours]     int NOT NULL ,
 [day]       int NOT NULL ,
 [week]      int NOT NULL ,
 [month]     int NOT NULL ,
 [year]      int NOT NULL ,

 CONSTRAINT [dateID] PRIMARY KEY CLUSTERED ([date_id] ASC)
);
GO

CREATE TABLE dw.Fact_report (
[fact_id]             int IDENTITY(1,1) NOT NULL ,
[date_id]             int NOT NULL ,
[location_id]         int NOT NULL ,
[PM_10]               float ,
[PM_2.5]              float ,
[SO2]                 float ,
[CO2]                 float ,
[NO2]                 float ,
[AQI]                 float ,
[temperature_2m] float,
[relative_humidity_2m] float,
[precipitation] float,
[wind_speed_10m] float,
[total_vehicle_count] int,
[avg_vehicle_count] float,
[median_vehicle_count] float,

 CONSTRAINT [factID] PRIMARY KEY CLUSTERED ([fact_id] ASC),
 CONSTRAINT [FK_date] FOREIGN KEY ([date_id])  REFERENCES dw.[Dim_Date]([date_id]),
 CONSTRAINT [FK_location] FOREIGN KEY ([location_id])  REFERENCES dw.[Dim_Location]([location_id])
);
GO
