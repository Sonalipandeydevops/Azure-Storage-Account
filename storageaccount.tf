resource "azurerm_storage_account" "example" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.myazurestorageaccount.name
  location                 = azurerm_resource_group.myazurestorageaccount.location # implicit dependency
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    lob         = local.common_tags.lob
    environment = var.environment
    Owner = "Sonali"
  }

blob_properties {
    versioning_enabled = true
  }

}

