# outputs.tf

output "processed_admin_users" {
  description = "Shows the set with duplicates removed"
  value       = var.admin_user_ids
}

output "load_balancer_info" {
  description = "Combines tuple data into a readable string"
  value       = "Port: ${local.lb_port}, Protocol: ${local.lb_protocol}"
}

output "final_tag_strategy" {
  description = "Shows the result of the map merge"
  value       = local.common_tags
}

# The '*' symbol (splat operator) gets the ID of ALL instances created by 'count'
output "instance_ids" {
  value = aws_instance.web_server[*].id
}