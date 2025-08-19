output "vpc_id" {
  value       = module.networking.vpc_id
  description = "VPC ID"
}

output "alb_dns_name" {
  value       = module.presentation.alb_dns_name
  description = "Public DNS of ALB"
}

output "asg_name" {
  value       = module.logic.asg_name
  description = "Application ASG name"
}

output "rds_endpoint" {
  value       = module.data.db_endpoint
  description = "RDS endpoint"
}