#!/bin/bash
output_file=reports/health_report.log
echo "   " >> "$output_file"
echo "---------------" >> "$output_file"
echo "SYSTEM HEALTH DASHBOARD" >> "$output_file"
echo "---------------"  >> "$output_file"
echo "                "  >> "$output_file"
Date=$(date)
echo $Date >> "$output_file"
echo "                " >> "$output_file"
Host=$(hostname)
echo "Hostname:" " $Host" >> "$output_file"
echo "                " >> "$output_file"
Uptime=$(uptime | awk '{split ($3,a,":") ; print $2 " " a[1] "hours" " " a[2] "mins\n"}' | tr -d ',')
echo "System Uptime:" "$Uptime" >> "$output_file"
echo "                " >> "$output_file"
Memory_Usage=$(free -h | awk 'NR==2 {print "Total: " $2 "\nUsed: " $3  "\nFree:" $4}')
echo "Memory Usage:" >> "$output_file"
echo "$Memory_Usage" >> "$output_file"
echo "                " >> "$output_file"
Disk_Usage=$( df -h | awk ' $1 != "none" {printf "%-15s %-8s %8s %-8s  %-8s\n",  $1,$2,$3,$4,$5}' | column -t )
echo "Disk Usage:" >> "$output_file"
echo "$Disk_Usage" >> "$output_file"
echo "                " >> "$output_file"
Logged_Users=$( who | awk '{print $1}')
echo "Logged In Users:" >> "$output_file"
echo "$Logged_Users" >> "$output_file"
echo "     "  >> "$output_file"
Top_Cpu_Processes=$( ps aux --sort=-%cpu |awk '{print $2 "  " $3 "  " $11}'| head -n 6 | column -t )
echo "Top CPU Processes:"  >> "$output_file"
echo "$Top_Cpu_Processes" >> "$output_file"
echo "                " >> "$output_file"
Top_Memory_Processes=$( ps aux --sort=-%mem |awk '{print $2 "  " $4 "  " $11}'| head -n 6 | column -t )
echo "Top Memory Processes:" >> "$output_file"
echo "$Top_Memory_Processes" >> "$output_file"



