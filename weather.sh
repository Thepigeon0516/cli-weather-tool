#!/bin/bash

# Location
CITY="Cookeville, TN"
API_URL="https://api.open-meteo.com/v1/forecast?latitude=36.164167&longitude=-85.504167&hourly=precipitation_probability&current=temperature_2m&timezone=auto&forecast_days=3&wind_speed_unit=mph&temperature_unit=fahrenheit&precipitation_unit=inch"

# Getting the data
response=$(curl -s "$API_URL")

# Parsing the JSON
current_temp=$(echo "$response" | jq '.current.temperature_2m')
current_temp=$(printf "%.0f" "$current_temp")  # rounding to an integer

# Getting the current hour so we know where to start incrementing our hourly precipitation index
current_hour_index=$(date +"%H")

# Getting the hourly precipitation probabilities and averaging them
precip1=$(echo "$response" | jq ".hourly.precipitation_probability[$current_hour_index]")
precip2=$(echo "$response" | jq ".hourly.precipitation_probability[$((current_hour_index + 1))]")
precip3=$(echo "$response" | jq ".hourly.precipitation_probability[$((current_hour_index + 2))]")
avg_precip=$(( (precip1 + precip2 + precip3) / 3 ))

# Getting the time
time=$(date +"%I:%M %p")

# Outputting the results
echo "$time"
echo "It is currently ${current_temp}F in ${CITY}, with a ${avg_precip}% chance to rain in the next three hours."

# Recommendation logic
if [ "$avg_precip" -gt 50 ]; then
    echo "My recommendation: Umbrella!"
elif [ "$current_temp" -gt 65 ]; then
    echo "My recommendation: Shorts!"
else
    echo "My recommendation: Jacket!"
fi
