#!/bin/bash

# Get location based on public IP
LOCATION=$(curl -s https://ipwho.is/)

SUCCESS=$(echo "$LOCATION" | jq -r '.success')

if [ "$SUCCESS" != "true" ]; then
    echo "Error: Could not determine location."
    echo "$LOCATION" | jq
    exit 1
fi

CITY=$(echo "$LOCATION" | jq -r '.city')
COUNTRY=$(echo "$LOCATION" | jq -r '.country')
LAT=$(echo "$LOCATION" | jq -r '.latitude')
LON=$(echo "$LOCATION" | jq -r '.longitude')

# Request current weather from Open-Meteo
WEATHER=$(curl -s "https://api.open-meteo.com/v1/forecast?latitude=${LAT}&longitude=${LON}&current=temperature_2m")

TEMP=$(echo "$WEATHER" | jq -r '.current.temperature_2m')
UNIT=$(echo "$WEATHER" | jq -r '.current_units.temperature_2m')

# Display result
echo "Weather Report"
echo "Location: $CITY, $COUNTRY"
echo "Coordinates: $LAT, $LON"
echo "Current Temperature: $TEMP $UNIT"
