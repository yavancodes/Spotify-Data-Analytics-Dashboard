# Spotify-Data-Analytics-Dashboard
<div align="center">

# 🎧 Spotify Top 50 Worldwide
### End-to-End Data Analytics Project

**Exploring chart performance, popular songs, artists, and music trends using Excel, Python, SQL, and Power BI.**

![Excel](https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

</div>

---

## 📌 Project Overview

This project analyzes the **Spotify Top 50 Worldwide** dataset to understand how songs perform on the chart over time. It uses four data analytics tools—Excel, Python, SQL, and Power BI—to prepare the data, explore trends, calculate key metrics, and present insights through reports and visualizations.

The analysis focuses on chart entries, songs, artists, popularity scores, track duration, album type, and explicit-content classification.

## 🎯 Project Objectives

- Analyze chart activity over time.
- Identify songs and artist entries that appear frequently.
- Explore popularity scores and song duration.
- Compare album types and explicit vs. non-explicit entries.
- Build an interactive Power BI report.
- Practice an end-to-end analytics workflow using multiple tools.

## 📊 Dataset at a Glance

| Dataset Detail | Value |
|---|---:|
| Total records | 27,800 |
| Original columns | 11 |
| Unique song titles | 794 |
| Distinct artist strings | 343 |
| Missing values in original CSV | 0 |
| Chart date range | 18 May 2023 – 27 November 2024 |

**Main dataset fields:** `date`, `position`, `song`, `artist`, `popularity`, `duration_ms`, `album_type`, `total_tracks`, `release_date`, `is_explicit`, and `album_cover_url`.

## 🧰 Tools & Technologies


| Tool | How it is used |
|---|---|
| **Microsoft Excel** | Data review, KPI summary, analysis sheets, and charts |
| **Python** | Data analysis and chart generation using Pandas, NumPy, and Matplotlib |
| **MySQL** | Data storage, filtering, grouping, aggregation, and SQL analysis |
| **Power BI** | Interactive dashboard, KPI cards, charts, filters, and DAX measures |

## 🔍 Analysis Performed

1. Overall chart entries and unique songs.
2. Artists with the highest number of chart entries.
3. Songs appearing most frequently in the dataset.
4. Average and highest popularity scores.
5. Average song duration.
6. Chart entries and popularity by album type.
7. Explicit vs. non-explicit chart entries.
8. Monthly chart activity.
9. Best chart position for each song.

## 📈 Key Dataset Metrics

| Metric | Result |
|---|---:|
| Total chart entries | 27,800 |
| Unique songs | 794 |
| Distinct artist strings | 343 |
| Average popularity | 89.62 |
| Average duration | 3.28 minutes |

*These values are calculated from the supplied dataset. “Distinct artist strings” counts unique text values in the artist column; a value may contain more than one performer.*

## 📁 Project Structure

```text
Spotify-Top-50-Worldwide/
│
├── Spotify-Dashboard.pbix
├── Spotify_Analytics_Analysis.xlsx
├── Data_Dictionary.xlsx
│
├── spotify-top-50-world.csv
├── spotify-top-50-world-cleaned.csv
│
├── spotify_analysis.py
├── spotify_analysis.sql
├── DAX_Measures.txt
│
├── Power_BI_Dashboard_Guide.md
├── requirements.txt
├── README.md
│
├── dashboard_screenshots/
│   ├── Home.webp
│   ├── Overview.webp
│   ├── Artists.webp
│   └── Songs.webp
│
└── charts/
    ├── top_10_artists.png
    ├── monthly_chart_entries.png
    ├── explicit_analysis.png
    └── popularity_by_album_type.png
```

## 🐍 Python Analysis

The Python script uses beginner-friendly code with:

- **Pandas** – loading, preparing, grouping, and analyzing data.
- **NumPy** – basic numerical operations.
- **Matplotlib** – creating charts.

### Run the Python project

**1.** Download or clone this repository.

**2.** Install the required libraries:

```bash
pip install -r requirements.txt
```

**3.** Keep `spotify_analysis.py` and `spotify-top-50-world-cleaned.csv` in the same folder.

**4.** Run:

```bash
python spotify_analysis.py
```

The script prints summary results and saves the generated charts in the `charts/` folder.

## 🗄️ SQL Analysis

The SQL file is written for **MySQL** and includes database/table creation plus queries for:

- Total chart entries.
- Unique songs and artist strings.
- Average popularity.
- Top artists and songs.
- Explicit-content comparison.
- Album-type popularity.
- Monthly chart entries.
- Best chart positions.
- Average track duration.
- Songs with popularity scores of 90 or above.

### Run the SQL project

1. Open MySQL Workbench.
2. Run `spotify_analysis.sql` to create the database and table.
3. Import `spotify-top-50-world-cleaned.csv` into the `spotify_top_50` table using **Table Data Import Wizard**.
4. Run the analysis queries in the SQL file.

## 🖥️ Power BI Dashboard Preview

The report contains four pages. These screenshots show the dashboard layout and visuals.

### 🏠 Home
![Spotify Dashboard - Home](dashboard_screenshots/Home.webp)

### 📊 Overview
![Spotify Dashboard - Overview](dashboard_screenshots/Overview.webp)

### 🎤 Artists
![Spotify Dashboard - Artists](dashboard_screenshots/Artists.webp)

### 🎵 Songs
![Spotify Dashboard - Songs](dashboard_screenshots/Songs.webp)

## 📊 Power BI Dashboard

The project includes the Power BI report built from the supplied Spotify dataset.

The report contains four pages:

- **Home** – dashboard landing page and headline metrics.
- **Overview** – overall chart and music dataset analysis.
- **Artists** – artist-level analysis.
- **Songs** – song-level analysis.

The DAX measures are provided separately in `DAX_Measures.txt`. For setup details and suggested visuals, see `Power_BI_Dashboard_Guide.md`.

## 📌 Project Deliverables

- Original and cleaned CSV datasets.
- Excel analysis workbook with raw data, cleaned data, KPI summary, and analysis sheets.
- Python analysis script and generated charts.
- MySQL database creation script and analysis queries.
- Power BI `.pbix` report and DAX measures.
- Data dictionary and project documentation.

## ⚠️ Data Limitations

- The supplied dataset does **not** contain stream counts, revenue, country, playlist, or listener-demographic information.
- Popularity is the dataset's popularity score; it should not be treated as a stream count.
- The `artist` field may contain multiple performer names in one text value. The distinct count is therefore a count of unique artist strings, not a verified count of individual artists.
- Chart position is a ranking field: a smaller position number indicates a higher chart position.

## 👤 Author

**Yavan Sakhare**  
Data Analytics Projects | Excel | Python | SQL | Power BI

---

<div align="center">

**Thanks for visiting this project! ⭐**

If you find this project useful, feel free to star the repository.

</div>
