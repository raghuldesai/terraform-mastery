resource "aws_route_table_association" "public-subnets" {
  count          = length(aws_subnet.public-subnet)
  subnet_id      = element(aws_subnet.public-subnet.*.id, count.index)
  route_table_id = aws_route_table.public-rt.id
}

resource "aws_route_table_association" "private-subnets" {
  count          = length(aws_subnet.private-subnet)
  subnet_id      = element(aws_subnet.private-subnet.*.id, count.index)
  route_table_id = aws_route_table.private-rt.id
}
