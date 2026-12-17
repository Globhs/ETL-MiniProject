# ETL MiniProject

Traffic, air quality and weather for Paris, Zürich and Helsinki. Raw files go in `data/source/`, source extracts in `data/bronze/`, city-level datasets in `data/silver/`, and the combined city-hour table in `data/gold/fact.parquet`.

## Run the project

1. **Set up Python.** Select your project environment as the Jupyter kernel. Run the notebooks with `python_scripts/` as the working directory. Install the dependencies in that environment:

   ```bash
   python -m pip install pandas pyarrow ipykernel "zipfile64==0.1.0"
   python -m pip install openmeteo-requests requests-cache retry-requests great-expectations sqlalchemy pyodbc
   ```

2. **Download the traffic files.** Use the [download links in the source guide](data/source/README.md) and save the files in `data/source/`.

   | City | Files |
   | --- | --- |
   | Paris | `opendata_txt_2021.zip`, `opendata_txt_2022.zip`, `opendata_txt_2023.zip` |
   | Helsinki | [`hki_liikennemaarat.csv`](https://www.hel.fi/static/avoindata/kymp/hki_liikennemaarat.csv) |
   | Zürich | `sid_dav_verkehrszaehlung_miv_od2031_YYYY.csv` for 2021, 2022 and 2023 |

3. **Build the traffic files.** Run [`paris_traffic.ipynb`](python_scripts/paris_traffic.ipynb), [`helsinki_traffic.ipynb`](python_scripts/helsinki_traffic.ipynb) and [`zurich_traffic.ipynb`](python_scripts/zurich_traffic.ipynb).

4. **Fetch air quality and weather.** Run [`air_quality_API.ipynb`](python_scripts/air_quality_API.ipynb) and [`meteorology_API.ipynb`](python_scripts/meteorology_API.ipynb). They download the data from Open-Meteo and save one `*_aq.parquet` and one `*_meteo.parquet` per city in `data/silver/`.

5. **Build Gold.** Run [`gold_script.ipynb`](python_scripts/gold_script.ipynb) after steps 3 and 4. It joins the data by city and UTC hour and saves `data/gold/fact.parquet`. Expect **64,794 rows**, or **21,598 per city**, with zero duplicate city-hours.

6. **Create and load the SQL warehouse.** Have a SQL Server instance running with Microsoft ODBC Driver 17 or 18 installed. Run these in order:

   1. [`Table_creations.sql`](SQL_scripts/Table_creations.sql) creates the warehouse in `ETL_Miniproject`. Run it for the first setup or an intentional full rebuild. Its active `DROP TABLE` statements clear the reporting tables.
   2. [`SQL_traffic_script.ipynb`](python_scripts/SQL_traffic_script.ipynb) loads Gold into `db.fact`. Set the notebook's SQL Server instance to your own before running it.
   3. [`Table_load.sql`](SQL_scripts/Table_load.sql) loads `dw.Dim_Date`, `dw.Dim_Location` and `dw.Fact_report`.

7. **Open Power BI.** Connect to `ETL_Miniproject` and use the three `dw` tables. Link `Dim_Date[date_id]` and `Dim_Location[location_id]` to the corresponding keys in `Fact_report` with one-to-many relationships. For an existing report, refresh the model after reloading SQL.

For later updates, rebuild the affected Silver files and Gold, then rerun the SQL staging notebook. The fact load adds missing city-hours. To replace values for existing city-hours, update those rows or do a full rebuild before refreshing Power BI.
