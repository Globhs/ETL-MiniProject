## Runbook
This project fetches air quality and meteorology data from OpenMeteo and cleans existing traffic data. This is done for three different cities (Paris, Zurich, and Helsinki).
The data is joined to create a gold quality fact table that is read into SQL. In SQL, a data warehouse containing Dim_Date, Dim_Location, 
and Fact_report is created. Finally, an additional date table is created in Power BI for the final report. After the final step, 
you should have a data warehouse containing traffic, air quality, and meteorology data that can be used in Power BI to create reports.

### Run steps
1. Download the project including file structure.
2. Bronze and silver traffic data
    1. Download the raw data from **data/source/README.md** and insert into data/source.
    2. Run **python_scripts/city_traffic.ipynb** for each city
3. Run **python_scripts/air_quality_API.ipynb**
4. Run **python_scripts/meteorology_API.ipynb**
5. Run **python_scripts/gold_script.ipynb**
6. Run **SQL_traffic_script.ipynb** (remember to change *server = r"localhost\SQL2"* to your SSMS SQL server)
7. In SSMS, run
   1. **SQL_scripts/Table_creations.sql**
   2. **SQL_scripts/Table_load.sql**
8. In PowerBI:
   1. Connect to your SQL server and select **ETL_Miniproject** and the tables **dw Dim_Date**, **dw Dim_Location**, and **dw Fact_report**
    2. Create a new table with *Calendar = CALENDAR(DATE(2021, 7, 15), DATE(2023, 12,31))* and make it into a date table
    3. Connect it to **Dim_Date/CalendarDate** with *:1 cardinality 
