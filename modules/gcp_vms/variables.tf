variable "image_id" {
  description = "ID de la imagen"
  type        = string
}

variable "master_machine_type" {
  description = "Tipo de máquina para masters"
  default     = "e2-medium"
}

variable "worker_machine_type" {
  description = "Tipo de máquina para workers"
  default     = "e2-standard-4"
}

variable "master_disk_size" {
  description = "Tamaño del disco para masters (GB)"
  default     = 100
}

variable "worker_disk_size" {
  description = "Tamaño del disco para workers (GB)"
  default     = 200
}