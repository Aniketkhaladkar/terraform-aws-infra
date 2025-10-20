variable "project_name" { type = string }
variable "ssh_allowed_cidr" { type = string }
variable "region" { type = string }
variable "instance_type" { type = string default = "t3.micro" }
variable "ssh_public_key" { type = string }
variable "tags" { type = map(string) default = {} }
