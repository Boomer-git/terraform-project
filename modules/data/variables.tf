variable "project"         { type = string }
variable "vpc_id" {
  type = string
}
variable "private_subnets" { type = list(string) }
variable "app_sg_id"       { type = string }
variable "db_username"     { type = string }
variable "db_password"     { type = string }