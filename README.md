# Tunisia Air Traffic Monitor ✈️📊

A **Power BI** data project on Tunisian air traffic: how it fell and recovered around **COVID-19 (2015–2024)**, and how traffic is spread over the year at OACA airports (2022–2024).

The project covers the whole data pipeline: collecting figures from public sources, cleaning them, checking data quality, defining KPIs and building a 10-page dashboard.

![Overview page](images/overview.png)

## Key results

| Indicator | Value | Status |
|---|---|---|
| Flights 2024 vs 2019 | **+6.5%** (98,894 vs 92,837) | 🟢 |
| Passengers 2024 vs 2019 | **+6.1%** (12.54 M vs 11.82 M) | 🟢 |
| Drop in flights 2020 vs 2019 | **−64.0%** | — |
| OACA passenger growth 2022–2024 | Q1 +44.3%, Q2+Q3 +34.6%, Q4 +23.3% | 🟢 |
| Tunis-Carthage share of passengers 2024 | 57.7% | 🟠 |
| Capacity used 2024 (Enfidha) | 18.4% | 🔴 |
| Seasonality ratio 2024 (OACA airports) | 1.60 | 🟠 |
| Data quality: checks passed | 99.1% (116 checks) | 🟢 |

## What I did

- **Collected** the figures from 35 public web pages (INS, OACA, TAV Tunisie press releases, Eurostat via DBnomics), keeping the raw data exactly as published.
- **Cleaned** them with Power Query: 266 printed press figures reduced to 161 clean ones, 22 errors found and corrected, conflicts between sources resolved.
- **Checked data quality** with the DQOps method: 116 checks over 7 dimensions, with an issue log and a load log.
- **Defined 28 indicators** (KPI, KRI, RI, PI) with formulas and green / amber / red thresholds, written as **DAX measures**.
- **Built a 10-page Power BI dashboard** with navigation, plus an Excel version for readers without Power BI.

| Part 1 – Annual 2015–2024 | Part 2 – Quarters 2022–2024 |
|---|---|
| ![Part 1](images/part1-annual.png) | ![Part 2](images/part2-quarters.png) |

![Data quality page](images/data-quality.png)

## Repository contents

```
1_Raw_Data/                   raw figures exactly as each website printed them
2_Clean_Dataset/              clean tables, data quality workbook, documentation (KPI compendium, data dictionary)
  CSV_for_PowerBI/            the 21 tables as CSV (English and French formats), relationships and DAX measures
3_Reports/                    context & KPIs report, data cleaning report, dashboard pages (PDF)
4_PowerBI_Dashboard/          the Power BI dashboard (.pbix) and the Power BI project (.pbip)
5_Excel_copy_without_PowerBI/ the same KPIs and charts in Excel
scripts/get_opensky.sh        downloads the OpenSky Network flight lists 2019–2022 (≈ 8 GB)
```

## Open the dashboard

1. Open `4_PowerBI_Dashboard/Tunisia Air Traffic Monitor.pbix` in **Power BI Desktop** (Windows).
2. To refresh from the raw data, set the `RawDataFolder` parameter to the full path of the `1_Raw_Data` folder (Home › Transform data › Edit parameters), then click **Refresh**.
3. No Power BI? See `3_Reports/Tunisia_Air_Traffic_Monitor_Dashboard_pages.pdf` or the Excel copy.

## Tools

Power BI · Power Query · DAX · Excel · Bash

## Data sources

INS (Institut National de la Statistique), OACA, TAV Tunisie press releases (relayed by Tunisian media), Eurostat via DBnomics, and OpenSky Network. Every clean figure links to the page it came from (`Dim_Source` table).

---
Made by **Fares Ghazali**, Big Data student at EPI Sousse.
