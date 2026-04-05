# 🛡️ SOC Home Lab

A comprehensive Security Operations Center (SOC) home lab environment for learning, detection engineering, and incident response practice.

## 📁 Repository Structure

```
soc-home-lab/
├── detection-rules/
│   ├── sigma/          # Sigma detection rules
│   └── yara/           # YARA malware signatures
├── playbooks/          # Incident response playbooks
├── scripts/
│   ├── setup/          # Lab environment setup scripts
│   └── monitoring/     # Log collection & monitoring scripts
├── logs/
│   └── samples/        # Sample log datasets for practice
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- A hypervisor: VirtualBox (free) or VMware Workstation
- Minimum 16GB RAM, 100GB disk space
- Linux host recommended (Ubuntu 22.04+)

### 1. Clone the Repository
```bash
git clone https://github.com/YOUR_USERNAME/soc-home-lab.git
cd soc-home-lab
```

### 2. Run the Setup Script
```bash
chmod +x scripts/setup/install_lab.sh
sudo ./scripts/setup/install_lab.sh
```

### 3. Start Monitoring
```bash
chmod +x scripts/monitoring/start_monitoring.sh
sudo ./scripts/monitoring/start_monitoring.sh
```

## 🧱 Lab Components

| Component | Purpose | Default Port |
|-----------|---------|-------------|
| **Wazuh SIEM** | Log ingestion & alerting | 5601 |
| **Elastic Stack** | Search & dashboards | 9200 / 5601 |
| **Suricata** | Network IDS | - |
| **TheHive** | Case management | 9000 |
| **Cortex** | Threat intelligence | 9001 |
| **MISP** | IOC sharing | 443 |

## 📚 Learning Resources

- [MITRE ATT&CK Framework](https://attack.mitre.org/)
- [Sigma Rules Repository](https://github.com/SigmaHQ/sigma)
- [YARA Documentation](https://yara.readthedocs.io/)
- [Elastic SIEM Guide](https://www.elastic.co/guide/en/security/current/index.html)

## 📂 Contents

### Detection Rules
- **Sigma**: Platform-agnostic detection rules convertible to Splunk, Elastic, QRadar, and more
- **YARA**: Binary pattern matching rules for malware identification

### Playbooks
Step-by-step incident response guides for common attack scenarios:
- Phishing Investigation
- Ransomware Response
- Brute Force Detection
- Lateral Movement Analysis

### Scripts
- **Setup**: Automated installation of SIEM, IDS, and supporting tools
- **Monitoring**: Log collection agents and alerting scripts

### Sample Logs
Realistic log datasets for detection rule testing and analyst training.

## ⚠️ Disclaimer

This lab is for **educational purposes only**. Only deploy in isolated environments. Never use these techniques against systems you don't own or have explicit permission to test.

## 📜 License

MIT License — see [LICENSE](LICENSE) for details.
