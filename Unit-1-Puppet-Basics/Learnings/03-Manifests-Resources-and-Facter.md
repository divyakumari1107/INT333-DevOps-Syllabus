# Manifests, Resources, Templates, CA, and Facter

## 1. Puppet Manifests & Resource Syntax

Puppet programs are stored in files with the `.pp` extension called **manifests**. Manifests declare **resources**, which represent individual system building blocks.

### Anatomy of a Resource Declaration
```puppet
resource_type { 'title':
  attribute1 => value1,
  attribute2 => value2,
}
```

### Common Built-in Resource Types

| Resource Type | Purpose | Example |
| :--- | :--- | :--- |
| `package` | Install, upgrade, or remove software packages | `package { 'nginx': ensure => installed }` |
| `file` | Manage files, directories, symlinks, and permissions | `file { '/etc/motd': ensure => file, content => "Welcome\n" }` |
| `service` | Start, stop, and enable/disable system services | `service { 'nginx': ensure => running, enable => true }` |
| `user` | Manage local user accounts | `user { 'devops': ensure => present, managehome => true }` |
| `group` | Manage local groups | `group { 'devops': ensure => present }` |
| `exec` | Run an arbitrary shell command (use `unless`/`onlyif` for idempotency) | `exec { 'apt-update': command => '/usr/bin/apt-get update' }` |
| `cron` | Manage scheduled cron jobs | `cron { 'backup': command => '/usr/local/bin/backup.sh', hour => 2 }` |
| `notify` | Print a message during catalog execution | `notify { 'Hello from Puppet!': }` |

---

## 2. Facter and Puppet Clients

**Facter** gathers system properties as key-value pairs called **facts**, available inside manifests as `$facts['...']`.

```puppet
# Conditional logic using Facter facts
case $facts['os']['family'] {
  'Debian': {
    $web_pkg = 'apache2'
  }
  'RedHat': {
    $web_pkg = 'httpd'
  }
  default: {
    fail("Unsupported OS family: ${facts['os']['family']}")
  }
}

package { $web_pkg:
  ensure => installed,
}
```

Commonly used facts:
- `$facts['os']['family']` (`Debian`, `RedHat`, `Windows`)
- `$facts['os']['name']` (`Ubuntu`, `CentOS`, `Rocky`)
- `$facts['networking']['ip']` (Primary IPv4 address)
- `$facts['networking']['fqdn']` (Fully Qualified Domain Name)
- `$facts['memory']['system']['total']` (Total RAM)

---

## 3. Templates (EPP & ERB)

Instead of hardcoding configuration files, Puppet uses **templates** to inject variables and facts dynamically:
- **EPP (Embedded Puppet):** Native Puppet syntax (`.epp`), strongly typed, recommended in modern Puppet.
- **ERB (Embedded Ruby):** Legacy Ruby template syntax (`.erb`), widely used in existing modules.

```erb
# Example: motd.erb
Welcome to <%= @fqdn %>!
OS: <%= @facts['os']['name'] %> <%= @facts['os']['release']['full'] %>
IP Address: <%= @facts['networking']['ip'] %>
Managed by Puppet.
```

---

## 4. Certificate Authority (CA) & Security

Puppet uses **mutual TLS (mTLS)** so neither the server nor the agent can be spoofed:
1. Puppet Server initializes its own root CA on first boot.
2. Each Puppet Agent generates an RSA private key and CSR based on its `certname` (usually its FQDN).
3. The admin verifies the agent's fingerprint and signs the CSR on the server (`puppetserver ca sign --certname <fqdn>`).
4. Once signed, all catalog transfers and file server downloads are encrypted and authenticated.

---

## 5. Idempotency in Practice

Every resource checks current state before making changes:
- **1st run:** `/tmp/demo.txt` does not exist → Puppet creates it → logs `Notice: .../ensure: defined content`.
- **2nd run:** `/tmp/demo.txt` already matches content and mode → Puppet makes **zero changes**.
- **If manually deleted:** On the next run, Puppet detects drift and recreates `/tmp/demo.txt`.
