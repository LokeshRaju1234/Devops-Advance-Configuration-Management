class smart_task_monitoring {

  # Manage the project verification file on Windows
  file { 'C:/Users/nagas/OneDrive/Attachments/smart-task-manager/puppet-managed.txt':
    ensure  => file,
    content => "Smart Task Management Platform\nManaged by Puppet Configuration Management\nAgent: win-agent.lpu.com\n",
  }

  # Deploy the Smart Task Management application using Docker Compose
  exec { 'smart-task-docker-deployment':
    command => 'docker.exe compose up -d',
    cwd     => 'C:/Users/nagas/OneDrive/Attachments/smart-task-manager',
    path    => [
      'C:/Program Files/Docker/Docker/resources/bin',
      'C:/Windows/System32',
    ],
  }

}
