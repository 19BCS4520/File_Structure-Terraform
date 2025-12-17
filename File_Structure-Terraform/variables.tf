variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "demo-app"
}
variable "instance_count" {
  description = "Number of instances to deploy"
  type        = number       # Accepts integers or floats
  default     = 2

  # 'validation' block: Enforces custom rules on the variable
  validation {
    # 'condition' must return true for the value to be accepted
    condition     = var.instance_count > 0 && var.instance_count <= 5
    # 'error_message' is displayed to the user if the condition fails
    error_message = "Instance count must be between 1 and 5."
  }
}
variable "enable_monitoring" {
  description = "Enable monitoring for instances"
  type        = bool
  default     = false
  
}
# --- Collection Types ---
variable "availability_zones" {
  description = "List of availability zones to deploy instances in"
  # 'list(string)': An ordered sequence of strings.
  # Lists are accessed by index (0, 1, 2).
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
  
}

variable "admin_user_ids" {
  description = "Set of unique admin user IDs"
  # 'set(string)': An unordered collection of unique strings.
  # Terraform automatically removes duplicates from sets.
  type        = set(string)
  default     = ["user1", "user2"]
}


variable "standard_tags" {
  description = "Map of standard tags to apply to resources"
  # 'map(string)': A collection of key-value pairs where both keys and values are strings.
  type        = map(string)
  default     = {
    Environment = "development"
    Owner       = "devops-parikshit"
  }
  
}

variable "lb_listener_rule" {
  description = "Tuple defining Load Balancer listener"
  # 'tuple': A fixed-length sequence where each element has a specific type.
  # Here, index 0 MUST be a number, and index 1 MUST be a string.
  type        = tuple([number, string])
  default     = [80, "HTTP"]
}

variable "server_config" {
  description = "Object defining server specs"
  # 'object': Allows you to define a complex structure with named attributes and specific types.
  type = object({
    ami_id        = string
    instance_type = string
    root_vol_size = number
    extra_tags    = map(string)
  })

  # Validating a specific field within the object using regex
  validation {
    # 'can' checks if the expression inside it works without error.
    # 'regex' checks if the ami_id matches the pattern (starts with "ami-").
    condition     = can(regex("^ami-[a-z0-9]+$", var.server_config.ami_id))
    error_message = "The ami_id must be a valid AMI ID starting with 'ami-'."
  }
}