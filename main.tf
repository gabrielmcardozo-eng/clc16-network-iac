resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.vpc_name}-${var.environment}"
  }
}

resource "aws_subnet" "public" {
  for_each = var.subnet_layout

  vpc_id                  = aws_vpc.main.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, each.value.public_netnum)
  availability_zone       = each.key
  map_public_ip_on_launch = false

  tags = {
    Name = "${local.name_prefix}-public-${substr(each.key, -2, 2)}"
  }
}

resource "aws_subnet" "private" {
  for_each = var.subnet_layout

  vpc_id                  = aws_vpc.main.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, each.value.private_netnum)
  availability_zone       = each.key
  map_public_ip_on_launch = false

  tags = {
    Name = "${local.name_prefix}-private-${substr(each.key, -2, 2)}"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.name_prefix}-igw"
  }
}

resource "aws_eip" "nat" {
  for_each = var.subnet_layout

  domain = "vpc"

  tags = {
    Name = "${local.name_prefix}-eip-nat-${substr(each.key, -2, 2)}"
  }
}

resource "aws_nat_gateway" "main" {
  for_each = var.subnet_layout

  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = aws_subnet.public[each.key].id

  depends_on = [aws_internet_gateway.main]

  tags = {
    Name = "${local.name_prefix}-nat-${substr(each.key, -2, 2)}"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.name_prefix}-rt-public"
  }
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}

resource "aws_route_table_association" "public" {
  for_each = var.subnet_layout

  subnet_id      = aws_subnet.public[each.key].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" {
  for_each = var.subnet_layout

  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.name_prefix}-rt-private-${substr(each.key, -2, 2)}"
  }
}

resource "aws_route" "private_nat" {
  for_each = var.subnet_layout

  route_table_id         = aws_route_table.private[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main[each.key].id
}

resource "aws_route_table_association" "private" {
  for_each = var.subnet_layout

  subnet_id      = aws_subnet.private[each.key].id
  route_table_id = aws_route_table.private[each.key].id
}
resource "aws_default_security_group" "main" {
  vpc_id = aws_vpc.main.id

  ingress = []
  egress  = []

  tags = {
    Name = "${local.name_prefix}-default-sg"
  }
}
resource "aws_flow_log" "main" {
  vpc_id               = aws_vpc.main.id
  traffic_type         = "ALL"
  log_destination_type = "s3"
  log_destination      = "arn:aws:s3:::${var.flow_logs_bucket}"

  tags = {
    Name = "${local.name_prefix}-flow-logs"
  }
}
