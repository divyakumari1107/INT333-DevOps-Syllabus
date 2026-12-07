# Unit 1 Practical 03: Basic Puppet Manifest
# Validate: puppet parser validate hello.pp
# Dry-run:  sudo puppet apply --noop hello.pp
# Apply:    sudo puppet apply hello.pp

file { '/tmp/puppet-lab.txt':
  ensure  => file,
  content => "INT-333 Puppet Configuration Management Lab\nHost: ${facts['networking']['fqdn']}\nOS: ${facts['os']['name']}\n",
  mode    => '0644',
}

group { 'devops':
  ensure => present,
}

user { 'labadmin':
  ensure     => present,
  gid        => 'devops',
  shell      => '/bin/bash',
  managehome => true,
  require    => Group['devops'],
}

notify { 'lab_status':
  message => "Applied Puppet manifest on ${facts['os']['name']} (${facts['networking']['ip']})",
}
