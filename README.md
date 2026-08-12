# Smart Campus Energy Analysis and Visualization using R

## Project Overview

This project is a simple academic data-analysis and visualization system developed in R to study campus electricity consumption across multiple buildings. It demonstrates CSV data handling, data preparation, descriptive statistics, aggregation, peak-consumption analysis, temperature comparison, and visualization using `ggplot2`.

**Dataset status:** Synthetic academic/demo data. It is not real campus meter data.

## Objectives

- Analyze electricity consumption across campus buildings.
- Calculate total and average energy consumption.
- Identify the highest-consuming building.
- Analyze daily and monthly consumption patterns.
- Identify peak daily consumption.
- Examine the association between temperature and electricity consumption.
- Generate summary CSV files and clear visualizations.

## Technologies Used

- R
- Base R functions
- `ggplot2`
- CSV data
- PNG visualizations

## Dataset

The dataset is stored in `data/campus_energy.csv` and contains daily records from January 2025 through June 2025 for five campus buildings:

- AI&DS Block
- CSE Block
- Library
- Hostel
- Admin Block

Columns:

`Date`, `Building`, `Electricity_kWh`, `Students`, `Temperature_C`, `Weekend`

## Project Structure

```text
Smart-Campus-Energy-Analysis/
├── data/
│   └── campus_energy.csv
├── R/
│   └── smart_campus_energy_analysis.R
├── output/
│   ├── energy_by_building.png
│   ├── monthly_energy_trend.png
│   ├── temperature_vs_energy.png
│   ├── building_energy_summary.csv
│   ├── monthly_energy_summary.csv
│   └── daily_energy_summary.csv
├── screenshots/
│   ├── 02_building_energy_analysis.png
│   ├── 03_monthly_energy_trend.png
│   └── 04_temperature_energy_analysis.png
├── documentation/
│   └── Project_Write_Up.docx
├── README.md
├── requirements.txt
├── .gitignore
└── LICENSE
```

## How to Run

1. Install R and the `ggplot2` package.
2. Open the repository root as the working directory.
3. Run:

```r
source("R/smart_campus_energy_analysis.R")
```

The script automatically creates the `output/` directory if required and writes the analysis summaries and charts there.

## Analysis Performed

- Total electricity consumption
- Average electricity consumption
- Building-wise energy aggregation
- Highest-consuming building
- Daily energy summary
- Peak consumption date
- Monthly energy summary
- Temperature versus electricity consumption
- Pearson correlation between temperature and electricity consumption

## Visualizations

The project includes:

1. Total Energy Consumption by Building
2. Monthly Campus Energy Consumption Trend
3. Temperature vs Electricity Consumption

The three visualization images supplied for this project are included in both the `output/` and `screenshots/` folders. The R script also contains the code required to reproduce the charts from the CSV dataset.

## Results

Based on the included synthetic dataset:

- Total electricity consumption: approximately **188,650.09 kWh**
- Average record-level consumption: approximately **208.45 kWh**
- Highest-consuming building: **Hostel**
- Peak daily consumption date: **2025-06-12**
- Peak daily consumption: approximately **1,274.80 kWh**
- Temperature-energy correlation: approximately **0.122**

These results are for academic demonstration only and must not be interpreted as measurements from a real campus.

## Limitations

The project uses a synthetic academic dataset rather than live electricity-meter readings. It does not provide real-time monitoring, IoT integration, automatic control, or causal analysis of temperature effects.

## Future Enhancements

- Integrate real smart-meter or IoT energy data.
- Add real-time dashboards using Shiny.
- Add appliance-level energy monitoring.
- Include occupancy and timetable information.
- Add electricity-cost analysis.
- Use machine-learning models for energy-demand prediction.
- Add alerts for unusually high consumption.
- Deploy the system as a campus energy monitoring dashboard.

## Author

Author: [Your Name]  
Department: Artificial Intelligence and Data Science
