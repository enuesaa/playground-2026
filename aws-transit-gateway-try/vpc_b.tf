resource "aws_vpc" "b" {
  cidr_block = "10.2.0.0/16"

  tags = {
    Name = "${var.identifier}-vpc-b"
  }
}

resource "aws_subnet" "b" {
  vpc_id     = aws_vpc.b.id
  cidr_block = "10.2.1.0/24"

  tags = {
    Name = "${var.identifier}-subnet-b"
  }
}

resource "aws_route_table" "b" {
  vpc_id = aws_vpc.b.id

  tags = {
    Name = "${var.identifier}-rt-b"
  }
}

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.b.id
  route_table_id = aws_route_table.b.id
}

resource "aws_internet_gateway" "b" {
  vpc_id = aws_vpc.b.id

  tags = {
    Name = "${var.identifier}-igw-b"
  }
}

resource "aws_route" "b_to_internet" {
  route_table_id         = aws_route_table.b.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.b.id
}

resource "aws_route" "b_to_a" {
  route_table_id         = aws_route_table.b.id
  destination_cidr_block = aws_vpc.a.cidr_block
  transit_gateway_id     = aws_ec2_transit_gateway.main.id

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.b]
}
