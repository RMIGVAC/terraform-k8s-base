variable "ami" {
  description = "AMI de la instancia"
  type        = string
}

variable "master_instance_type" {
  description = "Tipo de instancia para masters"
  default     = "t3.medium"
}

variable "worker_instance_type" {
  description = "Tipo de instancia para workers"
  default     = "t3.large"
}