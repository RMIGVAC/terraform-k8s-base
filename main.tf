# Despliegue en AWS
module "k8s_aws" {
  source      = "./modules/aws_vms"
  count       = var.target_cloud == "aws" ? 1 : 0
  num_masters = var.master_count
  num_workers = var.worker_count
  ami         = "ami-0c55b159cbfafe1f0" # Ubuntu 22.04 LTS
}

# Despliegue en Azure
module "k8s_azure" {
  source      = "./modules/azure_vms"
  count       = var.target_cloud == "azure" ? 1 : 0
  num_masters = var.master_count
  num_workers = var.worker_count
  os_image    = "Canonical:0001-com-ubuntu-server-jammy:22_04-lts:latest" 
}

# Despliegue en GoogleCloud
module "k8s_gcp" {
  source      = "./modules/gcp_vms"
  count       = var.target_cloud == "gcp" ? 1 : 0
  num_masters = var.master_count
  num_workers = var.worker_count
  os_image    = "projects/ubuntu-os-cloud/global/images/family/ubuntu-2204-lts"
}

# Despliegue en VMWARE
module "k8s_vsphere" {
  source      = "./modules/vsphere_vms"
  count       = var.target_cloud == "vsphere" ? 1 : 0
  num_masters = var.master_count
  num_workers = var.worker_count
  template    = "ubuntu-22-template"
  datastore   = "datastore1"
}

# Despliegue en OpenStack
module "k8s_openstack" {
  source      = ".modules/os_vms"
  count       = var.target_cloud == "openstack" ? 1 : 0
  num_masters = var.master_count
  num_workers = var.worker_count
  image_name  = "ubuntu-22.04"
  flavor_name = "m1.medium"
}
