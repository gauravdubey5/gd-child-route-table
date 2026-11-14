variable "name" {
  type    = string
  default = "rt-example-basic"
}

variable "resource_group_name" {
  type    = string
  default = "rg-example-basic"
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "routes" {
  type = list(object({
    name                   = string
    address_prefix         = string
    next_hop_type          = string
    next_hop_in_ip_address = optional(string)
  }))
  default = [
    {
      name          = "local-route"
      address_prefix = "10.0.0.0/16"
      next_hop_type = "VnetLocal"
    }
  ]
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "example"
  }
}
