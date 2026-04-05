#!/bin/bash
# =============================================================================
# SOC Home Lab - Automated Setup Script
# Description: Installs and configures core SOC lab components
# Author: SOC Home Lab
# Usage: sudo ./install_lab.sh
# Requirements: Ubuntu 22.04+, 16GB RAM, 100GB disk
# =============================================================================

set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; NC='\033[0m'
log_info()    { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[OK]${NC} $1"; }
log_warn()    { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

[[ $EUID -ne 0 ]] && log_error "This script must be run as root (sudo ./install_lab.sh)"
command -v apt &>/dev/null || log_error "This script requires apt (Ubuntu/Debian only)."

echo ""
echo "╔═══════════════════════════════════════╗"
echo "║       SOC Home Lab Setup v1.0         ║"
echo "╚═══════════════════════════════════════╝"
echo ""

# System update
log_info "Updating system packages..."
apt update && apt upgrade -y
log_success "System updated."

# Dependencies
log_info "Installing dependencies..."
apt install -y curl wget git docker.io docker-compose jq net-tools \
    tcpdump suricata python3 python3-pip unzip gnupg2
log_success "Dependencies installed."

# Docker
log_info "Enabling Docker..."
systemctl enable --now docker
usermod -aG docker "${SUDO_USER:-$USER}" 2>/dev/null || true
log_success "Docker enabled."

# Elastic Stack
log_info "Deploying Elastic Stack (Elasticsearch + Kibana)..."
mkdir -p /opt/elastic-stack
cat > /opt/elastic-stack/docker-compose.yml << 'COMPOSE'
version: '3.8'
services:
  elasticsearch:
    image: docker.elastic.co/elasticsearch/elasticsearch:8.13.0
    container_name: elasticsearch
    environment:
      - discovery.type=single-node
      - xpack.security.enabled=false
      - "ES_JAVA_OPTS=-Xms1g -Xmx1g"
    ports:
      - "9200:9200"
    volumes:
      - esdata:/usr/share/elasticsearch/data
    restart: unless-stopped

  kibana:
    image: docker.elastic.co/kibana/kibana:8.13.0
    container_name: kibana
    ports:
      - "5601:5601"
    environment:
      - ELASTICSEARCH_HOSTS=http://elasticsearch:9200
    depends_on:
      - elasticsearch
    restart: unless-stopped

volumes:
  esdata:
COMPOSE
docker-compose -f /opt/elastic-stack/docker-compose.yml up -d
log_success "Elastic Stack deployed."

# Suricata
log_info "Configuring Suricata IDS..."
suricata-update
systemctl enable --now suricata
log_success "Suricata configured."

# Sigma CLI
log_info "Installing sigma-cli..."
pip3 install sigma-cli
log_success "sigma-cli installed."

echo ""
echo "╔═══════════════════════════════════════════════════╗"
echo "║           Setup Complete!                         ║"
echo "╠═══════════════════════════════════════════════════╣"
echo "║  Kibana:          http://localhost:5601           ║"
echo "║  Elasticsearch:   http://localhost:9200           ║"
echo "║  Suricata Logs:   /var/log/suricata/              ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""
log_warn "Log out and back in for Docker group membership to take effect."
