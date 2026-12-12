# Raise the Nginx open file limit so it can handle many requests at once
exec { 'raise-nginx-limit':
  command => "sed -i 's/-n 15/-n 4096/' /etc/default/nginx",
  path    => ['/bin', '/usr/bin'],
}

exec { 'restart-nginx':
  command => 'service nginx restart',
  path    => ['/bin', '/usr/bin', '/sbin', '/usr/sbin'],
  require => Exec['raise-nginx-limit'],
}
