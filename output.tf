
output "newvpcid" {
  value = module.VPC.vpcid
}
output "pub_sn_id" {
  value = module.VPC.pubsn
}
output "pub_sn2_id" {
  value = module.VPC.pubsn2
}
output "pri_sub_id" {
  value = module.VPC.prisn
}


output "name_servers" {
  value = module.DNS.name_servers
}


output "dns_name" {
  value = module.LB.lb_dns
}
output "zone_id" {
  value = module.LB.lb_zone_id
}


output "asg_min_size" {
  value = module.AS.asg_min_size
}

output "asg_max_size" {
  value = module.AS.asg_max_size
}

output "asg_desired_capacity" {
  value = module.AS.asg_desired_capacity
}

output "private_ip_of_dbserver" {
  value = module.EC2.private_ip
}
