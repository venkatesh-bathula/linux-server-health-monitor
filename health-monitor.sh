#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPORT="$SCRIPT_DIR/health_report_$(date +%Y%m%d_%H%M%S).txt"
exec > >(tee "$REPORT") 2>&1


echo "==========================="
echo "Linux-Server-Health-Monitor"
echo "==========================="

echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "uptime: $(uptime -p)"

echo ""
echo "=============CPU Information=============="

echo "CPU Model:"
lscpu | grep "Model name"



echo "CPU Load Average:"
cat /proc/loadavg

echo ""
echo "=======Mempory information======="
 
free -h



echo ""
echo " ==========Disk information ========="
df -h /


echo ""
echo "========system  Status========="

uptime


echo ""
echo "=========TOP Process========"
ps aux --sort=-%mem  | head -6


echo ""
echo "===============Network Information ================"


ip -br addr


echo ""
echo "===========Network Connectivity========="

if ping -c 2 -W 2 8.8.8.8 >/dev/null 2>&1
then
echo " internet connectivity : Available "
else " internet connectivity : Not Avilable"
fi



echo ""
echo "==============DNS Connectivity=============="

if nslookup google.com  > /dev/null 2>&1
then
echo "DNS resolution successful"
else 
echo "DNS resoltion failure"
fi



echo ""
echo "==========Disk Health Alert========"

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

echo "current disk usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge 80 ];
then 
echo "WARNING: DIsk_usage is High!"
else
echo "Disk  status: normal"
fi




echo ""
echo "===========RAM Health Alert==========="


RAM_USAGE=$(free -m | awk 'NR==2 {printf "%.0f\n", ($3/$2)*100}')

echo "current RAM usage: ${RAM_USAGE}%"

if [ "$RAM_USAGE" -ge 80 ];then
echo "Warning: RAM usage is HIGH!"
else 
echo "RAM status: Normal"
fi




echo ""
echo  "===========CPU load Alert============="

Cpu_Load=$(awk '{print $1}' /proc/loadavg)

echo "current CPU load average: ${Cpu_Load}"

if [ -n "$Cpu_Load" ] && awk -v cpu_value="$Cpu_Load" 'BEGIN {exit !(cpu_value >= 2)}'
then
echo  "Warning: CPU load is High!"
else
echo "CPU load status: Normal"
fi



