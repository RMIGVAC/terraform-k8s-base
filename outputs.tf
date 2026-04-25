output "master_ips" {
  value = {
    aws       = try(module.k8s_aws[0].master_public_ips, [])
    azure     = try(module.k8s_azure[0].master_ips, [])
    gcp       = try(module.k8s_gcp[0].master_ips, [])
    vsphere   = try(module.k8s_vsphere[0].master_ips, [])
    openstack = try(module.k8s_openstack[0].master_ips, [])
  }
}
