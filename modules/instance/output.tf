
output "sg_id" {
  value = aws_security_group.new_sg.id
}


output "private_ip" {
value = aws_instance.dbserver.private_ip
}
