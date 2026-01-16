output "alb_dns" {
  value = aws_lb.internal_alb.dns_name
}
