variable "num_masters" {
  default = 3
}

variable "num_workers" {
  default = 5
}

variable "loc" {
  description = "Ubicación de Azure"
  type        = string
}

variable "rg" {
  description = "Nombre del resource group"
  type        = string
}

variable "image_id" {
  description = "ID de la imagen"
  type        = string
}