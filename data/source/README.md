# Source data

Place original input files for the pipelines in this directory.

## Paris traffic

Download the 2021, 2022 and 2023 ZIP archives from [Paris Data](https://opendata.paris.fr/explore/dataset/comptages-routiers-permanents-historique/). Keep their original names: `opendata_txt_2021.zip`, `opendata_txt_2022.zip` and `opendata_txt_2023.zip`. If they are already in your Downloads folder, the notebook copies each archive here the first time it runs.

The Paris archives and optional full raw export are kept locally because of their size.

## Helsinki traffic
Helsinki traffic data is available from 2010 onwards from [Helsinki Region Infoshare](hri.fi/data/en_GB/dataset/liikennemaarat-helsingissa/resource/a652b375-548a-4ebe-a396-18500595244f?inner_span=True). The dataset is an estimation of average traffic volumes and does not represent a particular date each year. In this project, the data was cast to loop and cover the span from 15.7.2021 to 31.12.2023. Detailed explanations of the data are available in the metadata API and in [ETL-MiniProject/python_scripts/helsinki_traffic.ipynb](https://github.com/Globhs/ETL-MiniProject/blob/main/python_scripts/helsinki_traffic.ipynb).
