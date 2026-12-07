# Practicals 07 & 09 — Install Nagios Core and Monitor a Web Server (Apache/Nginx)

## Aim
1. **Practical 07:** Install and configure Nagios Core and Nagios Plugins on a Linux host.
2. **Practical 09:** Configure Nagios host and service definitions to monitor an Apache or Nginx web server (HTTP availability, response time, and service port).

---

## Preparation
- Follow [Nagios-Installation-Overview.md](../Installation/Nagios-Installation-Overview.md) to install Nagios Core, Apache, and Nagios Plugins.
- Ensure a target web server (Apache or Nginx on localhost or a second VM such as `192.168.56.11`) is running on port `80`.

---

## Procedure

### Step 1: Verify `check_http` Command Definition
Ensure `/usr/local/nagios/etc/objects/commands.cfg` contains:
```text
define command {
    command_name    check_http
    command_line    $USER1$/check_http -I $HOSTADDRESS$ $ARG1$
}
```

### Step 2: Create a Web Server Monitoring Configuration
Use the sample config [../configs/webserver-monitoring.cfg](../configs/webserver-monitoring.cfg) and place it in `/usr/local/nagios/etc/servers/webserver.cfg` (ensuring `cfg_dir=/usr/local/nagios/etc/servers` is uncommented in `/usr/local/nagios/etc/nagios.cfg`):

```text
define host {
    use                     linux-server
    host_name               web01
    alias                   Lab Web Server (Nginx/Apache)
    address                 127.0.0.1
    max_check_attempts      3
    check_interval          5
    retry_interval          1
}

define service {
    use                     generic-service
    host_name               web01
    service_description     HTTP Web Server Status
    check_command           check_http!-p 80 -w 2 -c 5
}

define service {
    use                     generic-service
    host_name               web01
    service_description     HTTP Port 80 TCP Check
    check_command           check_tcp!80
}
```

### Step 3: Validate Configuration & Reload Nagios
```bash
sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg
sudo systemctl restart nagios
```

### Step 4: Test Outage Detection & Recovery
1. Stop Nginx/Apache on the monitored host:
   ```bash
   sudo systemctl stop nginx   # or apache2
   ```
2. Watch Nagios transition from `OK` → `CRITICAL (SOFT 1/3)` → `CRITICAL (HARD 3/3)` in the Web UI or `/usr/local/nagios/var/nagios.log`.
3. Restart Nginx/Apache:
   ```bash
   sudo systemctl start nginx
   ```
4. Re-schedule a check in the Web UI and observe recovery back to `OK`.

---

## Verification

```bash
# CLI check matching Nagios's command
/usr/local/nagios/libexec/check_http -I 127.0.0.1 -p 80 -w 2 -c 5

# Expected output:
# HTTP OK: HTTP/1.1 200 OK - ... bytes in 0.002 second response time |time=0.002014s;2.000000;5.000000;0.000000
```

---

## Expected Result
- Nagios Core runs with zero configuration errors.
- Host `web01` and its HTTP/TCP services appear as `UP` / `OK` in the Nagios dashboard.
- Stopping the web server triggers `CRITICAL` detection and restarting restores `OK`.
