variable "virtual_machine" {
  type = map(any)
}

variable "admin_password" {
  type      = string
  sensitive = true
}