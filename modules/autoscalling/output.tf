output "asg_min_size" {
  value = aws_autoscaling_group.asg.min_size
}

output "asg_max_size" {
  value = aws_autoscaling_group.asg.max_size
}

output "asg_desired_capacity" {
  value = aws_autoscaling_group.asg.desired_capacity
}


