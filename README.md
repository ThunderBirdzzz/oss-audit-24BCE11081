# OSS Audit — Linux Kernel
### Open Source Software Course | VIT | 2024

**Student:** Archie Ayush  
**Roll Number:** 24BCE11081  
**Software Audited:** Linux Kernel  
**License:** GNU General Public License v2 (GPL v2)

---

## About This Project

This repository is submitted as part of the **Open Source Audit** capstone project for the Open Source Software (NGMC) course. It contains five shell scripts that demonstrate practical Linux skills while exploring the Linux Kernel — the most influential open-source project in history.

---

## Scripts Overview

| Script | File | Description |
|--------|------|-------------|
| 1 | `script1_system_identity.sh` | Displays a system welcome screen with kernel version, user info, uptime, distro, and license message |
| 2 | `script2_package_inspector.sh` | Checks if kernel headers are installed; uses a case statement to print philosophy notes about FOSS packages |
| 3 | `script3_disk_permission_auditor.sh` | Loops through key system directories and reports permissions, owner, and disk usage; includes kernel-specific paths |
| 4 | `script4_log_analyzer.sh` | Reads a log file line-by-line, counts keyword occurrences, and prints the last 5 matching lines |
| 5 | `script5_manifesto_generator.sh` | Interactively asks 3 questions and generates a personalised open source philosophy statement saved to a .txt file |

---

## Requirements

- A Linux system (Ubuntu/Debian recommended, but all scripts support RPM-based systems too)
- Bash shell (version 4+)
- Standard Linux utilities: `uname`, `df`, `du`, `ls`, `grep`, `awk`, `cut`, `wc`, `date`
- No additional installations required for Scripts 1, 3, 4, 5
- Script 2 uses `dpkg` (Debian/Ubuntu) or `rpm` (RHEL/Fedora) — both are checked automatically

---

## How to Run

### Step 1 — Clone the repository

```bash
git clone https://github.com/<your-username>/oss-audit-24BCE11081.git
cd oss-audit-24BCE11081
```

### Step 2 — Make scripts executable

```bash
chmod +x *.sh
```

### Step 3 — Run each script

**Script 1: System Identity Report**
```bash
./script1_system_identity.sh
```

**Script 2: FOSS Package Inspector**
```bash
./script2_package_inspector.sh
```

**Script 3: Disk and Permission Auditor**
```bash
./script3_disk_permission_auditor.sh
```

**Script 4: Log File Analyzer**
```bash
# Basic usage (searches for 'error' by default)
./script4_log_analyzer.sh /var/log/syslog

# Custom keyword
./script4_log_analyzer.sh /var/log/kern.log kernel

# On RHEL/Fedora/CentOS
./script4_log_analyzer.sh /var/log/messages error
```

**Script 5: Open Source Manifesto Generator**
```bash
./script5_manifesto_generator.sh
# Follow the interactive prompts
# Output is saved as: manifesto_<username>.txt
```

---

## Shell Concepts Used

| Concept | Used In |
|---------|---------|
| Variables and command substitution `$()` | Script 1, 2, 3, 4, 5 |
| `if-then-else` conditionals | Script 2, 3, 4 |
| `case` statement | Script 2 |
| `for` loop with arrays | Script 3 |
| `while read` loop | Script 4 |
| Retry loop (do-while style) | Script 4 |
| `read` for interactive input | Script 5 |
| String concatenation | Script 5 |
| Writing to file with `>` and `>>` | Script 5 |
| Command-line arguments `$1`, `$2` | Script 4 |
| Pipes with `grep`, `awk`, `cut` | Script 2, 3, 4 |
| Alias concept (demonstrated via comment) | Script 5 |

---

## Project Report

The full project report PDF is submitted separately on the VITyarthi portal.

---

## License

These scripts are released under the MIT License. Feel free to use, modify, and share them.
