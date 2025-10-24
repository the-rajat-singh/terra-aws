output "lb_dns" {
  value = aws_lb.lb.dns_name
}

output "tg_arn" {
  value = aws_lb_target_group.tg.arn
}
output "lb_zone_id" {
  value = aws_lb.lb.zone_id
}
