#creating new security group

resource "aws_security_group" "new_sg" {
  name        = var.sg_name
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = var.newvpc
  tags = {
    Name = var.sg_name
  }
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.new_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.new_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
resource "aws_vpc_security_group_ingress_rule" "db" {
  security_group_id = aws_security_group.new_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 3306
  ip_protocol       = "tcp"
  to_port           = 3306
}
resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.new_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}



#generating keys

resource "aws_key_pair" "first" {
  key_name   = "first"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC2JfhJ5ognrnyzXvbd5uj2CGqWELC4zKn2pnmjOImu7SlRdu4NpbdWdWRKEMKxBuG3DQ2kQHdtF+WG2+xnhtT5CkufNkr3NahrtCBbhgLiZqD6xG4NNLh7bJKlNZmZDuFb52+JiSVaXB4bR3yF2CJ/OtKGYAW53BYSn5HFCslYBDiJCoS/uxv5O10wQ6qelGbYIYOUQR82nP1kw/3o31Rz5lN1o2K2MID20wJktd15h0ZeSobimz/wUJmRWIO4bhwGqkm0vzoMWhj5k6WUilGhlqJ1TS1v33sXPpKMLc8EpZlFa/I1NCU5owMaQBRcso+/vUVwf/BnBNz5xtp2fQsIUMfSnaHeTaNhbrWQr/rq2761anTFuSSds8l3Xy75YN7eD9kU9TUyrEQcHuRtPMmNh/RZ+Bvq6XqKVNU36oPv7Sp8iwY3MLNpwI7XOtS4ABSdhyM1g7zkY+oyTV6958tgywAjTxHNnvEGl9J724zUNM/5NO1CxK56pJcyLPrJSh0= root@TF-proj"
}
resource "aws_key_pair" "second" {
  key_name   = "second"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQCqWITP+FGdGYC5YWehSlk4f5dt5NA5m1ybnRIhSD0u72J5UToZ2U1YHKgw7JdxnaMw2cAF3F3wg5MaCvqPC2gKICTE1MhlzpnzUgOaCwigGvYvbk4SOSOI6W4XJaqCLtYEXP5aMF4UJe6wrp4bQpN8RJwnMFIlL6FsQOR8A0ETmtAGOFGQKdFhfViM+3WSb/gmnK9vDXfYinbyjOJiXtw5HoqHzLUYINrlyPCgOrGNJZcdlblZzMN6KnHktisgHr4RHg2AI9p9fcEFkCFSR6BNI+natwThsuyXl17kChKGHgfwZI16U/tte7I7+AMyOQCJtREhYCBUKCY0EUZRjWKLzvXdPoemwnOoI9JUiq39cKONU5HJOdzi9Wz2aZKepGZ+TmNd0gbAYS53c0F1tn5DjVWz99IQQk6SgmaEkc1hL1MW55rvYNIvLHdWkrG83k5LA/SWmprgy1pUmUQLx2xNodQWqN0OuuqcXmm0/DBUsk8/XhpWhTZLa+hS7T1/8YM= root@TF-proj"
}

#creating DB

resource "aws_instance" "dbserver" {
  ami                         = var.ami_id
  key_name                    = var.key
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.new_sg.id]
  subnet_id                   = var.pri_sn
  associate_public_ip_address = "false"
  user_data_base64 = base64encode(<<-EOF
    #!/bin/bash
    yum update -y
    yum install -y mariadb-server
    systemctl start mariadb
    systemctl enable mariadb
    
    mysqladmin -u root password '123'
    hostnamectl set-hostname database
    chmod 400 second

  EOF
  )
  tags = {
    Name = var.db_server_name
  }
}

