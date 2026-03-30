#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Archie Ayush | Roll: 24BCE11081
# Course: Open Source Software
# Description: Checks if a package is installed, displays
#              version info, and prints a philosophy note
#              using a case statement.
# ============================================================

# --- Target package: linux kernel tools (uname is always present) ---
# We check for 'linux-headers' or fall back to uname-based detection
PACKAGE="linux-headers-$(uname -r)"   # Dynamic package name based on running kernel

echo "================================================================"
echo "         FOSS PACKAGE INSPECTOR"
echo "================================================================"
echo ""

# ---------------------------------------------------------------
# Check if the kernel headers package is installed (apt/dpkg)
# ---------------------------------------------------------------
if dpkg -l "$PACKAGE" &>/dev/null; then
    # Package found — display version and license info
    echo "  [FOUND] $PACKAGE is installed on this system."
    echo ""
    echo "  Package Details:"
    dpkg -l "$PACKAGE" | grep -E "^ii" | awk '{printf "  Version  : %s\n  Arch     : %s\n", $3, $4}'
    echo "  License  : GPL v2"

elif rpm -q "$PACKAGE" &>/dev/null; then
    # RPM-based system (RHEL, Fedora, CentOS)
    echo "  [FOUND] $PACKAGE is installed (RPM system)."
    echo ""
    rpm -qi "$PACKAGE" | grep -E "Version|License|Summary"

else
    # Package not found — but the kernel itself is always running
    echo "  [NOTE] Kernel headers package '$PACKAGE' not found via package manager."
    echo "  However, the Linux Kernel IS running on this system."
    echo ""
    echo "  Running Kernel Version : $(uname -r)"
    echo "  Kernel Release         : $(uname -v)"
fi

echo ""
echo "----------------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTES"
echo "----------------------------------------------------------------"
echo ""

# ---------------------------------------------------------------
# Case statement: prints a philosophy note based on package name
# ---------------------------------------------------------------
# We extract a simplified keyword to match against known software
KEYWORD="linux"   # Default to linux for our audit

case $KEYWORD in
    linux)
        # Linux Kernel
        echo "  Linux Kernel:"
        echo "  Linus Torvalds started Linux in 1991 as a personal project."
        echo "  Licensed under GPL v2, every change to the kernel must be"
        echo "  shared openly — no company can close it off."
        ;;
    httpd | apache)
        # Apache HTTP Server
        echo "  Apache HTTP Server:"
        echo "  The web server that built the open internet. Licensed under"
        echo "  Apache 2.0, it allows commercial use without share-alike."
        ;;
    mysql)
        # MySQL Database
        echo "  MySQL:"
        echo "  Open source at the heart of millions of apps. Its dual"
        echo "  license (GPL + commercial) shows the tension between"
        echo "  community freedom and corporate sustainability."
        ;;
    firefox)
        # Firefox Browser
        echo "  Firefox:"
        echo "  A browser built by a nonprofit to keep the web open."
        echo "  Mozilla's MPL 2.0 license allows file-level open source"
        echo "  while still permitting proprietary modules."
        ;;
    vlc)
        # VLC Media Player
        echo "  VLC:"
        echo "  Built by students in Paris who just wanted to stream video."
        echo "  LGPL licensed, it became the most universally compatible"
        echo "  media player ever made."
        ;;
    git)
        # Git Version Control
        echo "  Git:"
        echo "  Linus built Git in 2005 when BitKeeper (a proprietary tool)"
        echo "  withdrew its free license. GPL v2 ensures Git itself will"
        echo "  never be locked away."
        ;;
    python)
        # Python
        echo "  Python:"
        echo "  Shaped entirely by its community through PEPs, Python's"
        echo "  PSF license is permissive enough for commercial use while"
        echo "  keeping the language itself free and open."
        ;;
    *)
        # Unknown package
        echo "  $KEYWORD: No philosophy note found for this package."
        echo "  Consider looking up its license at spdx.org/licenses"
        ;;
esac

echo ""
echo "================================================================"
echo "         End of FOSS Package Inspector"
echo "================================================================"
