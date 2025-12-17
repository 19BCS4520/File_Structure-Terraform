# compute.tf

resource "aws_instance" "web_server" {
  # 'count': A meta-argument that creates multiple copies of this resource.
  # We use our 'number' variable here.
  count = var.instance_count 

  # Accessing properties of our 'object' variable using dot notation
  ami           = var.server_config.ami_id        
  instance_type = var.server_config.instance_type 
  
  # Using the 'bool' variable directly
  monitoring = var.enable_monitoring

  # 'element': Retrieves a single item from a list.
  # count.index is the current loop index (0, 1, 2...).
  # We use specific function to wrap around the list if count > list length.
  availability_zone = element(var.availability_zones, count.index)

  # Using the merged map from locals
  tags = merge(local.common_tags, {
    # We append the specific instance number to the Name tag
    Name = "${local.resource_prefix}-web-${count.index + 1}"
  })
}