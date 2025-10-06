#!/bin/bash
# Process management functions for SysMonitor-Pro
# Add process management logic here
# list_top_processes()        # Top 10 processus consommateurs
# find_zombie_processes()     # Détection processus zombies
# monitor_specific_process()  # Surveillance processus critique
# kill_problematic_process()  # Arrêt sécurisé de processus

list_top_processes(){
    ps aux | head -n 11
    # ps aux --sort=-%cpu | head -n 11
}

find_zombie_processes(){
    ps aux | awk '$8 == "Z" { print $0 }'
}

monitor_specific_process(){
    process_name="$1"
    if pgrep -x "$process_name" > /dev/null; then
        echo "Process $process_name is running"
    else 
        echo "Process $process_name is not running"
    fi
}

kill_problematic_process(){
    local process_name="$1"
    pkill -f "$process_name"
    if [ $? -eq 0 ]; then
        echo "Process $process_name has been terminated."
    else
        echo "Failed to terminate process $process_name or it was not running."
    fi
}




run_process_manager(){
    list_top_processes
    find_zombie_processes
    monitor_specific_process
    kill_problematic_process
}


