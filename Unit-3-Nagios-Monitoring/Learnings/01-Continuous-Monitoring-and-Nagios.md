# Continuous Monitoring and Nagios Core

## 1. What is Continuous Monitoring?

**Continuous Monitoring** is the ongoing process of tracking infrastructure health, application availability, resource utilization (CPU, memory, disk, network), logs, and response times in real time—detecting issues before they cause user-facing outages.

### Importance & Benefits
1. **Proactive Outage Prevention:** Alerts operators on early warning signs (e.g., disk 85% full) before services crash.
2. **Faster Mean Time to Detection (MTTD) & Resolution (MTTR):** Pinpoints exactly which host or service failed.
3. **Capacity Planning:** Historical trend data reveals when servers need scaling.
4. **SLA & Compliance Assurance:** Tracks uptime percentages and response latency.

---

## 2. Introduction to Nagios Core

**Nagios Core** is an industry-standard, open-source IT infrastructure monitoring engine. It monitors:
- **Hosts:** Servers, VMs, routers, switches (reachable via ICMP ping or TCP).
- **Services:** HTTP/HTTPS, SSH, DNS, SMTP, MySQL/PostgreSQL, CPU load, memory, disk space, and custom applications.

### Key Features
- Modular plugin-based architecture (write plugins in Bash, Python, Perl, C, Go).
- Configurable alert notifications (email, Slack/webhook, SMS).
- Automatic event handlers (e.g., auto-restart a crashed service).
- Web-based dashboard for live status, scheduled downtime, and acknowledgements.

---

## 3. Main Nagios Components

| Component | Role |
| :--- | :--- |
| **Nagios Core Engine** | Scheduler & state machine that executes checks, evaluates thresholds, and triggers alerts. |
| **Nagios Plugins** | External scripts/binaries (`check_http`, `check_disk`, `check_ping`, custom scripts) that perform the actual measurement and return an exit code. |
| **Object Configuration Files** | `.cfg` files defining `hosts`, `hostgroups`, `services`, `commands`, `contacts`, and `timeperiods`. |
| **NRPE / NCPA (Agents)** | Remote execution agents used to check internal metrics (disk, CPU, processes) on remote hosts. |
| **CGIs & Web UI** | Apache-hosted web interface displaying host/service health maps, logs, and controls. |

---

## 4. Nagios Plugin Exit Codes

Every Nagios plugin communicates status exclusively through its **stdout message** and **numeric exit code**:

| Exit Code | Status | Meaning |
| :---: | :--- | :--- |
| `0` | **OK** | Resource/service is operating within normal thresholds. |
| `1` | **WARNING** | Resource crossed warning threshold (needs attention soon). |
| `2` | **CRITICAL** | Service is down or crossed critical threshold (immediate action). |
| `3` | **UNKNOWN** | Plugin could not determine state (invalid args, permissions, timeout). |

---

## 5. Soft States vs. Hard States

Nagios avoids alert fatigue from brief network blips using **Soft** and **Hard** states controlled by `max_check_attempts` and `retry_interval`:

1. **SOFT State:**
   - A service returns non-OK (`WARNING` or `CRITICAL`) for the first time.
   - Nagios enters a **SOFT** non-OK state and retries quickly (`retry_interval`, e.g., every 1 minute) up to `max_check_attempts` (e.g., 3 times).
   - **No notifications** are sent yet. If the service recovers before reaching `max_check_attempts`, it returns silently to `OK`.
2. **HARD State:**
   - After failing `max_check_attempts` consecutive checks (e.g., 3/3), Nagios transitions to a **HARD** state.
   - **Notifications are sent** to contacts and any configured **Event Handlers** run.
   - Recovery from a HARD non-OK state to `OK` triggers a **HARD OK** recovery notification.
