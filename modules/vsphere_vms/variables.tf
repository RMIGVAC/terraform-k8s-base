variable "template" {
  description = "Nombre de la template"
  type        = string
}

variable "datastore" {
  description = "Nombre del datastore"
  type        = string
}

variable "master_num_cpus" {
  description = "Número de CPUs para masters"
  default     = 2
}

variable "master_memory" {
  description = "Memoria para masters (MB)"
  default     = 4096
}

variable "worker_num_cpus" {
  description = "Número de CPUs para workers"
  default     = 4
}

variable "worker_memory" {
  description = "Memoria para workers (MB)"
  default     = 16384
}

variable "master_disk_size" {
  description = "Tamaño del disco para masters (GB)"
  default     = 100
}

variable "worker_disk_size" {
  description = "Tamaño del disco para workers (GB)"
  default     = 200
}