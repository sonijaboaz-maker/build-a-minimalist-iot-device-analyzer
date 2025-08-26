# 4b3g_build_a_minimal.R
#
# A minimalist IoT device analyzer in R
#
# Author: [Your Name]
# Date: [Current Date]
#
# Dependencies:
#   - jsonlite for JSON parsing
#   - ggplot2 for visualization

# Load required libraries
library(jsonlite)
library(ggplot2)

# IoT device data structure
iot_data <- list(
  device_id = character(),
  timestamp = as.POSIXct(),
  temperature = numeric(),
  humidity = numeric(),
  pressure = numeric()
)

# Function to parse IoT device data from JSON file
parse_iot_data <- function(file_path) {
  json_data <- fromJSON(file_path)
  iot_data <- data.frame(
    device_id = json_data$device_id,
    timestamp = as.POSIXct(json_data$timestamp, tz = "UTC"),
    temperature = json_data$temperature,
    humidity = json_data$humidity,
    pressure = json_data$pressure
  )
  return(iot_data)
}

# Function to visualize IoT device data
visualize_iot_data <- function(iot_data) {
  ggplot(iot_data, aes(x = timestamp)) + 
    geom_line(aes(y = temperature, color = "Temperature")) + 
    geom_line(aes(y = humidity, color = "Humidity")) + 
    geom_line(aes(y = pressure, color = "Pressure")) + 
    labs(title = "IoT Device Data", x = "Timestamp", y = "Value", color = "Parameter")
}

# Example usage
file_path <- "iot_device_data.json"
iot_data <- parse_iot_data(file_path)
visualize_iot_data(iot_data)