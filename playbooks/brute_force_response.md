# Brute Force Attack Response Playbook

**Severity**: Medium–High | **MITRE ATT&CK**: T1110 | **Last Updated**: 2024-06-01

---

## 1. Detection

Common detection sources:
- SIEM alert: >10 failed logins in 5 minutes from a single IP
- Linux: `/var/log/auth.log` — "Failed password"
- Windows: Event ID 4625 (failed logon)
- Suricata rule SID 2001219

---

## 2. Analysis

- [ ] Identify source IP(s)
- [ ] Identify targeted account(s) and service (SSH, RDP, VPN, Web App)
- [ ] Check if any login succeeded — Event ID 4624 / "Accepted" in auth.log
- [ ] Look up source IP in threat intel (AbuseIPDB, VirusTotal)
- [ ] Distributed? Multiple IPs = possible credential stuffing campaign

---

## 3. Containment

- [ ] Block source IP(s) at firewall/WAF
- [ ] Lock targeted account(s) temporarily
- [ ] **If successful login detected**: escalate severity, treat as full compromise

---

## 4. Hardening Actions

- [ ] Enforce MFA on targeted service
- [ ] Implement account lockout policy (e.g. 5 attempts → 30min lockout)
- [ ] Rate-limit authentication endpoints
- [ ] Enable geo-blocking if appropriate
- [ ] Review exposed services — is SSH/RDP exposed to the internet?

---

## 5. Recovery & Monitoring

- [ ] Unlock accounts after IP block confirmed
- [ ] Force password reset for targeted accounts
- [ ] Monitor for 48 hours for repeat attempts from new IPs
