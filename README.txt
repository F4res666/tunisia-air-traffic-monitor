TUNISIA AIR TRAFFIC MONITOR - final project
===========================================

How did Tunisian air traffic fall and recover around COVID-19 (2015-2024),
and how is the traffic spread over the year from 2022 to 2024?

  Part 1 - Annual, all Tunisia, full years 2015-2024 (before, during and after COVID-19)
  Part 2 - Quarters 2022-2024, OACA airports: Q1 = Jan-Mar, Q2+Q3 = Apr-Sep, Q4 = Oct-Dec


WHAT IS IN THIS FOLDER
----------------------

1_Raw_Data
  Tunisia_Air_Traffic_RAW_Data.xlsx
      The data as collected, before any cleaning: 5 sheets, every figure exactly as
      each website printed it (errors, duplicates and gaps included).
      Power BI reads this file (Get data > Excel workbook).

2_Clean_Dataset
  Part1_Annual_2015-2024.xlsx      Part 1: one row per full year, all Tunisia
  Part2_Quarters_2022-2024.xlsx    Part 2: quarter blocks 2022-2024, OACA airports
  Press_Figures_Clean.xlsx         The press figures after cleaning (266 printed -> 161 clean)
  Data_Quality.xlsx                Data quality (DQOps method): the data quality KPI by dimension,
                                   table and source; 116 checks (sensor + rule, Warning / Error /
                                   Fatal thresholds); the 30 check definitions (DO.3); the issue
                                   log; the load log; cleaning steps, corrections, conflicts
  Documentation.xlsx               The 28 indicators documented (KPI Compendium type, formula,
                                   variables, unit, source, frequency, polarity, green / amber /
                                   red intervals, analysis, action) and the data dictionary: how
                                   every variable is measured (DO.2), critical data elements (DO.1),
                                   business requirements (DO.4), monitoring requirements (DO.5)
  CSV_for_PowerBI\                 The 21 tables as CSV, ready for Power BI (Get data > Text/CSV):
                                   French format (; and decimal comma) and English format (, and point),
                                   + Relationships.txt, DAX_Measures.txt, HOW TO LOAD IN POWER BI.txt
  LISEZMOI.txt                     Short description in French

3_Reports
  Tunisia_Air_Traffic_Monitor_Context_and_KPIs.pdf
      Context, problem, objectives, scope; the 28 indicators (KRI / RI / PI / KPI and their
      KPI Compendium type) with formulas, values, green / amber / red intervals and actions;
      the analysis of every indicator; how each variable is measured; the data availability
      of each source; the data quality requirements (DO.1-DO.5); the data engineering side
      (DE.1-DE.5); the strategic monitoring of the sources; the dashboard pages.
  Tunisia_Air_Traffic_Data_Cleaning_Report.pdf
      What was cleaned and how: raw vs clean, loading the raw file in Power BI (Get data),
      the cleaning steps, the 22 errors found, the 116 checks in 7 dimensions, the data
      quality KPI, the issue log and the load log.
  Tunisia_Air_Traffic_Monitor_Dashboard_pages.pdf
      The 10 Power BI pages exported to PDF (File > Export > Export to PDF), with data.

4_PowerBI_Dashboard  <- THE DASHBOARD
  Tunisia Air Traffic Monitor\Tunisia Air Traffic Monitor.pbip
      The Power BI project: Power Query reads the raw Excel file (Get data > Excel), cleans
      it and runs the data quality checks; the indicators are DAX measures;
      10 pages, linked by a navigation bar:
        Overview       5 KPIs and 4 KRIs in green / amber / red, 2 charts
        Scorecard      the 28 indicators: KPI and KRI with intervals and status, RI, PI
        KPI analysis   type, value, status, intervals, analysis and action of each indicator
        Part 1         flights and passengers vs 2019, passengers per year, airports, regions
        Part 2         passengers per day, growth 2024 vs 2022, share of the year, seasonality
        DQ checks      data quality KPI by dimension, table and source; every check
        DQ rules       business requirements (DO.4) and the 30 checks with thresholds (DO.3)
        Issue log      the 17 issues, the load log, the cleaning steps
        Dictionary     how each variable is measured (DO.2)
        Sources        the 35 web pages, definitions, strategic monitoring

5_Excel_copy_without_PowerBI
  Tunisia_Air_Traffic_Dashboard.xlsx
      The same KPIs, statuses, analysis and charts in Excel, for a reader without Power BI.


MAIN RESULTS
------------
KRI  % Flights 2024 vs 2019                       +6.5%   (98,894 vs 92,837)          Green
KRI  % Passengers 2024 vs 2019                    +6.1%   (12,538,053 vs 11,819,000)  Green
KRI  # Passengers 2024                            12,538,053                          Green
KRI  % OACA passenger growth 2022-2024            Q1 +44.3%, Q2+Q3 +34.6%, Q4 +23.3%  Green
RI   % Drop in flights 2020 vs 2019               -64.0%

KPI  (green / amber / red intervals)              value     status
     % Tunis-Carthage share of passengers 2024   57.7%     Amber  (green < 55%, red > 60%)
     % Capacity used 2024 (Enfidha)              18.4%     Red    (green >= 25%, red < 20%)
     # Seasonality ratio 2024, OACA airports     1.60      Amber  (green <= 1.50, red > 1.65)
     % Checks passed (data quality KPI)          99.1%     Green  (green >= 95%, red < 90%)
     % Figures with a source link                100%      Green  (green 100%, red < 98%)


OPEN THE POWER BI DASHBOARD (Windows, Power BI Desktop)
-------------------------------------------------------
1. Extract the whole zip first (do not open the files from inside the zip).
2. Power BI reads the raw file 1_Raw_Data\Tunisia_Air_Traffic_RAW_Data.xlsx. Its folder is in the
   parameter RawDataFolder, set to
   C:\Users\Fares\Downloads\Tunisia_Air_Traffic_Monitor_Project\Tunisia_Air_Traffic_Monitor_Project\1_Raw_Data\
   If you extract elsewhere: Home > Transform data > Edit parameters > RawDataFolder = the full
   path of the 1_Raw_Data folder, ending with \  > OK > Close & Apply.
3. Double-click "4_PowerBI_Dashboard\Tunisia Air Traffic Monitor\Tunisia Air Traffic Monitor.pbip".
4. The first time the pages are empty: click "Refresh now" (Home > Refresh) and wait about a minute.
5. Save (Ctrl+S). For a single file to hand in: File > Save as > Power BI file (.pbix).
6. To change page, use the buttons at the top (in Power BI Desktop: Ctrl + click).

En français : extrayez le zip, vérifiez le paramètre RawDataFolder (Accueil > Transformer les
données > Modifier les paramètres) s'il n'est pas extrait au même endroit, ouvrez le .pbip,
cliquez sur "Actualiser maintenant", puis Ctrl+S. Détails : "HOW TO OPEN.txt" dans le dossier du projet.


DATA SOURCES
------------
INS (Institut National de la Statistique, data from OACA and the Ministry of the
Interior), OACA and TAV Tunisie press releases (relayed by Destination Tunisie,
Kapitalis, African Manager, Managers, Tuniscope, La Presse), Eurostat via DBnomics
(cross-check). All 35 source pages are in the Dim_Source table; every clean figure
links to the page it came from.
KPI naming and types: The KPI Compendium (# = a number, % = a percentage; Measure,
Performance indicator, KPI). KPI families: David Parmenter, Key Performance Indicators.
Data quality: DQOps method (sensor + rule, data quality KPI, issue log).


FINAL REVIEW (6 December 2026)
------------------------------
- Part 2, matrix "Passengers in each block": an airport's row added up its blocks, so
  Djerba 2022 showed 307,016 passengers (October-December only) as if it were a year.
  New measure "# Passengers in block, complete periods only": blank when a block is
  missing (Djerba January-September 2022 was never published). 114 DAX measures.
- Report "Context and KPIs": problem and problematic written separately, with the three
  sub-questions; period of the study (why recent) and sample; a data availability table;
  a new section on the data engineering side (DE.1-DE.5).
