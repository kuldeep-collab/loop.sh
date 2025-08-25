#!/bin/bash

# Get public IP address
ip=$(curl -s https://api.ipify.org)

# Get location info using IP
location_data=$(curl -s "https://ipapi.co/$ip/json/")

# Parse useful info
city=$(echo "$location_data" | grep -oP '"city":\s*"\K[^"]+')
region=$(echo "$location_data" | grep -oP '"region":\s*"\K[^"]+')
country=$(echo "$location_data" | grep -oP '"country_name":\s*"\K[^"]+')
isp=$(echo "$location_data" | grep -oP '"org":\s*"\K[^"]+')

# Display result
echo "🌍 You are online with IP: $ip"
echo "📍 Location: $city, $region, $country"
echo "📡 Internet Provider: $isp"
