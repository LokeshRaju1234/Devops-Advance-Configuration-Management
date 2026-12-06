class myapp {

  file { '/tmp/student.txt':
    ensure  => file,
    content => 'Hello from Puppet Module!',
  }

}
