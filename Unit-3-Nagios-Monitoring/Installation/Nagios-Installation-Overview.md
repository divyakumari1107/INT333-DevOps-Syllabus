# Nagios Core Installation Overview

Nagios Core can be installed via **OS package managers** (quickest for lab testing) or **compiled from source** (standard enterprise/syllabus approach giving full control over plugins and `/usr/local/nagios`).

---

## 1. Prerequisites

- Linux VM (Ubuntu 22.04/24.04 or RHEL/Rocky 8/9)
- Apache HTTP Server (`apache2` / `httpd`) + PHP + CGI module
- Build tools (for source installation): `gcc`, `make`, `autoconf`, `unzip`, `libssl-dev`

---

## 2. Method A: Package Manager Installation (Ubuntu/Debian)

```bash
sudo apt-get update
sudo apt-get install -y nagios4 nagios-plugins-contrib nagios-nrpe-plugin apache2 php

# Enable Apache CGI and rewrite modules
sudo a2enmod cgi rewrite

# Set password for nagiosadmin
sudo htdigest -c /etc/nagios4/htdigest.users Nagios4 nagiosadmin

sudo systemctl restart apache2 nagios4
```

---

## 3. Method B: Compiling Nagios Core from Source (Ubuntu 22.04/24.04)

### Step 1: Install Dependencies
```bash
sudo apt-get update
sudo apt-get install -y autoconf gcc libc6 make wget unzip apache2 php \
  libapache2-mod-php7.4 libgd-dev libssl-dev openssl bc gawk dc build-essential snmp \
  2>/dev/null || sudo apt-get install -y autoconf gcc libc6 make wget unzip apache2 \
  php libapache2-mod-php libgd-dev libssl-dev openssl bc gawk dc build-essential
```

### Step 2: Create `nagios` User & `nagcmd` Group
```bash
sudo useradd nagios
sudo groupadd nagcmd
sudo usermod -a -G nagcmd nagios
sudo usermod -a -G nagcmd www-data
```

### Step 3: Download, Compile, and Install Nagios Core
```bash
cd /tmp
wget -O nagioscore.tar.gz https://github.com/NagiosEnterprises/nagioscore/archive/nagios-4.5.3.tar.gz
tar xzf nagioscore.tar.gz
cd nagioscore-nagios-4.5.3/

./configure --with-httpd-conf=/etc/apache2/sites-enabled
make all
sudo make install
sudo make install-daemoninit
sudo make install-commandmode
sudo make install-config
sudo make install-webconf
```

### Step 4: Configure Apache & `nagiosadmin` Login
```bash
sudo a2enmod rewrite cgi
sudo htpasswd -c /usr/local/nagios/etc/htpasswd.users nagiosadmin
sudo systemctl restart apache2
```

### Step 5: Install Official Nagios Plugins
```bash
cd /tmp
wget --no-check-certificate -O nagios-plugins.tar.gz \
  https://github.com/nagios-plugins/nagios-plugins/archive/release-2.4.9.tar.gz
tar zxf nagios-plugins.tar.gz
cd nagios-plugins-release-2.4.9/

./tools/setup
./configure
make
sudo make install
```

### Step 6: Validate & Start Nagios
```bash
sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg
sudo systemctl enable --now nagios
```

Access the Nagios Web Interface at: `http://<SERVER-IP>/nagios` (login: `nagiosadmin`).
