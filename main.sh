#!/usr/bin/env bash
set -u
set -o pipefail

# Minimal orchestrator for SysMonitor-Pro
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_DIR="$BASE_DIR/logs"
REPORT_DIR="$BASE_DIR/reports"
LIB_DIR="$BASE_DIR/lib"
CONFIG_DIR="$BASE_DIR/config"

mkdir -p "$LOG_DIR" "$REPORT_DIR"

LOG_FILE="$LOG_DIR/sysmonitor.log"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [INFO] Starting SysMonitor run" | tee -a "$LOG_FILE"

# source libs if they exist
for f in "$LIB_DIR"/*.sh; do
    [[ -f "$f" ]] && source "$f"
done

# helper to run a function if available and capture output
run_if_exists(){
    local fn="$1"
    shift || true
    if declare -F "$fn" >/dev/null 2>&1; then
        echo "--- Output of $fn ---" >&2
        # run and capture output
        if output="$($fn "$@" 2>&1)"; then
            echo "$output"
            echo "[$(date '+%Y-%m-%d %H:%M:%S')] [INFO] $fn completed" >> "$LOG_FILE"
        else
            echo "$output"
            echo "[$(date '+%Y-%m-%d %H:%M:%S')] [ERROR] $fn failed" >> "$LOG_FILE"
        fi
    else
        echo "(skipped) $fn not present"
    fi
}

NOW=$(date +%Y%m%d_%H%M%S)
REPORT_FILE="$REPORT_DIR/system_report_$NOW.html"

echo "Collecting system metrics..."
cpu_section=$(run_if_exists run_system_monitor || true)
proc_section=$(run_if_exists run_process_manager || true)
service_section=$(run_if_exists run_service_checker || true)
net_section=$(run_if_exists run_network_utils || true)

cat > "$REPORT_FILE" <<EOF
<!doctype html>
<html>
<head><meta charset="utf-8"><title>SysMonitor Pro - Report $NOW</title>
<style>body{font-family:Arial;margin:20px}pre{background:#f7f7f7;padding:10px;border:1px solid #ddd}</style>
</head>
<body>
  <h1>SysMonitor Pro - Report</h1>
  <p>Generated: $(date)</p>
  <h2>System Metrics</h2>
  <pre>$(echo "$cpu_section" | sed 's/</\&lt;/g')</pre>

  <h2>Processes</h2>
  <pre>$(echo "$proc_section" | sed 's/</\&lt;/g')</pre>

  <h2>Services</h2>
  <pre>$(echo "$service_section" | sed 's/</\&lt;/g')</pre>

  <h2>Network</h2>
  <pre>$(echo "$net_section" | sed 's/</\&lt;/g')</pre>
</body>
</html>
EOF

echo "[$(date '+%Y-%m-%d %H:%M:%S')] [INFO] Report generated: $REPORT_FILE" | tee -a "$LOG_FILE"
echo "Done. Report: $REPORT_FILE"

exit 0
```bash
# main.sh - Script principal avec orchestration
source "$(dirname "$0")/lib/logger.sh"
source "$(dirname "$0")/lib/system_monitor.sh"
source "$(dirname "$0")/config/settings.conf"

main() {
    log_info "Début monitoring SysMonitor Pro"

    # Validation environnement
    validate_prerequisites || exit 1

    # Modules de surveillance
    run_system_monitoring
    run_process_monitoring
    run_service_monitoring
    run_network_monitoring

    # Génération rapport
    generate_system_report

    log_success "Monitoring terminé avec succès"
}

# Gestion d'erreurs avec trap (Séance 2)
cleanup() {
    log_info "Nettoyage en cours..."
    [[ -n "$TEMP_DIR" ]] && rm -rf "$TEMP_DIR"
    exit $?
}
trap cleanup EXIT INT TERM

main "$@"
```