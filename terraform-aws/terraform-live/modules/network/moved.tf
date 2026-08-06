moved {
  from = aws_subnet.public
  to   = aws_subnet.public["0"]
}

moved {
  from = aws_route_table_association.public
  to   = aws_route_table_association.public["0"]
}
