# Practical 10 — Nagios Web Interface & Simple Application Monitoring

## Aim
Deploy a lightweight web application, configure Nagios Core to monitor the application endpoint, and manage hosts, services, comments, acknowledgements, and scheduled downtimes through the Nagios Web Interface.

---

## Procedure

### Step 1: Deploy a Sample Web Application
On the monitored VM, run a simple Python HTTP health application (or Nginx serving `/health`):
```bash
mkdir -p /tmp/sample-app
echo '{"status":"healthy","app":"int333-demo"}' > /tmp/sample-app/health
nohup python3 -m http.server 8081 --directory /tmp/sample-app >/tmp/sample-app/app.log 2>&1 &
```
Verify locally:
```bash
curl -s http://127.0.0.1:8081/health
```

### Step 2: Configure Nagios Service Check for the Application
Add a service check in `/usr/local/nagios/etc/servers/webserver.cfg` using `check_http` with string matching (`-s`):
```text
define service {
    use                     generic-service
    host_name               web01
    service_description     Sample App Port 8081 Health
    check_command           check_http!-p 8081 -u /health -s "healthy"
    max_check_attempts      3
    check_interval          1
    retry_interval          1
}
```
Validate and restart Nagios:
```bash
sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg
sudo systemctl restart nagios
```

### Step 3: Operate the Nagios Web Interface
Open `http://<nagios-server-ip>/nagios` in a browser and log in as `nagiosadmin`:

1. **Inspect Services:** Click **Services** in the left sidebar → locate `Sample App Port 8081 Health` → confirm state is `OK`.
2. **Schedule Downtime:** Click the service → **Schedule downtime for this service** → enter a 15-minute window and comment `"Planned deployment"` → submit.
3. **Add Operational Comment:** Click **Add a new comment** → verify the comment icon appears next to the service.
4. **Simulate & Acknowledge an Outage:**
   - Stop the Python HTTP server (`pkill -f "http.server 8081"`).
   - Click **Re-schedule the next check of this service** to accelerate detection until it reaches `CRITICAL (HARD)`.
   - Click **Acknowledge this service problem** and enter `"Investigating app restart"`.
5. **Restore Service:** Restart the app and verify Nagios returns to `OK`.

---

## Verification

```bash
# Confirm Nagios sees the external command and logs state changes
sudo grep "Sample App Port 8081 Health" /usr/local/nagios/var/nagios.log | tail -n 10
```

---

## Expected Result
- Sample web application is monitored continuously by Nagios Core.
- You have hands-on verification of Web UI workflows: status inspection, forced re-checks, scheduled downtime, comments, and problem acknowledgement.
