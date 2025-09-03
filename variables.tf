variable "region" {
  default = "us-east-1"
}

variable "project" {
  default = "hello-world"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "subnet_a_cidr" {
  default = "10.0.1.0/24"
}

variable "subnet_b_cidr" {
  default = "10.0.2.0/24"
}

variable "az_a" {
  default = "us-east-1a"
}

variable "az_b" {
  default = "us-east-1b"
}
