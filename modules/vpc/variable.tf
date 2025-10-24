variable "vpc_range" {
  default = "10.0.0.0/16"
}
variable "vpc_name" {
  default = "new_vpc"
}
variable "subnet_pub_range" {
  default = "10.0.1.0/24"
}
variable "avail_zone_pub_sn" {
  default = "ap-south-1a"
}
variable "public_subnet_name" {
  default = "public_subnet"
}
variable "subnet2_pub_range" {
  default = "10.0.2.0/24"
}
variable "avail_zone_pub_sn2" {
  default = "ap-south-1b"
}
variable "public_subnet2_name" {
  default = "public_subnet"
}
variable "subnet_pvt_range" {
  default = "10.0.0.0/24"
}
variable "avail_zone_pvt_sn" {
  default = "ap-south-1b"
}
variable "private_subnet_name" {
  default = "private_subnet"
}
variable "internate_gateway_name" {
  default = "new_igw"
}
variable "nat_gateway_name" {
  default = "new_nat"
}
variable "igw_route_table_name" {
  default = "igw_route_table"
}
variable "nat_route_table_name" {
  default = "nat_route_table"
}
