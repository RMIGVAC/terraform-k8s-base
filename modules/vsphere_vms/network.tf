data "vsphere_network" "network" {
  name          = "K8S-Isolated-VLAN-100" 
  datacenter_id = data.vsphere_datacenter.dc.id
}

network_interface {
  network_id = data.vsphere_network.network.id
}
