# locals.tf

locals {
  # 'merge': A function that takes multiple maps and combines them into one.
  # If keys overlap, the later maps overwrite earlier ones.
  common_tags = merge(
    var.standard_tags,             # Global tags
    var.server_config.extra_tags,  # Specific server tags
    {
      Project = var.project_name   # Adding a new tag on the fly
    }
  )

  # Extracting values from the Tuple for easier reading later
  lb_port     = var.lb_listener_rule[0] # Index 0 is the port (number)
  lb_protocol = var.lb_listener_rule[1] # Index 1 is the protocol (string)

  # Interpolation: Using ${...} to inject variable values into a string
  resource_prefix = "${var.project_name}-${var.standard_tags["Environment"]}"
}