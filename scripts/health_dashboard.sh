#!/bin/bash
#output_file=reports/health_report.log
echo "   "
echo "---------------"
echo "SYSTEM HEALTH DASHBOARD"
echo "---------------"
echo "                "
Date=$(date)
echo $Date
echo "                "
Host=$(hostname)
echo "Hostname:" " $Host"
echo "                "
Uptime=$(uptime | awk '{split ($3,a,":") ; print $2 " " a[1] "hours" " " a[2] "mins\n"}' | tr -d ',')
echo "System Uptime:" "$Uptime"
echo "                "
Memory_Usage=$(free -h | awk 'NR==2 {print "Total: " $2 "\nUsed: " $3  "\nFree:" $4}')
echo "Memory Usage:"
echo "$Memory_Usage"
echo "                "
Disk_Usage=$( df -h | awk ' $1 != "none" {printf "%-15s %-8s %8s %-8s  %-8s\n",  $1,$2,$3,$4,$5}' | column -t )
echo "Disk Usage:"
echo "$Disk_Usage"
echo "                "
Logged_Users=$( who | awk '{print $1}')
echo "Logged In Users:"
echo "$Logged_Users"
echo "     "
Top_Cpu_Processes=$( ps aux --sort=-%cpu |awk '{print $2 "  " $3 "  " $11}'| head -n 6 | column -t )
echo "Top CPU Processes:"
echo "$Top_Cpu_Processes"
echo "                "
Top_Memory_Processes=$( ps aux --sort=-%mem |awk '{print $2 "  " $4 "  " $11}'| head -n 6 | column -t )
echo "Top Memory Processes:"
echo "$Top_Memory_Processes"



