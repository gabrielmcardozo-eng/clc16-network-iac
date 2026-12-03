moved {
  from = aws_subnet.public
  to   = aws_subnet.public["us-east-1a"]
}

moved {
  from = aws_subnet.private
  to   = aws_subnet.private["us-east-1a"]
}

moved {
  from = aws_eip.nat
  to   = aws_eip.nat["us-east-1a"]
}

moved {
  from = aws_nat_gateway.main
  to   = aws_nat_gateway.main["us-east-1a"]
}

moved {
  from = aws_route_table.private
  to   = aws_route_table.private["us-east-1a"]
}

moved {
  from = aws_route.private_nat
  to   = aws_route.private_nat["us-east-1a"]
}

moved {
  from = aws_route_table_association.public
  to   = aws_route_table_association.public["us-east-1a"]
}

moved {
  from = aws_route_table_association.private
  to   = aws_route_table_association.private["us-east-1a"]
}
