output "id" {
  value = azurerm_virtual_network.vnet.id
}
output "subnet_id" {
  value = tolist(azurerm_virtual_network.vnet.subnet)[0]["id"]
}