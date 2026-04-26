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

variable "loc" {
  description = "Ubicación de Azure"
  type        = string
}

variable "rg_name" {
  description = "Nombre del resource group"
  type        = string
}
