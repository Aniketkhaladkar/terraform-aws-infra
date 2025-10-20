variable "project_name" { type = string }
variable "region" { type = string }
variable "username" { type = string default = "dbadmin" }
variable "instance_class" { type = string default = "db.t3.micro" }
variable "allocated_storage" { type = number default = 20 }
variable "tags" { type = map(string) default = {} }
