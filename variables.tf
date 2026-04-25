variable "target_cloud" {
  description = "Destino: aws, azure, gcp, openstack, vsphere,"
  type = string
}

variable "master_count" {
  default = 3
}

variable "worker_count" {
  default = 5
}

variable "instance_type" {
  description = "Tamano de la VM"
  default = "medium"
}
