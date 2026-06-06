#!/bin/bash
#output_file=reports/health_report.log
echo "   "
echo "---------------"
echo "SYSTEM HEALTH DASHBOARD"
echo "---------------"
Date=$(date)
echo $Date
Host=$(hostname)
echo "Hostname:" " $Host"
Uptime=$(uptime | awk '{print $2 " " $3 " " $4}' | cut -d , -f1)
echo "System Uptime:" "$Uptime"


