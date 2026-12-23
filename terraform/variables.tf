variable "aws_region" {
  description = "AWS region for the project"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "server_count" {
  description = "Number of EC2 web servers"
  type        = number
  default     = 2

  validation {
    condition     = var.server_count >= 2 && var.server_count <= 5
    error_message = "Server count must be between 2 and 5."
  }
}
