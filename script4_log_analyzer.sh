#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Archie Ayush | Roll: 24BCE11081
# Course: Open Source Software
# Description: Reads a log file line-by-line, counts keyword
#              occurrences, and prints a summary with the last
#              5 matching lines.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Accept command-line arguments ---
LOGFILE=$1                   # First argument: path to the log file
KEYWORD=${2:-"error"}        # Second argument: keyword to search (default: "error")
COUNT=0                      # Counter for matching lines
MAX_RETRIES=3                # Max retries if file is empty
RETRY=0                      # Retry counter

echo "================================================================"
echo "         LOG FILE ANALYZER"
echo "         Linux Kernel Audit | Archie Ayush | 24BCE11081"
echo "================================================================"
echo ""

# ---------------------------------------------------------------
# Validate that the user provided a log file path
# ---------------------------------------------------------------
if [ -z "$LOGFILE" ]; then
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    echo ""
    echo "  Common kernel log files to try:"
    echo "    /var/log/syslog"
    echo "    /var/log/kern.log"
    echo "    /var/log/messages"
    exit 1
fi

# ---------------------------------------------------------------
# Check if the file exists
# ---------------------------------------------------------------
if [ ! -f "$LOGFILE" ]; then
    echo "  [ERROR] File not found: $LOGFILE"
    echo ""
    echo "  Tip: On Debian/Ubuntu, kernel logs are typically at:"
    echo "    /var/log/kern.log  or  /var/log/syslog"
    echo "  On RHEL/Fedora: /var/log/messages"
    exit 1
fi

# ---------------------------------------------------------------
# Retry loop: handle empty file gracefully (do-while style)
# ---------------------------------------------------------------
while [ $RETRY -lt $MAX_RETRIES ]; do
    if [ -s "$LOGFILE" ]; then
        # File has content — break out of retry loop
        break
    else
        RETRY=$((RETRY + 1))
        echo "  [WARNING] File appears empty. Retry $RETRY of $MAX_RETRIES..."
        sleep 1   # Wait 1 second before retrying
    fi

    # If max retries reached, exit with a message
    if [ $RETRY -eq $MAX_RETRIES ]; then
        echo "  [ERROR] File '$LOGFILE' is empty after $MAX_RETRIES retries. Exiting."
        exit 1
    fi
done

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo "  Scanning..."
echo ""

# ---------------------------------------------------------------
# while-read loop: read file line by line and count keyword hits
# ---------------------------------------------------------------
while IFS= read -r LINE; do
    # if-then: check if the line contains the keyword (case-insensitive)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment counter each time keyword is found
    fi
done < "$LOGFILE"

# ---------------------------------------------------------------
# Display the summary
# ---------------------------------------------------------------
echo "  -----------------------------------------------"
echo "  SCAN RESULTS"
echo "  -----------------------------------------------"
echo "  Keyword '$KEYWORD' found : $COUNT times"
echo "  Total lines in file     : $(wc -l < "$LOGFILE")"
echo ""

# ---------------------------------------------------------------
# Print the last 5 lines that matched the keyword
# ---------------------------------------------------------------
echo "  -----------------------------------------------"
echo "  LAST 5 MATCHING LINES"
echo "  -----------------------------------------------"

MATCHES=$(grep -i "$KEYWORD" "$LOGFILE")

if [ -z "$MATCHES" ]; then
    echo "  No lines matched '$KEYWORD' in $LOGFILE"
else
    # Use tail to get the last 5 matching lines
    echo "$MATCHES" | tail -5 | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
fi

echo ""
echo "================================================================"
echo "         End of Log File Analyzer"
echo "================================================================"
