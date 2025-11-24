# Log Analysis Automation Script

This project provides a Bash script that analyzes log files for specific error patterns and generates a structured report. It is designed for system monitoring, audit support, and DevOps practice scenarios.

---

## Overview

The script scans all `.log` files updated in the last 48 hours and checks for the following error patterns:

- ERROR  
- FATAL  
- CRITICAL  

For each log file, it:
1. Lists occurrences of each pattern  
2. Counts the total number of matches  
3. Flags any pattern with more than 10 occurrences  
4. Saves a complete report to a defined output file  

---

## Directory Structure

