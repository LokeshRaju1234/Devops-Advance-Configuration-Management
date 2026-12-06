class employee_portal {

  $portal_name = lookup('portal_name')
  $department = lookup('department')
  $company_message = lookup('company_message')
  
  $hostname = $facts['networking']['hostname']
  $ip_address = $facts['networking']['ip']
  $os_name = $facts['os']['name']

  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  file { '/var/www/html/employee_portal':
    ensure  => directory,
    owner  => 'www-data',
    group  => 'www-data',
    mode   => '0755',
    require => Package['apache2'],
  }

  file { '/var/www/html/employee_portal/index.html':
    ensure  => file,
    content => template('employee_portal/index.html.erb'),
    owner  => 'www-data',
    group  => 'www-data',
    mode   => '0644',
    require => File['/var/www/html/employee_portal'],
  }

}
