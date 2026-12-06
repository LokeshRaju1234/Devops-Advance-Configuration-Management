terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "student_name" {
  type        = string
  default     = "Student"
}

resource "local_file" "student_info" {
  filename = "${path.module}/student.txt"

  content = "Hello ${var.student_name}, welcome to Terraform Practical 2!"
}

output "file_path" {
  value       = local_file.student_info.filename
}