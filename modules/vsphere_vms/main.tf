# Instancia tipo Master
resource "vsphere_virtual_machine" "k8s_master" {
  count            = var.num_masters
  name             = "k8s-master-${count.index}"
  resource_pool_id = data.vsphere_resource_pool.pool.id
  datastore_id     = data.vsphere_datastore.ds.id

  num_cpus = var.master_num_cpus
  memory   = var.master_memory

  guest_id = "ubuntu64Guest"
  network_interface { network_id = data.vsphere_network.net.id }
  disk { label = "disk0"; size = var.master_disk_size }
}

# Instancia tipo Worker
resource "vsphere_virtual_machine" "k8s_worker" {
  count            = var.num_workers
  name             = "k8s-worker-${count.index}"
  resource_pool_id = data.vsphere_resource_pool.pool.id
  datastore_id     = data.vsphere_datastore.ds.id

  num_cpus = var.worker_num_cpus
  memory   = var.worker_memory

  guest_id = "ubuntu64Guest"
  network_interface { network_id = data.vsphere_network.net.id }
  disk { label = "disk0"; size = var.worker_disk_size}
}
