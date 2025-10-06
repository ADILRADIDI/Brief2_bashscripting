#!/bin/bash
# Network utility functions for SysMonitor-Pro
# Add network utility logic here
# check_network_connectivity()  # Test connectivité internet
# monitor_network_interfaces()  # État interfaces réseau
# check_open_ports()           # Scan des ports ouverts
# monitor_network_traffic()    # Analyse du trafic réseau



check_network_connectivity(){
    ping www.google.com -c 4
}


monitor_network_interfaces(){
    # ifconfig en3
    ifconfig
    # netstat
}

check_open_ports(){
    netstat -an | grep LISTEN
}

monitor_network_traffic(){
    traceroute www.google.com
}


run_network_utils(){
    check_network_connectivity
    monitor_network_interfaces
    check_open_ports      
    monitor_network_traffic

}
