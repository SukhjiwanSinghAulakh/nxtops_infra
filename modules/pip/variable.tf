variable "public_ip" {
  type = map(object({
    name              = string
    resource_group_name = string
    allocation_method = string
  }))
}