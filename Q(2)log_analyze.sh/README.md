#nano system.log
Explanation:
This command is used to create the log file.
# chmod 644 system.log
Explanation:
This ensures the log file is readable by the script.
# nano log_script.sh
EXPLINATION:
Creates a file named log_script.sh
# ./log_analyze.sh system.log
executes the file with system.log file as argument
# Output:
Total Entries: 5
INFO: 1
WARNING: 1
ERROR: 2
Most Recent ERROR:
2025-01-12 10:17:10 ERROR Network timeout

The script successfully analyzes the log file, counts log levels, identifies the latest error, and generates a summary report.
