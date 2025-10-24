

resource "aws_launch_template" "temp" {
  name_prefix   = "app-lt"
  image_id      = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key
  user_data = base64encode(<<-EOF
#!/bin/bash

sudo dnf install vim httpd -y
sudo systemctl enable httpd --now 
sudo echo "<center><h1>the terraform project</h1><center>" > /var/www/html/index.html
sudo hostnamectl set-hostname bastion-host
sudo echo "-----BEGIN OPENSSH PRIVATE KEY-----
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
c4JcJ821fVCwAAAAxyb290QFRGLXByb2o=
-----END OPENSSH PRIVATE KEY-----" > second
chmod 400 second
dnf install mariadb -y
EOF
  )

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.sg_id]
  }
}

resource "aws_autoscaling_group" "asg" {
  desired_capacity = var.desire_capcity
  max_size         = var.max_no
  min_size         = var.min_no
  vpc_zone_identifier = [
    var.pub_sn,
    var.pub_sn2
  ]
  force_delete = true
  launch_template {
    id      = aws_launch_template.temp.id
    version = "$Latest"
  }

  target_group_arns = [var.tg_arn]

  tag {
    key                 = "Name"
    value               = var.webserver_name
    propagate_at_launch = true
  }
}


