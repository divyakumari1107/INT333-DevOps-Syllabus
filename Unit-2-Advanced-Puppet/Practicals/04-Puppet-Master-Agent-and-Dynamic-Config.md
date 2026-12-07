# Practicals 05 & 06 — Puppet Server–Agent Architecture & Dynamic Configuration

## Aim
1. **Practical 05:** Configure Puppet Server (Master) and Puppet Agent across two nodes, perform SSL certificate signing, and pull catalogs remotely.
2. **Practical 06:** Implement dynamic configuration using Facter facts and EPP/ERB templates so each agent receives host-specific config automatically.

---

## Prerequisites
- Two Linux VMs configured per [Puppet-Server-Agent-Setup.md](../Installation/Puppet-Server-Agent-Setup.md):
  - `puppetserver.lab.local` (`192.168.56.10`)
  - `agent1.lab.local` (`192.168.56.11`)

---

## Procedure (Practical 05: Server–Agent & CA Exchange)

1. **Configure `site.pp` on Puppet Server:**
   Copy or create `/etc/puppetlabs/code/environments/production/manifests/site.pp`:
   ```puppet
   node 'agent1.lab.local' {
     include webserver
   }

   node default {
     file { '/tmp/puppet-managed.txt':
       ensure  => file,
       content => "Managed by Puppet Server for ${facts['networking']['fqdn']}\n",
     }
   }
   ```
   Also copy the `webserver` module to `/etc/puppetlabs/code/environments/production/modules/webserver/`.

2. **Initiate CSR from Agent 1:**
   ```bash
   sudo /opt/puppetlabs/bin/puppet agent --test
   ```
   *(Output will state that no certificate was found and a CSR was submitted.)*

3. **Sign the Certificate on Puppet Server:**
   ```bash
   sudo /opt/puppetlabs/bin/puppetserver ca list
   sudo /opt/puppetlabs/bin/puppetserver ca sign --certname agent1.lab.local
   ```

4. **Pull & Apply Catalog on Agent 1:**
   ```bash
   sudo /opt/puppetlabs/bin/puppet agent --test --verbose
   ```

---

## Procedure (Practical 06: Dynamic Configuration with Facter & Templates)

1. Notice how `modules/webserver/templates/index.html.epp` renders different values on every node using Facter:
   ```epp
   <%- | String $site_title, String $fqdn, String $os_name, String $ip, Integer $cpus | -%>
   <!DOCTYPE html>
   <html>
   <head><title><%= $site_title %></title></head>
   <body>
     <h1><%= $site_title %></h1>
     <ul>
       <li>Hostname: <%= $fqdn %></li>
       <li>Operating System: <%= $os_name %></li>
       <li>IP Address: <%= $ip %></li>
       <li>CPU Cores: <%= $cpus %></li>
     </ul>
   </body>
   </html>
   ```
2. Update `site_title` or add a custom parameter in `site.pp` on the Puppet Server.
3. Run `sudo puppet agent --test` on `agent1.lab.local` — the agent automatically pulls the updated catalog, regenerates `/var/www/html/index.html` with its own Facter values, and reloads Nginx.

---

## Verification

On `agent1.lab.local`:
```bash
sudo puppet ssl verify
curl -s http://localhost/
cat /tmp/puppet-managed.txt 2>/dev/null || true
```

---

## Expected Result
- `puppetserver ca list --all` shows `+ "agent1.lab.local"` (signed).
- `puppet agent --test` compiles and applies the `webserver` catalog over HTTPS (`8140`).
- Each agent serves a uniquely rendered web page reflecting its own Facter metadata.
