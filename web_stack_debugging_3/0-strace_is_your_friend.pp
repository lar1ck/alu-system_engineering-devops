# Fix the Apache 500 error caused by a mistyped file name in WordPress
exec { 'fix-wordpress':
  command => "sed -i 's/phpp/php/g' /var/www/html/wp-settings.php",
  path    => ['/bin', '/usr/bin'],
}

