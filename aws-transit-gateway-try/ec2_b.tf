resource "aws_security_group" "b" {
  vpc_id = aws_vpc.b.id
  name   = "${var.identifier}-sg-b"

  tags = {
    Name = "${var.identifier}-sg-b"
  }
}

resource "aws_vpc_security_group_ingress_rule" "b_icmp" {
  security_group_id = aws_security_group.b.id
  cidr_ipv4         = aws_vpc.a.cidr_block
  ip_protocol       = "icmp"
  from_port         = -1
  to_port           = -1
}

resource "aws_vpc_security_group_egress_rule" "b_all" {
  security_group_id = aws_security_group.b.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "b" {
  ami                         = data.aws_ssm_parameter.al2023_arm64.value
  instance_type               = "t4g.nano"
  subnet_id                   = aws_subnet.b.id
  vpc_security_group_ids      = [aws_security_group.b.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_ssm.name
  associate_public_ip_address = true

  tags = {
    Name = "${var.identifier}-ec2-b"
  }
}
