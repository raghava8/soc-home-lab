# Ransomware Incident Response Playbook

**Severity**: CRITICAL | **MITRE ATT&CK**: T1486 | **Last Updated**: 2024-06-01

---

## CRITICAL: First 15 Minutes

> **DO NOT** reboot infected machines (destroys forensic evidence)  
> **DO NOT** pay the ransom without management/legal approval  
> **IMMEDIATELY** isolate infected hosts from the network

---

## 1. Detection Triggers

- Files with unknown/changed extensions (.locked, .encrypted, .crypt)
- Ransom note files (README.txt, HOW_TO_DECRYPT.html)
- VSS/backup deletion commands in logs
- Mass encryption activity on file servers
- Unusual processes: vssadmin, bcdedit, wbadmin

---

## 2. Containment (Minutes 1–30)

- [ ] Disconnect infected hosts from network (pull cable or disable NIC)
- [ ] Block affected IP ranges at core switch/firewall
- [ ] Disable wireless for affected VLANs
- [ ] Isolate file servers and NAS devices
- [ ] Take memory dump before powering off:
  ```bash
  # Linux
  sudo avml /external/drive/memory.lime
  # Windows: use WinPmem or Magnet RAM Capture
  ```
- [ ] Export relevant event logs immediately

---

## 3. Identification

- [ ] Identify ransomware family: https://id-ransomware.malwarehunterteam.com/
- [ ] Determine patient zero (first infected host)
- [ ] Establish infection timeline
- [ ] Identify attack vector (phishing, RDP, vulnerability exploitation)
- [ ] Scope blast radius — which systems/data are affected?

---

## 4. Eradication

- [ ] Reimage all infected systems (do not attempt cleaning)
- [ ] Patch the exploited vulnerability
- [ ] Reset ALL domain accounts (assume credentials compromised)
- [ ] Harden RDP, SMB, and exposed services
- [ ] Deploy EDR/AV with updated signatures

---

## 5. Recovery

- [ ] Restore from last known-good backups (verify backup integrity first!)
- [ ] Prioritise systems by business criticality
- [ ] Validate data integrity post-restore
- [ ] Monitor restored systems for 30 days

---

## 6. Post-Incident

- [ ] Root cause analysis
- [ ] Lessons learned document
- [ ] Update backup and DR procedures
- [ ] Regulatory notification if PII was exposed (GDPR: 72-hour window)
- [ ] Threat hunt for persistence mechanisms
