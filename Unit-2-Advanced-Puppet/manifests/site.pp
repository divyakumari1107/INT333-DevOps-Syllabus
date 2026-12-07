# Example Puppet Server site.pp for Master-Agent lab (Practical 05 & 06)

node 'agent1.lab.local' {
  class { 'webserver':
    site_title => 'INT-333 Agent1 Dynamic Web Server',
  }
}

node default {
  file { '/tmp/puppet-managed.txt':
    ensure  => file,
    content => "Managed by Puppet Server for ${facts['networking']['fqdn']}\n",
    mode    => '0644',
  }
}
