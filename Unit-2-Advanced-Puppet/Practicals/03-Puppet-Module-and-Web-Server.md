# Practical 04 — Create and Deploy a Puppet Module for a Web Server

## Aim
Design a structured Puppet module (`webserver`) containing manifests, classes, static/template files, and custom configuration, and deploy an Nginx/Apache web server locally using `puppet apply`.

---

## Module Structure Created in This Repo

See the ready-to-use module in [../modules/webserver/](../modules/webserver/):
```text
modules/webserver/
├── manifests/
│   └── init.pp
├── templates/
│   └── index.html.epp
└── functions/
    └── banner.pp
```

---

## Procedure

1. **Inspect the Module Manifest (`modules/webserver/manifests/init.pp`):**
   - Installs `nginx`.
   - Creates `/var/www/html/index.html` from an `.epp` template populated with Facter data (`fqdn`, `os`, `ip`).
   - Ensures the `nginx` service is `running` and `enabled`, subscribing to template changes.

2. **Validate the Module Syntax:**
   ```bash
   cd Unit-2-Advanced-Puppet
   puppet parser validate modules/webserver/manifests/init.pp
   ```

3. **Dry-Run (`--noop`) with `--modulepath`:**
   ```bash
   sudo puppet apply --noop --modulepath=./modules -e "include webserver"
   ```

4. **Apply the Module:**
   ```bash
   sudo puppet apply --modulepath=./modules -e "include webserver"
   ```

5. **Test Parameterized Invocation:**
   ```bash
   sudo puppet apply --modulepath=./modules -e "class { 'webserver': site_title => 'INT-333 DevOps Portal' }"
   ```

---

## Verification

```bash
# Verify Nginx service status
sudo systemctl status nginx

# Fetch the Puppet-managed web page
curl -s http://localhost/
```

---

## Expected Result
- Nginx is installed, enabled on boot, and running.
- `curl http://localhost/` returns the dynamically rendered HTML page containing the node's hostname, OS, and IP address.
- Re-running `puppet apply` reports zero changes (idempotent).
