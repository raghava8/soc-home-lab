#!/bin/bash
# SOC Home Lab - Start Monitoring Stack
# Description: Starts all monitoring services and verifies health

set -euo pipefail
BLUE='\033[0;34m'; GREEN='\033[0;32m'; RED='\033[0;31m'; NC='\033[0m'
log_info()    { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[OK]${NC} $1"; }
log_error()   { echo -e "${RED}[ERROR]${NC} $1"; }

log_info "Starting SOC monitoring stack..."

log_info "Starting Elastic Stack..."
docker-compose -f /opt/elastic-stack/docker-compose.yml up -d
sleep 10

if curl -s http://localhost:9200/_cluster/health | grep -qE '"status":"(green|yellow)"'; then
    log_success "Elasticsearch is healthy."
else
    log_error "Elasticsearch health check failed. Check: docker logs elasticsearch"
fi

log_info "Starting Suricata..."
systemctl start suricata && log_success "Suricata started." || log_error "Suricata failed to start."

if systemctl list-units --type=service 2>/dev/null | grep -q filebeat; then
    systemctl start filebeat && log_success "Filebeat started."
fi

echo ""
echo "┌──────────────────────────────────────┐"
echo "│      Running Containers              │"
echo "├──────────────────────────────────────┤"
docker ps --format "│  {{.Names}}: {{.Status}}"
echo "└──────────────────────────────────────┘"
echo ""
log_info "Kibana: http://localhost:5601"
log_info "Suricata alerts: /var/log/suricata/fast.log"
