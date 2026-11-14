mock_provider "azurerm" {}

run "verify_route_table_plan" {
  command = plan

  variables {
    name                          = "rt-test-unit-001"
    resource_group_name           = "rg-test-rt"
    location                      = "eastus2"
    bgp_route_propagation_enabled = false
    routes = [
      {
        name                   = "route-to-fw"
        address_prefix         = "0.0.0.0/0"
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = "10.0.0.4"
      }
    ]
    tags = {
      Environment = "test"
    }
  }

  assert {
    condition     = azurerm_route_table.rt.name == "rt-test-unit-001"
    error_message = "Route table name did not match expected value"
  }

  assert {
    condition     = azurerm_route_table.rt.bgp_route_propagation_enabled == false
    error_message = "BGP route propagation should be disabled"
  }

  assert {
    condition     = length(azurerm_route_table.rt.route) == 1
    error_message = "Route table should have exactly 1 route"
  }
}
