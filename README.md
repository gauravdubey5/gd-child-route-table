# gd-child-route-table: Azure Route Table Terraform Module

This child module creates and manages an Azure Route Table with parameterized User Defined Routes (UDR) and BGP route propagation controls.

Part of the **Azure Parent–Child Infrastructure Architecture** under GitHub account `gauravdubey5`.

## Features

- Route Table creation with optional BGP route propagation suppression
- Typed, validated custom routes (`VirtualAppliance`, `VnetLocal`, `Internet`, `None`, `VirtualNetworkGateway`)
- Standardized tagging and metadata
- Compatible with Terraform `>= 1.5.0` and AzureRM provider `>= 3.75.0, < 5.0.0`

## Prerequisites

- Existing Resource Group (`gd-child-rg`)
- Azure CLI or Service Principal authentication

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `name` | Name of the Route Table (1-80 chars) | `string` | n/a | yes |
| `resource_group_name` | Name of the parent Resource Group | `string` | n/a | yes |
| `location` | Azure Region for deployment | `string` | n/a | yes |
| `disable_bgp_route_propagation` | Disable BGP route propagation | `bool` | `false` | no |
| `routes` | List of route definitions | `list(object)` | `[]` | no |
| `tags` | Map of tags applied to the Route Table | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The Resource ID of the Route Table |
| `name` | The Name of the Route Table |
| `subnets` | Collection of subnet IDs associated with this Route Table |

## Example Usage

```hcl
module "route_table" {
  source = "git::https://github.com/gauravdubey5/gd-child-route-table.git?ref=v1.0.0"

  name                          = "rt-egress-dev-001"
  resource_group_name           = module.rg.name
  location                      = module.rg.location
  disable_bgp_route_propagation = false

  routes = [
    {
      name                   = "to-firewall"
      address_prefix         = "0.0.0.0/0"
      next_hop_type          = "VirtualAppliance"
      next_hop_in_ip_address = "10.10.100.4"
    }
  ]

  tags = {
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}
```

## Security Considerations

- Use UDRs to force outbound egress through a firewall or Network Virtual Appliance (NVA) rather than direct internet egress.
- Disable BGP propagation for isolated DMZ subnets when necessary to prevent route leaking from ExpressRoute / VPN.

## Cost Considerations

- Azure Route Tables and route definitions incur **$0.00 / month** in Azure.

## Testing & Verification

```bash
terraform fmt -check
terraform init -backend=false
terraform validate
terraform test
```
