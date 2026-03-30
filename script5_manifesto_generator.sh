#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Archie Ayush | Roll: 24BCE11081
# Course: Open Source Software
# Description: Asks the user three interactive questions and
#              generates a personalised open source philosophy
#              statement, saving it to a .txt file.
# ============================================================

# --- Alias concept demonstration ---
# In interactive shells, you might define: alias today='date +%d\ %B\ %Y'
# Here we use a variable as an equivalent for portability in scripts.
# alias-equivalent:
TODAYS_DATE=$(date '+%d %B %Y')    # Used like an alias for today's date

# --- Output file name based on current user ---
OUTPUT="manifesto_$(whoami).txt"

echo "================================================================"
echo "         OPEN SOURCE MANIFESTO GENERATOR"
echo "         Linux Kernel Audit | Archie Ayush | 24BCE11081"
echo "================================================================"
echo ""
echo "  Answer three questions to generate your personal open source"
echo "  philosophy statement."
echo ""

# ---------------------------------------------------------------
# Interactive input using 'read'
# ---------------------------------------------------------------

# Question 1: A daily open source tool
read -p "  1. Name one open-source tool you use every day: " TOOL

# Question 2: What freedom means to them
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

# Question 3: Something they would build and share
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""

# ---------------------------------------------------------------
# Validate that none of the answers were left blank
# ---------------------------------------------------------------
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "  [ERROR] All three questions must be answered. Please re-run the script."
    exit 1
fi

# ---------------------------------------------------------------
# Compose the manifesto using string concatenation
# and write it to the output file with > and >>
# ---------------------------------------------------------------

# Write the header (overwrites any existing file with >)
echo "================================================================" > "$OUTPUT"
echo " OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo " Generated on: $TODAYS_DATE" >> "$OUTPUT"
echo " By: $(whoami) | Running kernel: $(uname -r)" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the personalised manifesto paragraph
echo "Every day, I rely on $TOOL — a tool that exists not because" >> "$OUTPUT"
echo "a corporation decided to sell it, but because someone chose" >> "$OUTPUT"
echo "to share it. To me, freedom means $FREEDOM. And that is exactly" >> "$OUTPUT"
echo "what the open source movement offers: not just free software," >> "$OUTPUT"
echo "but the freedom to understand, improve, and pass it on." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "The Linux Kernel is the most powerful example of this philosophy." >> "$OUTPUT"
echo "Millions of developers across the world have contributed to a" >> "$OUTPUT"
echo "single codebase — freely, openly, and collaboratively — because" >> "$OUTPUT"
echo "they believe that the tools of progress should belong to everyone." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Inspired by this, I commit to building $BUILD and releasing it" >> "$OUTPUT"
echo "under an open license — so that the next person who needs it" >> "$OUTPUT"
echo "doesn't have to start from zero." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Standing on the shoulders of giants, I choose to build in the open." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo " Signed: $(whoami) | $(hostname) | $TODAYS_DATE" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"

# ---------------------------------------------------------------
# Confirm and display the manifesto
# ---------------------------------------------------------------
echo "  [SUCCESS] Your manifesto has been saved to: $OUTPUT"
echo ""
echo "----------------------------------------------------------------"
cat "$OUTPUT"
echo "----------------------------------------------------------------"
echo ""
echo "================================================================"
echo "         End of Manifesto Generator"
echo "================================================================"
