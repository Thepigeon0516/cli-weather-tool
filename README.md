# CLI Weather Tool

I wrote this script to automate retrieving weather data from the command line. It is basically a simpler alternative to GUI weather apps and runs on Linux.

## How it works
The script queries the Open-Meteo API using `curl` to fetch the weather data. It then pipes that data into `jq` to parse the JSON, which allows the script to filter for things like temperature and precipitation.

I designed this to run as a background cron job. The script runs daily, and the output is captured by standard stream redirection to a system log file which lets me look at weather trends.

## Dependencies
This script relies on standard Linux utilities:
- `curl` (for API requests)
- `jq` (for JSON parsing)

## Usage
To run the script:
```bash
# To make executable
chmod +x weather.sh

# To run it manually
./weather.sh
```
## Automation
To run this automatically every morning at 8:00 AM, add this line to your crontab:
```bash
0 8 * * * /path/to/weather.sh >> /var/log/weather.log 2>&1
```
