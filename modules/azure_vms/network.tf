resource "azurerm_network_interface" "k8s_nic" {
  count               = var.num_masters + var.num_workers
  name                = "k8s-nic-${count.index}"
  location            = var.loc
  resource_group_name = var.rg

  ip_configuration {
    name                          = "internal"
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface_security_group_association" "k8s_nsg_assoc" {
  count                     = var.num_masters + var.num_workers
  network_interface_id      = azurerm_network_interface.k8s_nic[count.index].id
  network_security_group_id = azurerm_network_security_group.k8s_nsg.id
}

resource "azurerm_network_security_group" "k8s_nsg" {
  name                = "k8s-nsg"
  location            = var.loc
  resource_group_name = var.rg

  security_rule {
    name                       = "AllowInternalK8s"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix    = "VirtualNetwork"
    destination_address_prefix = "VirtualNetwork"
  }
}
