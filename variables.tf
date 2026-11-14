variable "name" {
  description = "The name of the Route Table. Must be between 1 and 80 characters."
  type        = string

  validation {
    condition     = length(var.name) >= 1 && length(var.name) <= 80
    error_message = "Route Table name must be between 1 and 80 characters."
  }
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Route Table."
  type        = string
}

variable "location" {
  description = "The Azure region where the Route Table should exist."
  type        = string
}

variable "bgp_route_propagation_enabled" {
  description = "Boolean flag which controls propagation of routes learned by BGP on that route table. True means enable."
  type        = bool
  default     = true
}

variable "routes" {
  description = "List of objects representing custom routes."
  type = list(object({
    name                   = string
    address_prefix         = string
    next_hop_type          = string
    next_hop_in_ip_address = optional(string)
  }))
  default = []

  validation {
    condition = alltrue([
      for r in var.routes :
      contains(["VirtualAppliance", "VnetLocal", "Internet", "None", "VirtualNetworkGateway"], r.next_hop_type)
    ])
    error_message = "next_hop_type must be one of: 'VirtualAppliance', 'VnetLocal', 'Internet', 'None', 'VirtualNetworkGateway'."
  }
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}
