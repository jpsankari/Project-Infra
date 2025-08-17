variable "region" {
  default = "ap-southeast-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "azs" {
  default = ["ap-southeast-1a", "ap-southeast-1b"]
}

variable "public_subnets" {
  default = {
    "ap-southeast-1a" = "10.0.1.0/24"
    "ap-southeast-1b" = "10.0.5.0/24"
  }
}

variable "nat_subnets" {
  default = {
    "ap-southeast-1a" = "10.0.2.0/24"
    "ap-southeast-1b" = "10.0.6.0/24"
  }
}

variable "app_subnets" {
  default = {
    "ap-southeast-1a" = "10.0.3.0/24"
    "ap-southeast-1b" = "10.0.7.0/24"
  }
}

variable "db_subnets" {
  default = {
    "ap-southeast-1a" = "10.0.4.0/24"
    "ap-southeast-1b" = "10.0.8.0/24"
  }
}
