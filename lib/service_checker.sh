#!/bin/bash
# Service checking functions for SysMonitor-Pro
# Add service checking logic here
# check_critical_services()   # Vérification services critiques
# restart_failed_service()    # Redémarrage automatique
# check_service_logs()        # Analyse logs d'erreur
# validate_service_config()   # Validation configuration



check_critical_services(){
    # systemctl list-units --type=service --state=failed
    launchctl list | grep -v "0"
}

restart_failed_service(){
    local service_name=$1
    sudo launchctl kickstart -k system/$service_name
    sudo systemctl restart $service_name
}

check_service_logs(){
    # for see logs use 
    # tail -n 100 /var/log/system.log | grep "error"
    # journalctl -p error

    # for my mac   --predicate = where in sql + li fiha error + info dyl log + last 1 hour
    log show --predicate 'eventMessage contains "error"' --info --last 1h
}

# validate_service_config(){
#     local service_name=$1
#     sudo launchctl is-active $service_name
#     # sudo systemctl status $service_name
# }

validate_service_config() {
    echo "=== Validation de la configuration des services ==="
    local service_name="$1"
    sudo systemctl is-active "${service_name}" && echo "Le service ${service_name} est actif. " || echo "Le service ${service_name} n'est pas actif. "
    echo ""
}

run_service_checker(){
    check_critical_services
    restart_failed_service
    check_service_logs
    validate_service_config php


}

