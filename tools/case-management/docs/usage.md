# SOC Case Management Tool — Usage Guide

## Overview

The SOC Case Management Tool is a single-file, browser-based ticketing system for tracking security incidents in your home lab or small SOC environment.

---

## Case Fields

| Field | Description | Required |
|-------|-------------|----------|
| Title | Short description of the incident | Yes |
| Severity | Critical / High / Medium / Low | Yes |
| Status | Open / In Progress / Closed | Yes |
| Incident Type | Phishing, Ransomware, Brute Force, etc. | Yes |
| Assigned Analyst | Name of the analyst handling the case | No |
| Source IP / IOC | Indicator of Compromise (IP, domain, hash, email) | No |
| Affected System | Hostname or system identifier | No |
| Description | Full incident narrative and findings | No |
| MITRE ATT&CK | Technique ID and name (e.g. T1566.001) | No |

---

## Severity Guide

| Severity | When to use |
|----------|------------|
| **Critical** | Active breach, ransomware, domain compromise, lateral movement to DC |
| **High** | Confirmed malware, brute force success, data exfiltration attempt |
| **Medium** | Suspicious activity under investigation, phishing with no click |
| **Low** | Policy violations, informational alerts, closed/resolved events |

---

## Status Workflow

```
[Open] → [In Progress] → [Closed]
```

- **Open** — Case created, not yet assigned or investigated
- **In Progress** — Actively being investigated by an analyst
- **Closed** — Resolved, remediated, or determined to be a false positive

---

## MITRE ATT&CK Reference

Common techniques to use in the MITRE field:

| Technique ID | Name | Use For |
|-------------|------|---------|
| T1566.001 | Spearphishing Attachment | Phishing with malicious attachment |
| T1566.002 | Spearphishing Link | Phishing with malicious link |
| T1110.001 | Password Guessing | Brute force attacks |
| T1021.001 | Remote Desktop Protocol | RDP-based lateral movement |
| T1059.001 | PowerShell | Malicious PowerShell execution |
| T1204.002 | Malicious File | User executing malicious file |
| T1078 | Valid Accounts | Credential-based access |
| T1486 | Data Encrypted for Impact | Ransomware |
| T1071.001 | Web Protocols | C2 over HTTP/HTTPS |

Full reference: https://attack.mitre.org/

---

## Keyboard Shortcuts

| Key | Action |
|-----|--------|
| `Esc` | Close any open modal |

---

## Data Management

### Backing up cases
Click **Export JSON** regularly to save a backup of all cases. Store these exports in your `soc-home-lab` repository for a full audit trail.

### Restoring cases
Open browser DevTools (F12) → Console → paste:
```javascript
localStorage.setItem('soc_cases', JSON.stringify([/* your JSON array */]));
location.reload();
```

### Clearing all cases
```javascript
localStorage.removeItem('soc_cases');
location.reload();
```
