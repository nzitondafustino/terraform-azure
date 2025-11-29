variable "subnets" {
  type = map(object({
    name = string
    id   = number
  }))

  default = {
    "subnet1" = {
      "name" = "subnet1",
      "id"   = 1
    }
    "subnet2" = {
      "name" = "subnet2",
      "id"   = 2
    }
  }
}

variable "nic_name" {
  type    = string
  default = "vm-nic"
}