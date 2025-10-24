module "VPC" {
  source = "./modules/vpc"

  vpc_range = "10.31.0.0/16"
  vpc_name  = "myvpc"

  subnet_pub_range   = "10.31.1.0/24"
  avail_zone_pub_sn  = "ap-south-1a"
  public_subnet_name = "public_subnet"

  subnet2_pub_range   = "10.31.2.0/24"
  avail_zone_pub_sn2  = "ap-south-1b"
  public_subnet2_name = "public_subnet2"

  subnet_pvt_range    = "10.31.3.0/24"
  avail_zone_pvt_sn   = "ap-south-1b"
  private_subnet_name = "private_subnet"

  internate_gateway_name = "new_IGW"

  nat_gateway_name = "new_NAT"

  igw_route_table_name = "public_ec2"
  nat_route_table_name = "private_ec2"
}

module "LB" {
  source  = "./modules/loadbalancer"
  newvpc  = module.VPC.vpcid
  pub_sn  = module.VPC.pubsn
  pub_sn2 = module.VPC.pubsn2
  sg_id   = module.EC2.sg_id

  lb_name = "newLB"
  tg_name = "newTG"
}

module "DNS" {
  source     = "./modules/route53"
  lb_dns     = module.LB.lb_dns
  lb_zone_id = module.LB.lb_zone_id

  domain_name = "churu.online"
  record_type = "A"
}

module "EC2" {
  source  = "./modules/instance"
  newvpc  = module.VPC.vpcid
  pub_sn  = module.VPC.pubsn
  pub_sn2 = module.VPC.pubsn2
  pri_sn  = module.VPC.prisn

  sg_name        = "new_SG"
  ami_id         = "ami-0521bc4c70257a054"
  instance_type  = "t2.micro"
  key            = "second"
  db_server_name = "db-server"
}

module "AS" {
  source  = "./modules/autoscalling"
  newvpc  = module.VPC.vpcid
  pub_sn  = module.VPC.pubsn
  pub_sn2 = module.VPC.pubsn2
  sg_id   = module.EC2.sg_id
  tg_arn  = module.LB.tg_arn
  lb_dns  = module.LB.lb_dns


  ami_id         = "ami-0521bc4c70257a054"
  instance_type  = "t2.micro"
  key            = "first"
  desire_capcity = 1
  max_no         = 1
  min_no         = 1
  webserver_name = "web-server"


}
module "DB" {
  source = "./modules/database"
}


variable "region" { #defining region variable here
  type    = string
  default = "ap-south-1"
}
