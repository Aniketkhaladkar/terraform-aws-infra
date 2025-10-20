variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project tag prefix"
  type        = string
  default     = "demo-aws-infra"
}

variable "ssh_allowed_cidr" {
  description = "CIDR that can use SSH"
  type        = string
  default     = "0.0.0.0/0"
}
