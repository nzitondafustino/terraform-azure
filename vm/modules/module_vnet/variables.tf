variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = string
}

variable "subnets" {
  type = map(object({
    name = string
    id   = number
  }))
}

variable "resource_group_name" {
  type    = string
  default = "learning"
}

variable "location" {
  type = string
}

variable "nsg_name" {
  type = string
}
