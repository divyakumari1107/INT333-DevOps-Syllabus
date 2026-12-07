# Puppet Configuration and Resource Management

## 1. Core `puppet.conf` Configuration

Puppet's main configuration file lives at `/etc/puppetlabs/puppet/puppet.conf` and uses INI sections:
- `[main]`: Global settings shared by server, agent, and `puppet apply`.
- `[server]` (formerly `[master]`): Settings specific to Puppet Server.
- `[agent]`: Settings for Puppet Agent (e.g., `runinterval`, `environment`, `noop`).

---

## 2. Package Management in Puppet

Puppet's `package` resource abstracts OS package managers (`apt`, `dnf`, `yum`, `pip`, `gem`):

```puppet
# Install a package
package { 'nginx':
  ensure => installed,
}

# Pin a specific version
package { 'curl':
  ensure => '7.81.0-1ubuntu1.16',
}

# Ensure latest version
package { 'git':
  ensure => latest,
}

# Remove a package completely (including config files on Debian/Ubuntu)
package { 'telnet':
  ensure => purged,
}
```

### Handling Multiple Packages Cleanly (Iteration / Arrays)
```puppet
$common_tools = ['curl', 'git', 'htop', 'unzip']

package { $common_tools:
  ensure => installed,
}
```

---

## 3. Resource Relationships & Ordering

Resources in a Puppet manifest are **not** guaranteed to execute top-to-bottom unless you define relationships. Puppet uses the **Package → File → Service** pattern:

1. **Ordering (`before`, `require`):**
   - `require`: This resource depends on another resource finishing first.
   - `before`: This resource must run before another resource.
2. **Notification (`notify`, `subscribe`):**
   - `notify`: Runs before the target AND triggers a refresh (e.g., service restart) if this resource changes.
   - `subscribe`: Runs after the target AND refreshes if the target changes.
3. **Chaining Arrows (`->` and `~>`):**
   - `->` (ordering): `Package['nginx'] -> File['/etc/nginx/nginx.conf']`
   - `~>` (ordering + refresh/notify): `File['/etc/nginx/nginx.conf'] ~> Service['nginx']`

### Complete Package-File-Service Example
```puppet
package { 'nginx':
  ensure => installed,
}

file { '/etc/nginx/sites-available/app.conf':
  ensure  => file,
  source  => 'puppet:///modules/webserver/app.conf',
  mode    => '0644',
  require => Package['nginx'],
  notify  => Service['nginx'],
}

service { 'nginx':
  ensure  => running,
  enable  => true,
  require => Package['nginx'],
}
```
Or cleanly with chaining arrows:
```puppet
Package['nginx']
-> File['/etc/nginx/sites-available/app.conf']
~> Service['nginx']
```
