#!/bin/bash
set -euo pipefail

location=$(curl -fsS https://ipinfo.io/json)

city=$(echo "$location" | jq -r '.city')
coords=$(echo "$location" | jq -r '.loc')

latitude=${coords%,*}
longitude=${coords#*,}

weather=$(curl -fsS "https://api.open-meteo.com/v1/forecast?latitude=$latitude&longitude=$longitude&current=temperature_2m")

temperature=$(echo "$weather" | jq -r '.current.temperature_2m')

echo "Location: $city"
echo "Current temperature: $temperature °C"
