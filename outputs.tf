
output "load_balancer_dns" {
  description = "Public DNS name of the Tech Fest load balancer"
  value       = aws_lb.techfest.dns_name
}

output "load_balancer_url" {
  description = "Website URL through the load balancer"
  value       = "http://${aws_lb.techfest.dns_name}"
}
