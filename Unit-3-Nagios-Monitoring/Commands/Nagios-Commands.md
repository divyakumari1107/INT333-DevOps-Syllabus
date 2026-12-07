# Nagios Core Commands Reference

Essential commands for validating Nagios configurations, controlling the Nagios daemon, managing web authentication, and running plugins manually from the CLI.

---

## 1. Configuration Verification (Always Run Before Restarting!)

```bash
# Source-installed Nagios Core
sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg

# Package-installed Nagios (Debian/Ubuntu)
sudo nagios4 -v /etc/nagios4/nagios.cfg
```
*(Look for `Total Warnings: 0` and `Total Errors: 0` before reloading Nagios.)*

---

## 2. Nagios & Web Server Service Control

```bash
# Start, restart, and check Nagios daemon
sudo systemctl enable --now nagios
sudo systemctl restart nagios
sudo systemctl status nagios

# Restart Apache (serves the Nagios CGI Web UI)
sudo systemctl restart apache2    # Ubuntu / Debian
sudo systemctl restart httpd      # RHEL / Rocky / CentOS
```

---

## 3. Web UI User Authentication (`htpasswd`)

```bash
# Create initial nagiosadmin user (prompted for password)
sudo htpasswd -c /usr/local/nagios/etc/htpasswd.users nagiosadmin

# Add another user without overwriting existing file (omit -c!)
sudo htpasswd /usr/local/nagios/etc/htpasswd.users devops_viewer
```

---

## 4. Testing Nagios Plugins Directly from CLI

Nagios plugins are standalone executables (typically in `/usr/local/nagios/libexec/` or `/usr/lib/nagios/plugins/`):

```bash
# Check HTTP service on localhost or remote host
/usr/local/nagios/libexec/check_http -H localhost -p 80
/usr/local/nagios/libexec/check_http -H example.com -u /health -s "OK"

# Check TCP port connectivity
/usr/local/nagios/libexec/check_tcp -H 127.0.0.1 -p 80

# Check ICMP ping reachability
/usr/local/nagios/libexec/check_ping -H 127.0.0.1 -w 100.0,20% -c 500.0,60%

# Check disk usage (warn at 20% free, critical at 10% free)
/usr/local/nagios/libexec/check_disk -w 20% -c 10% -p /

# Check system load average
/usr/local/nagios/libexec/check_load -w 5.0,4.0,3.0 -c 10.0,8.0,6.0

# Check SSH service
/usr/local/nagios/libexec/check_ssh -H 192.168.56.11

# Inspect exit status code of the last plugin run (0=OK, 1=WARNING, 2=CRITICAL, 3=UNKNOWN)
echo $?
```

---

## 5. Inspecting Logs & State Files

```bash
# Live Nagios event log
sudo tail -f /usr/local/nagios/var/nagios.log

# Current live object status
sudo less /usr/local/nagios/var/status.dat

# Apache error logs (if Web UI shows 403/500 errors)
sudo tail -f /var/log/apache2/error.log
```
