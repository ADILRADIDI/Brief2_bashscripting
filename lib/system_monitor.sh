#!/bin/bash
# System monitoring functions for SysMonitor-Pro
# Add system monitoring logic here

monitor_cpu_usage(){
   top -l 1 | grep "CPU usage"
   top -l 1 | grep "CPU usage" | awk '{print 100 - $7"%"}'
}

# 
monitor_memory_usage() {
    top -l 2 | grep PhysMem
    echo "---------------------------"
    top -l 1 | grep PhysMem | awk '{print $2 " used, " $6 " free"}'
    echo "---------------------------"
    vm_stat | grep "Pages free" | awk '{print $3*4096/1024/1024 " MB free"}'
}

monitor_disk_space(){
    df -h
}


monitor_system_load(){
    uptime
    echo "---------------------------"
    uptime | awk -F'load averages: ' '{print $2}'
    echo "---------------------------"
    ps aux | wc -l
}






run_system_monitor(){
    monitor_cpu_usage
    monitor_memory_usage
    monitor_disk_space
    monitor_system_load


 
}
# echo "$(run_system_monitor)"