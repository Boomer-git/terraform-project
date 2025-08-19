aws_region = "ap-south-1"
project    = "praveenapp"

# Pick a valid Linux AMI in ap-south-1 (example only; replace!)
ami_id     = "ami-0144277607031eca2"

vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]

db_username = "admin"
db_password = "StrongPassword123!"