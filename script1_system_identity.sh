#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Archie Ayush | Roll: 24BCE11081
# Course: Open Source Software
# Description: Displays a welcome screen with system info
#              relevant to the Linux Kernel audit.
# ============================================================

# --- Student and software info ---
STUDENT_NAME="Archie Ayush"
ROLL_NUMBER="24BCE11081"
SOFTWARE_CHOICE="Linux Kernel"
LICENSE="GNU General Public License version 2 (GPL v2)"

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                          # Kernel release version
ARCH=$(uname -m)                            # CPU architecture
USER_NAME=$(whoami)                         # Current logged-in user
HOME_DIR=$HOME                              # Home directory of current user
UPTIME=$(uptime -p)                         # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')        # Formatted current date
CURRENT_TIME=$(date '+%H:%M:%S %Z')         # Current time with timezone
DISTRO=$(cat /etc/os-release | grep "^PRETTY_NAME" | cut -d= -f2 | tr -d '"')
# Reads the OS release file to get the friendly distro name

# --- Display the report ---
echo "================================================================"
echo "         OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT            "
echo "================================================================"
echo ""
echo "  Student  : $STUDENT_NAME ($ROLL_NUMBER)"
echo "  Software : $SOFTWARE_CHOICE"
echo "  License  : $LICENSE"
echo ""
echo "----------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "----------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Architecture : $ARCH"
echo "  Logged User  : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date         : $CURRENT_DATE"
echo "  Time         : $CURRENT_TIME"
echo ""
echo "----------------------------------------------------------------"
echo "  KERNEL QUICK FACTS"
echo "----------------------------------------------------------------"

# --- Display kernel build info ---
echo "  Kernel Name    : $(uname -s)"
echo "  Hostname       : $(hostname)"
echo "  Processor Type : $(uname -p 2>/dev/null || echo 'unknown')"

echo ""
echo "  The Linux Kernel is licensed under the GPL v2, which means"
echo "  anyone can study, modify, and redistribute it freely —"
echo "  provided they share their changes under the same license."
echo ""
echo "================================================================"
echo "          End of System Identity Report"
echo "================================================================"
