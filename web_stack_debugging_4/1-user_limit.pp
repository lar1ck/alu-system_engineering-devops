# Raise the open file limit so the holberton user can log in and open files
exec { 'change-os-configuration-for-holberton-user':
  command => "sed -i '/^holberton/s/nofile .*/nofile 4096/' /etc/security/limits.conf",
  path    => ['/bin', '/usr/bin'],
     }
