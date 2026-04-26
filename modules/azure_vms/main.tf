resource "azurerm_linux_virtual_machine" "master" {
  count                  = var.num_masters
  name                   = "master-${count.index}"
  resource_group_name    = var.rg
  location               = var.loc
  size                   = "Standard_D2s_v3"
  network_interface_ids  = [azurerm_network_interface.k8s_nic[count.index].id]

  os_disk { 
    storage_account_type = "Standard_LRS"
    disk_size_gb         = 100
  }
  source_image_id        = var.image_id
}

resource "azurerm_linux_virtual_machine" "worker" {
  count                  = var.num_workers
  name                   = "worker-${count.index}"
  resource_group_name    = var.rg
  location               = var.loc
  size                   = "Standard_D4s_v3"
  network_interface_ids  = [azurerm_network_interface.k8s_nic[var.num_masters + count.index].id]

  os_disk { 
    storage_account_type = "Standard_LRS"
    disk_size_gb         = 200
  }
  source_image_id        = var.image_id
}
