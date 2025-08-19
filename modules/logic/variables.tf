variable "project"          { type = string }
variable "vpc_id" {
  type = string
}
variable "private_subnets"  { type = list(string) }
variable "ami_id"           { type = string }
variable "alb_sg_id"        { type = string }
variable "target_group_arn" { type = string }