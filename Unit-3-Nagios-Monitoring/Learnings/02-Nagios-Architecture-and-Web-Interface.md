# Nagios Architecture and Web Interface

## 1. Nagios Monitoring Architecture & Flow

```text
+---------------------------------------------------------------+
|                        Nagios Server                          |
|                                                               |
|  [Object Configs] ---> [Nagios Core Scheduler]                |
|  (hosts/services)            |                                |
|                              +---> Active Check: check_http   |---> [Web Server]
|                              +---> Active Check: check_nrpe   |---> [Remote Linux Host + NRPE]
|                              |                                |
|                        [State & Logs]                         |
|                              |                                |
|  [Notifications] <---  (Soft -> Hard)                         |
|                              |                                |
|                     [Apache + Nagios CGI] <---- Browser UI    |
+---------------------------------------------------------------+
```

### Active vs. Passive Checks
- **Active Checks:** Initiated by Nagios Core on a defined schedule (`check_interval`, `retry_interval`).
- **Passive Checks:** External applications or remote agents (e.g., NSCA/NRDP) push check results into Nagios's external command file (`nagios.cmd`).

---

## 2. Object Configuration Structure

In `/usr/local/nagios/etc/objects/`:
- `commands.cfg` — Maps command names (like `check_http`) to actual plugin CLI paths (`$USER1$/check_http -I $HOSTADDRESS$ $ARG1$`).
- `templates.cfg` — Reusable defaults (`generic-host`, `generic-service`, `linux-server`).
- `contacts.cfg` — Users/groups and notification methods.
- `localhost.cfg` / custom `.cfg` — Host and service definitions for monitored machines.
- `nagios.cfg` — Master config file registering all `cfg_file=` and `cfg_dir=` paths.

---

## 3. Using the Nagios Web Interface

Once logged in at `http://<server-ip>/nagios`, key views include:

1. **Tactical Overview:** High-level summary of total hosts/services Up, Down, Warning, Critical, and Unhandled issues.
2. **Hosts & Services:** Detailed table showing current state, last check time, duration, attempt count (`1/3` Soft vs `3/3` Hard), and plugin output text.
3. **Host/Service Commands:**
   - **Re-schedule next check:** Force an immediate check instead of waiting for `check_interval`.
   - **Acknowledge problem:** Suppress repeat notifications and attach an engineer's note while fixing an outage.
   - **Add Comment:** Leave operational context visible to the whole team.
   - **Schedule Downtime:** Suppress alerts cleanly during planned maintenance windows (`Start Time` → `End Time`, Fixed or Flexible).
4. **Alerts / Notifications / Event Log:** Historical audit trail of state transitions and alert deliveries.

---

## 4. Custom Plugins (Bash & Python)

Whenever built-in plugins don't cover an app-specific check (e.g., checking a custom API `/health` JSON response, queue depth, or certificate expiry), engineers write custom scripts that:
1. Perform the check and measure values.
2. Print a single-line human-readable summary (optionally followed by `| perfdata` after a pipe).
3. Exit strictly with `0` (OK), `1` (WARNING), `2` (CRITICAL), or `3` (UNKNOWN).
