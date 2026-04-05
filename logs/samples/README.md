# Sample Logs

Sample log files for detection rule testing and analyst training. All data is synthetic.

| File | Description | Use Case |
|------|-------------|----------|
| `sample_auth_log.log` | Linux SSH brute force + normal auth entries | Test SSH brute force Sigma rules |
| `sample_suricata_alerts.json` | Suricata IDS alerts in EVE JSON format | Ingest into Elastic, practice KQL queries |

## Quick Tests

### Detect brute force from auth log
```bash
grep "Failed password" logs/samples/sample_auth_log.log \
  | awk '{print $11}' | sort | uniq -c | sort -rn
```

### Pretty-print Suricata alerts
```bash
cat logs/samples/sample_suricata_alerts.json | python3 -m json.tool
```

### Ingest Suricata alerts into Elasticsearch
```bash
while IFS= read -r line; do
  curl -s -X POST "localhost:9200/suricata-alerts/_doc" \
       -H "Content-Type: application/json" \
       -d "$line" > /dev/null
done < logs/samples/sample_suricata_alerts.json
echo "Done."
```
