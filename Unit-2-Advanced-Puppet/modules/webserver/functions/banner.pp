# Custom Puppet function (Puppet 4.x language syntax)
function webserver::banner(String $host, Integer $port) >> String {
  "Serving ${host} on port ${port} (${facts['os']['name']})"
}
