output "vpc_id" {
  value = aws_vpc.this.id
}

output "sg_id" {
  value = aws_security_group.this.id
}

output "igw_id" {
  value = aws_internet_gateway.this.id
}
