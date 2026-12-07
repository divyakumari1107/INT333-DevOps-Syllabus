# Puppet Modules, Classes, Functions, and Dynamic Configuration

## 1. Puppet Modules

A **module** is a self-contained, reusable directory bundle containing classes, templates, static files, custom functions, and metadata. Modules are stored in `/etc/puppetlabs/code/environments/production/modules/<module_name>/`.

### Standard Module Directory Layout
```text
modules/webserver/
├── manifests/
│   ├── init.pp        # Entry point: class webserver
│   ├── install.pp     # Subclass: class webserver::install
│   ├── config.pp      # Subclass: class webserver::config
│   └── service.pp     # Subclass: class webserver::service
├── files/             # Static files served via puppet:///modules/webserver/<file>
├── templates/         # Dynamic .epp or .erb templates
├── functions/         # Custom Puppet language functions (.pp)
└── lib/
    └── puppet/
        └── functions/ # Custom Ruby functions
```

---

## 2. Classes & Defined Types

### Classes (Singletons)
A **class** groups related resources under a reusable name and is evaluated **at most once** per node:
```puppet
class webserver (
  Integer $port        = 80,
  String  $server_name = $facts['networking']['fqdn'],
) {
  package { 'nginx':
    ensure => installed,
  }

  file { '/var/www/html/index.html':
    ensure  => file,
    content => epp('webserver/index.html.epp', {
      'server_name' => $server_name,
      'port'        => $port,
    }),
    require => Package['nginx'],
  }

  service { 'nginx':
    ensure    => running,
    enable    => true,
    subscribe => File['/var/www/html/index.html'],
  }
}
```
Include a class in `site.pp`:
```puppet
include webserver
# or with parameters:
class { 'webserver':
  port => 8080,
}
```

### Defined Types (Reusable Instances)
Unlike classes, a **defined type** (`define`) can be declared **multiple times** on the same node (e.g., multiple virtual hosts):
```puppet
define webserver::vhost (
  Integer $port,
  String  $docroot,
) {
  file { "/etc/nginx/conf.d/${title}.conf":
    ensure  => file,
    content => epp('webserver/vhost.conf.epp', { 'port' => $port, 'docroot' => $docroot }),
    notify  => Service['nginx'],
  }
}
```

---

## 3. Built-in & Custom Functions

### Built-in Functions
- `include('classname')` — declares a class
- `epp('module/template.epp', { ... })` / `template('module/template.erb')` — renders templates
- `lookup('key')` — fetches values from Hiera
- `notice(...)`, `warning(...)`, `fail(...)` — logging and validation
- `file('module/path')` — reads a static file's contents

### Custom Functions (Puppet Language, Modern 4.x API)
Stored in `modules/<name>/functions/<func>.pp`:
```puppet
# modules/webserver/functions/format_banner.pp
function webserver::format_banner(String $host, Integer $port) >> String {
  "Serving ${host} on port ${port} (${facts['os']['name']})"
}
```
Usage inside a manifest:
```puppet
$banner = webserver::format_banner($facts['networking']['fqdn'], 80)
notify { $banner: }
```

---

## 4. Dynamic Configuration with Facter, Templates & Hiera

Dynamic configuration adapts automatically to each target node without duplicating manifests:
1. **Facter** supplies live hardware/OS/network data (`$facts['os']['family']`, `$facts['networking']['ip']`, `$facts['processors']['count']`).
2. **Templates (`.epp` / `.erb`)** inject those facts into config files (e.g., setting `worker_processes <%= @facts['processors']['count'] %>;` in `nginx.conf`).
3. **Hiera** separates data (ports, passwords, environment settings) from Puppet code using a hierarchy (node → environment → OS → common defaults).
