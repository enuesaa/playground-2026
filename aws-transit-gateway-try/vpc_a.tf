resource "aws_vpc" "a" {
  cidr_block = "10.1.0.0/16"

  tags = {
    Name = "${var.identifier}-vpc-a"
  }
}

resource "aws_subnet" "a" {
  vpc_id     = aws_vpc.a.id
  cidr_block = "10.1.1.0/24"

  tags = {
    Name = "${var.identifier}-subnet-a"
  }
}

resource "aws_route_table" "a" {
  vpc_id = aws_vpc.a.id

  tags = {
    Name = "${var.identifier}-rt-a"
  }
}

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.a.id
  route_table_id = aws_route_table.a.id
}

resource "aws_internet_gateway" "a" {
  vpc_id = aws_vpc.a.id

  tags = {
    Name = "${var.identifier}-igw-a"
  }
}

resource "aws_route" "a_to_internet" {
  route_table_id         = aws_route_table.a.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.a.id
}

resource "aws_route" "a_to_b" {
  route_table_id         = aws_route_table.a.id
  destination_cidr_block = aws_vpc.b.cidr_block
  transit_gateway_id     = aws_ec2_transit_gateway.main.id

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.a]
}
