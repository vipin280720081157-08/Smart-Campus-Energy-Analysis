# ============================================================
# SMART CAMPUS ENERGY ANALYSIS AND VISUALIZATION USING R
# ============================================================
# Academic project for R programming and data analysis.
# Dataset: Synthetic academic/demo data (not real campus readings).
# Run this script from the repository root:
# source("R/smart_campus_energy_analysis.R")
# ============================================================

# -------------------------
# Load Libraries
# -------------------------
if (!requireNamespace("ggplot2", quietly = TRUE)) {
  stop("Package 'ggplot2' is required. Install it using install.packages('ggplot2').")
}
library(ggplot2)

# -------------------------
# Load Dataset
# -------------------------
data_path <- file.path("data", "campus_energy.csv")
output_dir <- "output"

if (!file.exists(data_path)) {
  stop(paste("Dataset not found:", data_path))
}

if (!dir.exists(output_dir)) {
  dir.create(output_dir, recursive = TRUE)
}

campus_data <- read.csv(data_path, stringsAsFactors = FALSE)

# -------------------------
# Data Preparation
# -------------------------
campus_data$Date <- as.Date(campus_data$Date)
campus_data$Building <- as.character(campus_data$Building)
campus_data$Electricity_kWh <- as.numeric(campus_data$Electricity_kWh)
campus_data$Students <- as.numeric(campus_data$Students)
campus_data$Temperature_C <- as.numeric(campus_data$Temperature_C)
campus_data$Weekend <- as.character(campus_data$Weekend)

# Basic inspection
cat("\n========================================\n")
cat("SMART CAMPUS ENERGY ANALYSIS USING R\n")
cat("========================================\n")
cat("Number of records:", nrow(campus_data), "\n")
cat("Number of columns:", ncol(campus_data), "\n\n")

cat("Dataset structure:\n")
str(campus_data)

cat("\nFirst six records:\n")
print(head(campus_data))

cat("\nMissing values by column:\n")
print(colSums(is.na(campus_data)))

# -------------------------
# Basic Statistics
# -------------------------
total_energy <- sum(campus_data$Electricity_kWh, na.rm = TRUE)
average_energy <- mean(campus_data$Electricity_kWh, na.rm = TRUE)

cat("\nBasic Statistics\n")
cat("----------------\n")
cat("Total electricity consumption:", round(total_energy, 2), "kWh\n")
cat("Average record-level electricity consumption:",
    round(average_energy, 2), "kWh\n")

# -------------------------
# Building Analysis
# -------------------------
building_energy <- aggregate(
  Electricity_kWh ~ Building,
  data = campus_data,
  FUN = sum
)

building_energy <- building_energy[
  order(building_energy$Electricity_kWh, decreasing = TRUE),
]

highest_building_index <- which.max(building_energy$Electricity_kWh)
highest_building <- building_energy$Building[highest_building_index]
highest_building_energy <- building_energy$Electricity_kWh[highest_building_index]

cat("\nBuilding Analysis\n")
cat("-----------------\n")
print(building_energy)
cat("Highest-consuming building:", highest_building, "\n")
cat("Consumption:", round(highest_building_energy, 2), "kWh\n")

# -------------------------
# Daily Analysis
# -------------------------
daily_energy <- aggregate(
  Electricity_kWh ~ Date,
  data = campus_data,
  FUN = sum
)

daily_energy <- daily_energy[order(daily_energy$Date), ]

peak_day_index <- which.max(daily_energy$Electricity_kWh)
peak_date <- daily_energy$Date[peak_day_index]
peak_daily_energy <- daily_energy$Electricity_kWh[peak_day_index]

cat("\nDaily Analysis\n")
cat("--------------\n")
cat("Peak consumption date:", format(peak_date, "%Y-%m-%d"), "\n")
cat("Peak daily consumption:", round(peak_daily_energy, 2), "kWh\n")

# -------------------------
# Monthly Analysis
# -------------------------
campus_data$Month <- format(campus_data$Date, "%Y-%m")

monthly_energy <- aggregate(
  Electricity_kWh ~ Month,
  data = campus_data,
  FUN = sum
)

monthly_energy <- monthly_energy[order(monthly_energy$Month), ]

cat("\nMonthly Analysis\n")
cat("----------------\n")
print(monthly_energy)

# -------------------------
# Temperature Analysis
# -------------------------
temperature_correlation <- cor(
  campus_data$Temperature_C,
  campus_data$Electricity_kWh,
  use = "complete.obs",
  method = "pearson"
)

cat("\nTemperature Analysis\n")
cat("--------------------\n")
cat("Temperature-energy correlation:",
    round(temperature_correlation, 3), "\n")

# -------------------------
# Visualizations
# -------------------------

# 1. Total Energy Consumption by Building
building_plot <- ggplot(
  building_energy,
  aes(x = reorder(Building, Electricity_kWh),
      y = Electricity_kWh)
) +
  geom_col(fill = "#2C7FB8") +
  labs(
    title = "Total Energy Consumption by Building",
    subtitle = "Smart Campus Energy Analysis (Synthetic Academic Dataset)",
    x = "Building",
    y = "Total Electricity Consumption (kWh)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(size = 11),
    axis.text.x = element_text(angle = 20, hjust = 1),
    panel.grid.minor = element_blank()
  )

ggsave(
  filename = file.path(output_dir, "energy_by_building.png"),
  plot = building_plot,
  width = 10,
  height = 7,
  dpi = 150
)

# 2. Monthly Campus Energy Consumption Trend
monthly_plot <- ggplot(
  monthly_energy,
  aes(x = Month, y = Electricity_kWh, group = 1)
) +
  geom_line(linewidth = 1.1, color = "#D95F02") +
  geom_point(size = 3, color = "#D95F02") +
  labs(
    title = "Monthly Campus Energy Consumption Trend",
    subtitle = "Smart Campus Energy Analysis (Synthetic Academic Dataset)",
    x = "Month",
    y = "Total Electricity Consumption (kWh)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(size = 11),
    panel.grid.minor = element_blank()
  )

ggsave(
  filename = file.path(output_dir, "monthly_energy_trend.png"),
  plot = monthly_plot,
  width = 10,
  height = 7,
  dpi = 150
)

# 3. Temperature vs Electricity Consumption
temperature_plot <- ggplot(
  campus_data,
  aes(x = Temperature_C, y = Electricity_kWh)
) +
  geom_point(alpha = 0.30, color = "#55A868", size = 2) +
  geom_smooth(
    method = "lm",
    se = FALSE,
    color = "#5E4FA2",
    linewidth = 1
  ) +
  labs(
    title = "Temperature vs Electricity Consumption",
    subtitle = paste(
      "Correlation coefficient:",
      round(temperature_correlation, 3)
    ),
    x = "Temperature (°C)",
    y = "Electricity Consumption (kWh)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(size = 11),
    panel.grid.minor = element_blank()
  )

ggsave(
  filename = file.path(output_dir, "temperature_vs_energy.png"),
  plot = temperature_plot,
  width = 10,
  height = 7,
  dpi = 150
)

# -------------------------
# Export Results
# -------------------------
write.csv(
  building_energy,
  file.path(output_dir, "building_energy_summary.csv"),
  row.names = FALSE
)

write.csv(
  monthly_energy,
  file.path(output_dir, "monthly_energy_summary.csv"),
  row.names = FALSE
)

write.csv(
  daily_energy,
  file.path(output_dir, "daily_energy_summary.csv"),
  row.names = FALSE
)

# -------------------------
# Final Summary
# -------------------------
cat("\n========================================\n")
cat("FINAL ANALYSIS SUMMARY\n")
cat("========================================\n")
cat("Total energy consumption:",
    round(total_energy, 2), "kWh\n")
cat("Average record-level consumption:",
    round(average_energy, 2), "kWh\n")
cat("Highest-consuming building:",
    highest_building, "\n")
cat("Highest building consumption:",
    round(highest_building_energy, 2), "kWh\n")
cat("Peak consumption date:",
    format(peak_date, "%Y-%m-%d"), "\n")
cat("Peak daily consumption:",
    round(peak_daily_energy, 2), "kWh\n")
cat("Temperature-energy correlation:",
    round(temperature_correlation, 3), "\n")

cat("\nOutput files created successfully in the 'output' folder:\n")
cat("- energy_by_building.png\n")
cat("- monthly_energy_trend.png\n")
cat("- temperature_vs_energy.png\n")
cat("- building_energy_summary.csv\n")
cat("- monthly_energy_summary.csv\n")
cat("- daily_energy_summary.csv\n")

cat("\nAnalysis completed successfully.\n")
