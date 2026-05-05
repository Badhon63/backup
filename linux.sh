#!/bin/bash
# --- Configuration ---
SOURCE="."                    # বর্তমান ফোল্ডারের ফাইল ব্যাকআপ হবে
DEST="./backups"              # বর্তমান ফোল্ডারের ভেতরেই ব্যাকআপ সেভ হবে           # Where the backup will be stored
TIMESTAMP=$(date +%Y%m%d_%H%M%S)      # Current Date and Time
FILENAME="backup_$TIMESTAMP.tar.gz"

# 1. Create the backup directory if it doesn't exist
if [ ! -d "$DEST" ]; then
    mkdir -p "$DEST"
fi

# 2. Start the Backup Process
echo "--- Starting Backup ---"
tar -czf "$DEST/$FILENAME" "$SOURCE" 2>/dev/null

# Check if the previous command (tar) was successful
if [ $? -eq 0 ]; then
    echo "Backup Successful: $FILENAME"
else
    echo "Backup Failed!"
fi

# 3. System Monitoring (RAM & Disk Usage)
echo -e "\n--- System Monitoring ---"

# Check Free RAM (in MB)
FREE_MEM=$(free -m | awk '/Mem:/ { print $4 }')
echo "Available RAM: ${FREE_MEM}MB"

# Check Disk Usage percentage
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
echo "Disk Usage: ${DISK_USAGE}%"

# Alert System
if [ $FREE_MEM -lt 500 ]; then
    echo "ALERT: Low Memory! Less than 500MB available."
fi

if [ $DISK_USAGE -gt 80 ]; then
    echo "ALERT: Disk space is running low!"
fi

echo "--- Done ---"