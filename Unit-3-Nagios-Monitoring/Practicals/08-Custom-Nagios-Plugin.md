# Practical 08 — Create Custom Nagios Plugins (Bash & Python)

## Aim
Develop custom Nagios monitoring plugins in **Bash** and **Python**, integrate them into Nagios Core `commands.cfg` and service definitions, and verify status codes (`OK`, `WARNING`, `CRITICAL`, `UNKNOWN`).

---

## Included Plugin Scripts in This Repo
- **Bash Plugin (Disk & Log Health):** [../configs/plugins/check_custom_disk.sh](../configs/plugins/check_custom_disk.sh)
- **Python Plugin (HTTP Endpoint / JSON Health Check):** [../configs/plugins/check_app_health.py](../configs/plugins/check_app_health.py)

---

## Procedure

### Step 1: Install the Bash Plugin
Copy `check_custom_disk.sh` into Nagios's plugin directory (`/usr/local/nagios/libexec/`) and make it executable:
```bash
sudo cp configs/plugins/check_custom_disk.sh /usr/local/nagios/libexec/check_custom_disk.sh
sudo chmod +x /usr/local/nagios/libexec/check_custom_disk.sh
```

Test it directly from the CLI:
```bash
/usr/local/nagios/libexec/check_custom_disk.sh -w 75 -c 90 -p /
echo "Exit Code: $?"
```
Simulate a WARNING/CRITICAL threshold by passing lower numbers (e.g., `-w 10 -c 20`):
```bash
/usr/local/nagios/libexec/check_custom_disk.sh -w 10 -c 20 -p /
echo "Exit Code: $?"
```

### Step 2: Install the Python Plugin
```bash
sudo cp configs/plugins/check_app_health.py /usr/local/nagios/libexec/check_app_health.py
sudo chmod +x /usr/local/nagios/libexec/check_app_health.py

# Test against a local HTTP server
/usr/local/nagios/libexec/check_app_health.py --url http://127.0.0.1:80/
echo "Exit Code: $?"
```

### Step 3: Register Custom Commands in `commands.cfg`
Add to `/usr/local/nagios/etc/objects/commands.cfg`:
```text
define command {
    command_name    check_custom_disk
    command_line    $USER1$/check_custom_disk.sh -w $ARG1$ -c $ARG2$ -p $ARG3$
}

define command {
    command_name    check_app_health
    command_line    $USER1$/check_app_health.py --url $ARG1$
}
```

### Step 4: Attach to a Host Service Definition
```text
define service {
    use                     generic-service
    host_name               web01
    service_description     Custom Root Disk Check
    check_command           check_custom_disk!80!90!/
}

define service {
    use                     generic-service
    host_name               web01
    service_description     Custom App HTTP Health
    check_command           check_app_health!http://127.0.0.1:80/
}
```

### Step 5: Validate and Reload Nagios
```bash
sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg
sudo systemctl restart nagios
```

---

## Plugin Exit Code Contract

| Exit Code | State | Nagios UI Color |
| :---: | :--- | :--- |
| `0` | `OK` | Green |
| `1` | `WARNING` | Yellow |
| `2` | `CRITICAL` | Red |
| `3` | `UNKNOWN` | Orange |

---

## Expected Result
- Both custom plugins execute cleanly from CLI and inside Nagios Core.
- Nagios Web UI displays the custom plugin stdout message and performance data (`| disk_usage=...`).
