#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Archie Ayush | Roll: 24BCE11081
# Course: Open Source Software
# Description: Loops through key Linux directories and reports
#              their size, owner, and permissions. Also checks
#              kernel-specific config and log directories.
# ============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/boot" "/lib/modules")

echo "================================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "         Linux Kernel Audit | Archie Ayush | 24BCE11081"
echo "================================================================"
echo ""
printf "  %-20s %-20s %-10s\n" "DIRECTORY" "PERMISSIONS (user:group)" "SIZE"
echo "  ------------------------------------------------------------"

# ---------------------------------------------------------------
# for loop: iterate over each directory in the DIRS array
# ---------------------------------------------------------------
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner user, and owner group using awk
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')

        # Get human-readable directory size; suppress permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted output
        printf "  %-20s %-20s %-10s\n" "$DIR" "$PERMS $OWNER:$GROUP" "${SIZE:-N/A}"
    else
        # Directory does not exist on this system
        printf "  %-20s %-20s\n" "$DIR" "[does not exist]"
    fi
done

echo ""
echo "----------------------------------------------------------------"
echo "  KERNEL-SPECIFIC DIRECTORY CHECK"
echo "----------------------------------------------------------------"
echo ""

# ---------------------------------------------------------------
# Check kernel-specific directories that are relevant to our audit
# ---------------------------------------------------------------
KERNEL_DIRS=("/boot" "/lib/modules/$(uname -r)" "/proc/sys/kernel" "/usr/src")

for KDIR in "${KERNEL_DIRS[@]}"; do
    if [ -d "$KDIR" ]; then
        KPERMS=$(ls -ld "$KDIR" | awk '{print $1, $3, $4}')
        echo "  [EXISTS]  $KDIR"
        echo "            Permissions: $KPERMS"
    else
        echo "  [MISSING] $KDIR — not found on this system"
    fi
    echo ""
done

echo "----------------------------------------------------------------"
echo "  KERNEL CONFIG FILE CHECK"
echo "----------------------------------------------------------------"
echo ""

# ---------------------------------------------------------------
# Check if the running kernel's config file is accessible
# ---------------------------------------------------------------
KCONFIG="/boot/config-$(uname -r)"

if [ -f "$KCONFIG" ]; then
    KPERMS=$(ls -l "$KCONFIG" | awk '{print $1, $3, $4}')
    KSIZE=$(du -sh "$KCONFIG" | cut -f1)
    echo "  Kernel config found: $KCONFIG"
    echo "  Permissions : $KPERMS"
    echo "  Size        : $KSIZE"
    echo ""
    echo "  Sample kernel build options:"
    # Show a few interesting config entries (grep for common ones)
    grep -E "^CONFIG_(MODULES|SMP|PREEMPT|HZ)=" "$KCONFIG" 2>/dev/null | head -5 | sed 's/^/  /'
else
    echo "  Kernel config file not found at $KCONFIG"
    echo "  (This is normal on minimal or cloud systems.)"
fi

echo ""
echo "================================================================"
echo "         End of Disk and Permission Auditor"
echo "================================================================"
