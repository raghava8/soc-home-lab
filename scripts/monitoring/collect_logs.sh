#!/bin/bash
# SOC Home Lab - Log Collection Script
# Description: Collects and archives logs from common sources

LOG_DIR="/var/log/soc-lab"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
mkdir -p "$LOG_DIR"

echo "[$(date)] Starting log collection..."

cp /var/log/auth.log                 "$LOG_DIR/auth_${TIMESTAMP}.log"      2>/dev/null && echo "[OK] Auth logs collected"          || echo "[SKIP] auth.log not found"
cp /var/log/suricata/fast.log        "$LOG_DIR/suricata_${TIMESTAMP}.log"  2>/dev/null && echo "[OK] Suricata alerts collected"    || echo "[SKIP] suricata fast.log not found"
cp /var/log/suricata/eve.json        "$LOG_DIR/suricata_eve_${TIMESTAMP}.json" 2>/dev/null && echo "[OK] Suricata EVE JSON collected" || true
cp /var/log/syslog                   "$LOG_DIR/syslog_${TIMESTAMP}.log"    2>/dev/null && echo "[OK] Syslog collected"             || echo "[SKIP] syslog not found"
cp /var/log/kern.log                 "$LOG_DIR/kern_${TIMESTAMP}.log"      2>/dev/null && echo "[OK] Kernel log collected"         || true

tar -czf "$LOG_DIR/logs_${TIMESTAMP}.tar.gz" "$LOG_DIR"/*.log "$LOG_DIR"/*.json 2>/dev/null || true

echo "[$(date)] Collection complete. Archive: $LOG_DIR/logs_${TIMESTAMP}.tar.gz"
