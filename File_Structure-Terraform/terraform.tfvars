project_name = "parikshit-terraform-variables-demo"
instance_count = 2
enable_monitoring = true
availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]


# Notice 'admin_alice' is repeated. Since the variable type is 'set', 
# Terraform will quietly remove the duplicate.
admin_user_ids     = ["admin_alice", "admin_bob", "admin_alice"]

standard_tags = {
  Environment = "production"
  CostCenter  = "123-XYZ"
  ManagedBy   = "Terraform-parikshit"
}

lb_listener_rule = [443, "HTTPS"]
server_config = {
  ami_id        = "ami-068c0051b15cdb816" # Example Amazon Linux 2 AMI
  instance_type = "t2.micro"
  root_vol_size = 20
  extra_tags    = {
    Tier = "Frontend"
  }
}