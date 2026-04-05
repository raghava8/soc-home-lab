# Phishing Investigation Playbook

**Severity**: Medium–High | **MITRE ATT&CK**: T1566 (Phishing) | **Last Updated**: 2024-06-01

---

## 1. Detection & Triage

- [ ] Record: sender, recipient(s), subject, timestamp, message ID
- [ ] Assign severity (Low / Medium / High / Critical)
- [ ] Did any user click a link or open an attachment?
- [ ] How many users received the email?
- [ ] Does the sender domain spoof a trusted entity?

---

## 2. Containment

- [ ] Quarantine the email from all mailboxes
  ```bash
  # Exchange Online (PowerShell)
  Search-UnifiedAuditLog -StartDate <date> -EndDate <date> -Operations "Send"
  New-ComplianceSearchAction -SearchName "PhishSearch" -Purge -PurgeType SoftDelete
  ```
- [ ] Block sender domain/IP at email gateway
- [ ] If link was clicked: isolate affected endpoint(s)
- [ ] Reset credentials for affected user(s)

---

## 3. Analysis

### Email Header Analysis
- [ ] Extract full email headers
- [ ] Check SPF, DKIM, DMARC alignment
- [ ] Trace originating IP via MXToolbox
- [ ] Look for Reply-To mismatch, X-Originating-IP anomalies

### URL/Link Analysis
- [ ] Submit URL to VirusTotal, URLScan.io
- [ ] Check domain registration date (recently registered = suspicious)
- [ ] Identify redirects and final destination
- [ ] Look for credential harvesting forms

### Attachment Analysis
- [ ] Hash the file: `sha256sum <file>`
- [ ] Submit hash to VirusTotal
- [ ] Detonate in sandbox (Any.run, Hybrid Analysis)
- [ ] Extract IOCs: IPs, domains, file drops, registry keys

---

## 4. Eradication

- [ ] Purge email from all mailboxes (confirm success)
- [ ] Block all IOCs at perimeter (firewall, proxy, DNS)
- [ ] Force credential reset for all affected users
- [ ] Scan endpoints for malware if attachment was opened

---

## 5. Post-Incident

- [ ] Document timeline and IOCs in case management (TheHive/JIRA)
- [ ] Update email gateway rules to block similar campaigns
- [ ] Share IOCs with threat intelligence platform (MISP)
- [ ] Send user awareness notification
- [ ] Complete incident report

---

## IOC Collection Template

```
Date Identified:
Email Subject:
Sender Address:
Sender IP:
URLs:
File Hashes (SHA256):
Affected Users:
Indicators Blocked:
```
