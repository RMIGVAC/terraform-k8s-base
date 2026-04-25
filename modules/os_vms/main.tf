# Nodos Master
resource "openstack_compute_instance_v2" "master" {
  count           = var.num_masters
  name            = "k8s-master-${count.index}"
  image_name      = var.image_name
  flavor_name     = var.flavor_name
  security_groups = [openstack_networking_secgroup_v2.k8s_sg.name]
  network {
    name = var.network_name
  }
}

# Nodos Worker (Exactamente igual)
resource "openstack_compute_instance_v2" "worker" {
  count           = var.num_workers
  name            = "k8s-worker-${count.index}"
  image_name      = var.image_name
  flavor_name     = var.flavor_name
  security_groups = [openstack_networking_secgroup_v2.k8s_sg.name]
  network {
    name = var.network_name
  }
}
