variable "region" {}
variable "vpc_cidr" {}
variable "public_subnets" {
  type = map(string)
}
variable "nat_subnets" {
  type = map(string)
}

variable "private_subnets_app" {
  type = map(string)
}

variable "private_subnets_db" {
  type = map(string)
}


variable "azs" {
  type = list(string)
}

