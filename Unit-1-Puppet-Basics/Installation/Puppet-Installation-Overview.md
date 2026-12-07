# Puppet Installation Overview

This guide covers installing **Puppet Agent** (which includes `puppet apply` and `facter`) on Ubuntu/Debian and RHEL/Rocky/AlmaLinux systems for local development and lab environments.

---

## 1. Prerequisites

1. **OS Verification:** Check distribution and release codename:
   ```bash
   cat /etc/os-release
   uname -m
   ```
2. **Hostname & DNS:** Puppet relies on Fully Qualified Domain Names (FQDNs) for SSL certificates. Ensure `/etc/hosts` or DNS resolves cleanly:
   ```bash
   hostnamectl set-hostname puppet-node.lab.local
   ```
3. **Time Synchronization:** SSL certificate validation fails if system clocks drift. Enable `chrony` or `systemd-timesyncd`.
4. **Firewall Ports (Master-Agent setups):** Allow TCP port `8140` on the Puppet Server.

---

## 2. Installing on Ubuntu / Debian

Example for **Ubuntu 22.04 (Jammy)** or **Ubuntu 24.04 (Noble)** using the official Puppet APT repository:

```bash
# 1. Update package index and install prerequisites
sudo apt-get update
sudo apt-get install -y wget curl lsb-release

# 2. Download and install Puppet 8 release package (adjust codename as needed)
CODENAME=$(lsb_release -cs)
wget https://apt.puppet.com/puppet8-release-${CODENAME}.deb
sudo dpkg -i puppet8-release-${CODENAME}.deb

# 3. Refresh APT cache and install puppet-agent
sudo apt-get update
sudo apt-get install -y puppet-agent

# 4. Add Puppet binaries to PATH for the current shell
export PATH=/opt/puppetlabs/bin:$PATH
echo 'export PATH=/opt/puppetlabs/bin:$PATH' >> ~/.bashrc
```

---

## 3. Installing on RHEL / CentOS / Rocky Linux

Example for **RHEL / Rocky Linux 8 or 9**:

```bash
# 1. Install the Puppet 8 YUM/DNF repository RPM (replace el9 with el8 if needed)
sudo dnf install -y https://yum.puppet.com/puppet8-release-el-9.noarch.rpm

# 2. Install puppet-agent
sudo dnf install -y puppet-agent

# 3. Add Puppet binaries to PATH
export PATH=/opt/puppetlabs/bin:$PATH
echo 'export PATH=/opt/puppetlabs/bin:$PATH' >> ~/.bashrc
```

---

## 4. Post-Installation Verification

```bash
# Verify Puppet binary and version
which puppet
puppet --version

# Verify Facter works
facter os
facter networking.ip

# Run a quick inline resource check
puppet resource package puppet-agent
```

---

## 5. Key File Paths (Puppet 7 / 8)

| Purpose | Path |
| :--- | :--- |
| Puppet binaries (`puppet`, `facter`) | `/opt/puppetlabs/bin/` |
| Main configuration file | `/etc/puppetlabs/puppet/puppet.conf` |
| SSL certificates | `/etc/puppetlabs/puppet/ssl/` |
| Production code & manifests | `/etc/puppetlabs/code/environments/production/manifests/` |
| Modules directory | `/etc/puppetlabs/code/environments/production/modules/` |

---

## Troubleshooting Tips
- **`puppet: command not found`**: `/opt/puppetlabs/bin` is not in your `PATH`. Source `~/.bashrc` or invoke `/opt/puppetlabs/bin/puppet`.
- **Expired GPG key or repo 404**: Check [apt.puppet.com](https://apt.puppet.com/) or [yum.puppet.com](https://yum.puppet.com/) for the latest supported OS codename.
