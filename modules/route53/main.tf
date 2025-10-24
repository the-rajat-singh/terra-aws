resource "aws_route53_zone" "dnslb" {
  name = var.domain_name
}

resource "aws_route53_record" "Arecord1" {
  zone_id = aws_route53_zone.dnslb.zone_id
  name    = var.domain_name
  type    = var.record_type

  alias {
    name                   = var.lb_dns
    zone_id                = var.lb_zone_id
    evaluate_target_health = true
  }
}

