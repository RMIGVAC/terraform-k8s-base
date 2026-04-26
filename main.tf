# Despliegue en AWS
module "k8s_aws" {
  source               = "./modules/aws_vms"
  count                = var.target_cloud == "aws" ? 1 : 0
  num_masters          = var.master_count
  num_workers          = var.worker_count
  ami                  = "ami-0c55b159cbfafe1f0"
  master_instance_type = "t3.medium"
  worker_instance_type = "t3.large"
}

# Despliegue en Azure
module "k8s_azure" {
  source      = "./modules/azure_vms"
  count       = var.target_cloud == "azure" ? 1 : 0
  num_masters = var.master_count
  num_workers = var.worker_count
  loc        = var.loc
  rg         = var.rg_name
  image_id   = "Canonical:0001-com-ubuntu-server-jammy:22_04-lts:latest"
}

# Despliegue en GoogleCloud
module "k8s_gcp" {
  source               = "./modules/gcp_vms"
  count                = var.target_cloud == "gcp" ? 1 : 0
  num_masters          = var.master_count
  num_workers          = var.worker_count
  image_id             = "projects/ubuntu-os-cloud/global/images/family/ubuntu-2204-lts"
  master_machine_type = "e2-medium"
  worker_machine_type  = "e2-standard-4"
  master_disk_size    = 100
  worker_disk_size    = 200
}

# Despliegue en VMWARE
module "k8s_vsphere" {
  source            = "./modules/vsphere_vms"
  count             = var.target_cloud == "vsphere" ? 1 : 0
  num_masters       = var.master_count
  num_workers       = var.worker_count
  template          = "ubuntu-22-template"
  datastore         = "datastore1"
  master_num_cpus  = 2
  master_memory    = 4096
  worker_num_cpus  = 4
  worker_memory    = 16384
  master_disk_size = 100
  worker_disk_size = 200
}

# Despliegue en OpenStack
module "k8s_openstack" {
  source        = "./modules/os_vms"
  count         = var.target_cloud == "openstack" ? 1 : 0
  num_masters   = var.master_count
  num_workers   = var.worker_count
  image_name    = "ubuntu-22.04"
  flavor_name   = "m1.medium"
  network_name = "private"
}
