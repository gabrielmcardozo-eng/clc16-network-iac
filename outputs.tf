output "vpc_id" {
  description = "ID da VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs das subnets publicas por AZ"

  value = {
    for az, subnet in aws_subnet.public :
    az => subnet.id
  }
}

output "private_subnet_ids" {
  description = "IDs das subnets privadas por AZ"

  value = {
    for az, subnet in aws_subnet.private :
    az => subnet.id
  }
}

output "nat_public_ips" {
  description = "IPs publicos dos NAT Gateways por AZ"

  value = {
    for az, eip in aws_eip.nat :
    az => eip.public_ip
  }
}

output "available_azs" {
  description = "Zonas de disponibilidade da regiao"
  value       = data.aws_availability_zones.available.names
}
