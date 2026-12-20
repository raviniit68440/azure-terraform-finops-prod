output "resource_group_name" { value = azurerm_resource_group.this.name }
output "cost_export_storage_id" { value = azurerm_storage_account.cost_exports.id }
