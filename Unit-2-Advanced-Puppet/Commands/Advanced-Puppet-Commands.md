# Advanced Puppet Commands Reference

CLI commands for Puppet Server management, CA certificate operations, module authoring, Hiera lookups, and environment execution.

---

## 1. Puppet Server & Service Management

```bash
# Start, enable, and check Puppet Server status
sudo systemctl enable --now puppetserver
sudo systemctl status puppetserver

# View Puppet Server logs
sudo journalctl -u puppetserver -f
sudo tail -f /var/log/puppetlabs/puppetserver/puppetserver.log
```

---

## 2. Certificate Authority (`puppetserver ca`)

```bash
# List pending CSRs
sudo puppetserver ca list

# List all certificates (signed, pending, revoked)
sudo puppetserver ca list --all

# Sign a specific node's CSR
sudo puppetserver ca sign --certname web01.lab.local

# Sign all pending requests
sudo puppetserver ca sign --all

# Revoke and delete a retired node's certificate
sudo puppetserver ca revoke --certname web01.lab.local
sudo puppetserver ca clean --certname web01.lab.local
```

---

## 3. Running `puppet apply` with Custom Module Paths

```bash
# Validate syntax for all manifests in a directory
puppet parser validate manifests/
puppet parser validate modules/webserver/manifests/*.pp

# Apply a manifest using a local modulepath
sudo puppet apply --modulepath=./modules manifests/site.pp

# Dry-run with diff output
sudo puppet apply --noop --show_diff --modulepath=./modules manifests/site.pp

# Run inline Puppet code via -e (execute)
sudo puppet apply -e "include webserver" --modulepath=./modules
```

---

## 4. Puppet Agent Operations

```bash
# Run Puppet Agent manually and display live changes
sudo puppet agent --test

# Run against a specific environment (e.g., staging instead of production)
sudo puppet agent --test --environment=staging

# Disable / re-enable agent runs during maintenance
sudo puppet agent --disable "Maintenance window: upgrading kernel"
sudo puppet agent --enable

# Check SSL certificate state on the agent
sudo puppet ssl verify
```

---

## 5. Hiera & Lookup Commands

```bash
# Query a Hiera key for the current node
puppet lookup webserver::port

# Query a Hiera key with debug explanation (shows hierarchy lookup order)
puppet lookup webserver::port --explain
```

---

## 6. Puppet Development Kit (PDK) — Optional

```bash
# Create a standardized module skeleton
pdk new module webserver

# Create a new class inside the module
pdk new class vhost

# Run syntax & lint checks on the module
pdk validate
pdk test unit
```
