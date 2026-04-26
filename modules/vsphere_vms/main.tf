# Instancia tipo Master
resuorce "vsphere_virtual_machine" "k8s_master" {
  count            = var.num_masters
  name             = "k8s-master-${count.index}"
  resource_pool_id = data.vsphere_resource_pool.pool.id
  datastore_id     = data.vsphere_datastore.ds.id

  num_cpus = 2
  memory   = 4096

  guest_id = "ubuntu64Guest"
  network_interface { network_id = data.vsphere_network.net.id }
  disk { label = "disk0"; size = 100 }
}

# Instancia tipo Worker
resource "vsphere_virtual_machine" "k8s_worker" {
  count            = var.num_workers
  name             = "k8s-worker-${count.index}"
  resoure_pool_id  = data.vsphere_resource_pool.pool.id
  datastor_id      = data.vsphere_datastore.ds.id

  num_cpus = 4
  memory   = 16384

  gest_id = "ubuntu64Guest"
  network_interface { network_id = data.vsphere_network.net.id }
  disk { label = "disk0"; size = 200}
}
