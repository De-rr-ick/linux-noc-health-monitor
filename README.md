# Linux NOC Health Monitor & Log Triage Automation

A lightweight Bash monitoring and log-triage utility built to automate Tier-1/Tier-2 Network Operations Center (NOC) health checks and root-cause incident isolation on Linux systems.

## Key Capabilities
- **Automated Resource Auditing:** Captures CPU load averages (`uptime`), RAM utilization (`free`), and disk capacity (`df`) into a timestamped diagnostic report.
- **Log Triage Pipeline:** Parses application/server logs using Unix text-processing streams (`grep`, `cut`, `sort`, `uniq`) to rank recurring failure signatures by frequency.
- **Threshold Alerting & Exit Codes:** Supports custom log path arguments and returns standard monitoring exit codes (`0` OK, `1` Missing File, `2` Threshold Exceeded) for integration with cron jobs or external alerting agents.

## Usage
```bash
# Run with default sample log (logs/server.log)
./health_check.sh

# Run against a custom log path and output file
./health_check.sh /var/log/syslog custom_report.txt
```
