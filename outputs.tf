output "mysql_flexible_server" {
  description = "The MySQL Flexible Server resource object. Marked sensitive because it contains administrator credentials."
  value       = azurerm_mysql_flexible_server.this
  sensitive   = true
}

output "mysql_flexible_databases" {
  description = "A map of MySQL Flexible Database resource objects, keyed by database name."
  value       = azurerm_mysql_flexible_database.this
}

output "mysql_flexible_server_active_directory_administrator" {
  description = "The Microsoft Entra administrator resource for the server, or null when Entra auth is not configured."
  value       = try(azurerm_mysql_flexible_server_active_directory_administrator.this[0], null)
}
