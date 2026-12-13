variable "resource_group" {
  type = map(any)
}

variable "storage_account" {
  type = map(any)
}

variable "virtual_network" {
  type = map(any)
}

variable "subnet" {
  type = map(any)
}

variable "virtual_machine" {
  type = map(any)
}

variable "admin_password" {
  type      = string
  sensitive = true
}