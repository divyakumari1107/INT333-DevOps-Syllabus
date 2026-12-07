# Unit 2 Practical 04: Reusable Webserver Module
# Usage: sudo puppet apply --modulepath=./modules -e "include webserver"

class webserver (
  String  $site_title = 'INT-333 Puppet Managed Web Server',
  Integer $port       = 80,
) {
  $fqdn    = pick($facts['networking']['fqdn'], 'localhost')
  $os_name = "${facts['os']['name']} ${facts['os']['release']['full']}"
  $ip      = pick($facts['networking']['ip'], '127.0.0.1')
  $cpus    = pick($facts['processors']['count'], 1)

  $banner_msg = webserver::banner($fqdn, $port)

  package { 'nginx':
    ensure => installed,
  }

  file { '/var/www/html/index.html':
    ensure  => file,
    content => epp('webserver/index.html.epp', {
      'site_title' => $site_title,
      'fqdn'       => $fqdn,
      'os_name'    => $os_name,
      'ip'         => $ip,
      'cpus'       => $cpus,
      'banner_msg' => $banner_msg,
    }),
    mode    => '0644',
    require => Package['nginx'],
  }

  service { 'nginx':
    ensure    => running,
    enable    => true,
    require   => Package['nginx'],
    subscribe => File['/var/www/html/index.html'],
  }
}
