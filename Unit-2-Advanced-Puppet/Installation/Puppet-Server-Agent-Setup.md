# Puppet Server and Agent Setup

This guide explains how to configure a **2-node Puppet Master (Server) and Agent** topology in VirtualBox or cloud VMs.

---

## 1. Lab Topology

| Role | Hostname (FQDN) | IP Address (Host-Only) | RAM |
| :--- | :--- | :--- | :--- |
| Puppet Server | `puppetserver.lab.local` | `192.168.56.10` | 3–4 GB |
| Puppet Agent 1 | `agent1.lab.local` | `192.168.56.11` | 1–2 GB |

---

## 2. Hostname & `/etc/hosts` Configuration (Both Nodes)

On **Puppet Server**:
```bash
sudo hostnamectl set-hostname puppetserver.lab.local
```
On **Agent 1**:
```bash
sudo hostnamectl set-hostname agent1.lab.local
```
Add these lines to `/etc/hosts` on **both** machines:
```text
192.168.56.10  puppetserver.lab.local puppet
192.168.56.11  agent1.lab.local agent1
```
Verify reachability:
```bash
ping -c 2 puppetserver.lab.local
ping -c 2 agent1.lab.local
```

---

## 3. Install & Configure Puppet Server (Master Node)

```bash
# Install Puppet 8 repository (Ubuntu 22.04/24.04)
CODENAME=$(lsb_release -cs)
wget https://apt.puppet.com/puppet8-release-${CODENAME}.deb
sudo dpkg -i puppet8-release-${CODENAME}.deb
sudo apt-get update
sudo apt-get install -y puppetserver
```

### Adjust JVM Heap Memory for Lab VMs
By default, Puppet Server reserves 2 GB JVM heap. If your VM has 2–3 GB total RAM, edit `/etc/default/puppetserver`:
```bash
# Change JAVA_ARGS to 1g or 512m for low-memory lab VMs:
JAVA_ARGS="-Xms1g -Xmx1g -Djruby.logger.class=com.puppetlabs.jruby_utils.jruby.Slf4jLogger"
```

### Configure `/etc/puppetlabs/puppet/puppet.conf` on Server
```ini
[main]
certname = puppetserver.lab.local
server = puppetserver.lab.local

[server]
vardir = /opt/puppetlabs/server/data/puppetserver
logdir = /var/log/puppetlabs/puppetserver
rundir = /var/run/puppetlabs/puppetserver
pidfile = /var/run/puppetlabs/puppetserver/puppetserver.pid
codedir = /etc/puppetlabs/code
```

### Open Firewall Port `8140` & Start Puppet Server
```bash
sudo ufw allow 8140/tcp
sudo systemctl enable --now puppetserver
sudo systemctl status puppetserver
```

---

## 4. Install & Configure Puppet Agent (Managed Node)

```bash
CODENAME=$(lsb_release -cs)
wget https://apt.puppet.com/puppet8-release-${CODENAME}.deb
sudo dpkg -i puppet8-release-${CODENAME}.deb
sudo apt-get update
sudo apt-get install -y puppet-agent
```

Edit `/etc/puppetlabs/puppet/puppet.conf` on **Agent 1**:
```ini
[main]
certname = agent1.lab.local
server = puppetserver.lab.local

[agent]
runinterval = 30m
```

---

## 5. Certificate Signing & First Catalog Run

1. **On Agent 1** (generates CSR and waits/exits):
   ```bash
   sudo /opt/puppetlabs/bin/puppet agent --test
   ```
2. **On Puppet Server** (view and sign CSR):
   ```bash
   sudo /opt/puppetlabs/bin/puppetserver ca list
   sudo /opt/puppetlabs/bin/puppetserver ca sign --certname agent1.lab.local
   ```
3. **On Agent 1** (pull catalog):
   ```bash
   sudo /opt/puppetlabs/bin/puppet agent --test
   ```
4. Enable the agent daemon to run periodically:
   ```bash
   sudo systemctl enable --now puppet
   ```
