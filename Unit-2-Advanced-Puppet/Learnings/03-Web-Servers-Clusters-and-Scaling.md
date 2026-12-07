# Monitoring Web Servers, Load-Balancing Clusters, and Scaling Puppet

## 1. Managing & Monitoring Web Servers with Puppet

Puppet ensures web servers (Apache `httpd`/`apache2` or Nginx) remain installed, properly configured, and running:
- **Package state:** `ensure => installed`
- **Virtual hosts & ports:** Rendered via EPP/ERB templates so each server binds its own IP/hostname.
- **Health/status endpoints:** Puppet can enable `/nginx_status` or Apache `mod_status` (`server-status`) so external monitoring tools (like Nagios) can scrape server metrics.
- **Service self-healing:** If a web server process crashes or someone stops it manually, the next Puppet Agent run restarts it automatically.

---

## 2. Managing Load-Balancing Clusters

In a multi-tier web architecture, Puppet manages both the **Load Balancer** (e.g., Nginx/HAProxy) and the **Backend Web Pool**:

```text
                +------------------+
                |   Load Balancer  |  <-- Puppet node 'lb01'
                |  (Nginx / HAProxy)|
                +--------+---------+
                         |
          +--------------+--------------+
          |                             |
+---------v---------+         +---------v---------+
|   Web Server 01   |         |   Web Server 02   |  <-- Puppet nodes 'web01', 'web02'
|  192.168.56.21    |         |  192.168.56.22    |
+-------------------+         +-------------------+
```

### Node Classification in `site.pp`
```puppet
node /^web\d+\.lab\.local$/ {
  include webserver
}

node 'lb01.lab.local' {
  class { 'loadbalancer':
    backends => ['192.168.56.21:80', '192.168.56.22:80'],
  }
}
```
Using **PuppetDB + Exported Resources** (`@@haproxy::balancermember`), backend nodes can even register themselves into the load balancer pool dynamically as new nodes scale out.

---

## 3. Scaling a Puppet Environment

As infrastructure grows from 5 nodes to 5,000+ nodes, single-server setups hit CPU/JVM bottlenecks. Scaling strategies include:

1. **Tune JRuby Workers & JVM Heap:**
   - Match `max-active-instances` in `puppetserver.conf` to available CPU cores (typically 1 JRuby instance per core, ~512 MB–1 GB heap each).
2. **Horizontal Compile Masters + Load Balancer:**
   - Keep one dedicated **CA Server** (`ca_enabled: true`) and place multiple **Compile Servers** (`ca_enabled: false`) behind HAProxy/Nginx on port `8140`.
3. **Stagger Agent `runinterval` & `splay`:**
   - Enable `splay = true` and `splaylimit = 30m` in `puppet.conf` so all agents do not hit Puppet Server at the exact same second.
4. **Environments & r10k / Code Manager:**
   - Map Git branches (`production`, `staging`, `dev`) to Puppet environments automatically with `r10k`.
5. **Externalize Data with Hiera & PuppetDB:**
   - Move node data out of manifests into Hiera YAML and offload reports/facts to PostgreSQL-backed PuppetDB.
