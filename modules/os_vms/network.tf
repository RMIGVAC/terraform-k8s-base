resource "openstack_compute_secgroup_v2" "k8s_sg" {
  name        = "k8s_nodes"
  description = "Seguridad para nodos K8s"
}

resource "openstack_networking_secgroup_rule_v2" "internal_ingress_v4" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = ""
  remote_group_id   = openstack_networking_secgroup_v2.k8s_sg.id
  security_group_id = openstack_networking_secgroup_v2.k8s_sg.id
}
