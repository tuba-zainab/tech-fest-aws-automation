output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "public_subnet_1_id" {
  description = "First public subnet ID"
  value       = aws_subnet.public_1.id
}

output "public_subnet_2_id" {
  description = "Second public subnet ID"
  value       = aws_subnet.public_2.id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = aws_route_table.public.id
}

output "security_group_id" {
  description = "Web security group ID"
  value       = aws_security_group.web_sg.id
}

output "instance_ids" {
  description = "EC2 instance IDs"
  value       = aws_instance.web[*].id
}

output "public_ips" {
  description = "Public IP addresses of the EC2 instances"
  value       = aws_instance.web[*].public_ip
}

output "public_dns" {
  description = "Public DNS names of the EC2 instances"
  value       = aws_instance.web[*].public_dns
}

output "load_balancer_dns" {
  description = "Public DNS name of the Tech Fest load balancer"
  value       = aws_lb.techfest.dns_name
}

output "load_balancer_url" {
  description = "Website URL through the load balancer"
  value       = "http://${aws_lb.techfest.dns_name}"
}
