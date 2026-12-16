
#!/bin/bash

LOG_FILE="access.log"

echo "================================"
echo "       LOG FILE ANALYZER"
echo "================================"

# Check whether log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file not found!"
    exit 1
fi

# Total requests
TOTAL=$(wc -l < "$LOG_FILE")

# Count HTTP status codes
SUCCESS=$(awk '$NF == 200' "$LOG_FILE" | wc -l)
NOT_FOUND=$(awk '$NF == 404' "$LOG_FILE" | wc -l)
SERVER_ERROR=$(awk '$NF == 500' "$LOG_FILE" | wc -l)

echo "Total Requests: $TOTAL"
echo "Successful Requests (200): $SUCCESS"
echo "Not Found Errors (404): $NOT_FOUND"
echo "Server Errors (500): $SERVER_ERROR"

echo ""
echo "Most Active IP Addresses:"

awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr

echo ""
echo "Most Requested Pages:"

awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr

echo ""
echo "Log Analysis Completed!"

