output "vpcid" {
  value = aws_vpc.newvpc.id
}

output "pubsn" {
  value = aws_subnet.pub_sn.id
}

output "pubsn2" {
  value = aws_subnet.pub_sn2.id
}

output "prisn" {
  value = aws_subnet.pri_sn.id
}
