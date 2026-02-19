output "instance_public_ip" {
  value = aws_instance.app_instance[*].public_ip
}

output "alb_dns" {
  value = aws_lb.app_lb[*].dns_name
}
