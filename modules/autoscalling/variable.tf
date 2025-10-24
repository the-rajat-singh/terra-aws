variable "sg_id" {
}

variable "pub_sn2" {
}

variable "pub_sn" {
}

variable "newvpc" {
}

variable "tg_arn" {
}

variable "lb_dns" {
}



variable "ami_id" {
  default = "ami-0521bc4c70257a054"
}
variable "instance_type" {
  default = "t3.micro"
}
variable "key" {
  default = "first"
}
variable "desire_capcity" {
  default = 1
}
variable "max_no" {
  default = 1
}
variable "min_no" {
  default = 1
}
variable "webserver_name" {
  default = "web_server"
}
