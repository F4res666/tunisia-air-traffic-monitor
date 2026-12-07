#!/bin/bash
# Tunisia Air Traffic Monitor - downloads the OpenSky Network flight lists, 2019-2022
# Source: Zenodo record 7923702, "Crowdsourced air traffic data from The OpenSky Network 2020"
# 48 monthly files, about 8.1 GB in total. Safe to run again: finished files are skipped,
# unfinished ones are resumed.
cd "$(dirname "$0")" || exit 1
mkdir -p opensky && cd opensky || exit 1
BASE="https://zenodo.org/records/7923702/files"
FILES="
flightlist_20190101_20190131.csv.gz flightlist_20190201_20190228.csv.gz flightlist_20190301_20190331.csv.gz
flightlist_20190401_20190430.csv.gz flightlist_20190501_20190531.csv.gz flightlist_20190601_20190630.csv.gz
flightlist_20190701_20190731.csv.gz flightlist_20190801_20190831.csv.gz flightlist_20190901_20190930.csv.gz
flightlist_20191001_20191031.csv.gz flightlist_20191101_20191130.csv.gz flightlist_20191201_20191231.csv.gz
flightlist_20200101_20200131.csv.gz flightlist_20200201_20200229.csv.gz flightlist_20200301_20200331.csv.gz
flightlist_20200401_20200430.csv.gz flightlist_20200501_20200531.csv.gz flightlist_20200601_20200630.csv.gz
flightlist_20200701_20200731.csv.gz flightlist_20200801_20200831.csv.gz flightlist_20200901_20200930.csv.gz
flightlist_20201001_20201031.csv.gz flightlist_20201101_20201130.csv.gz flightlist_20201201_20201231.csv.gz
flightlist_20210101_20210131.csv.gz flightlist_20210201_20210228.csv.gz flightlist_20210301_20210331.csv.gz
flightlist_20210401_20210430.csv.gz flightlist_20210501_20210530.csv.gz flightlist_20210601_20210630.csv.gz
flightlist_20210701_20210731.csv.gz flightlist_20210801_20210831.csv.gz flightlist_20210901_20210930.csv.gz
flightlist_20211001_20211031.csv.gz flightlist_20211101_20211130.csv.gz flightlist_20211201_20211231.csv.gz
flightlist_20220101_20220131.csv.gz flightlist_20220201_20220228.csv.gz flightlist_20220301_20220331.csv.gz
flightlist_20220401_20220430.csv.gz flightlist_20220501_20220531.csv.gz flightlist_20220601_20220630.csv.gz
flightlist_20220701_20220731.csv.gz flightlist_20220801_20220831.csv.gz flightlist_20220901_20220930.csv.gz
flightlist_20221001_20221031.csv.gz flightlist_20221101_20221130.csv.gz flightlist_20221201_20221231.csv.gz
readme.md LICENSE.txt"
echo "Downloading 48 monthly files (about 8.1 GB) into: $(pwd)"
echo $FILES | tr ' ' '\n' | xargs -P 3 -I{} sh -c '
  f="{}"
  case "$f" in *.gz) gzip -t "$f" 2>/dev/null && { echo "already complete: $f"; exit 0; } ;; esac
  echo "downloading: $f"
  curl -sS -L --retry 5 --retry-delay 5 -C - -o "$f" "'"$BASE"'/$f?download=1" && echo "finished: $f" || echo "FAILED (run the script again): $f"'
echo
echo "Done. $(ls *.csv.gz 2>/dev/null | wc -l | tr -d ' ') of 48 files are in $(pwd)"
echo "Download finished."
