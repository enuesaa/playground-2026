data "aws_ssm_parameter" "al2023_arm64" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-arm64"
}

resource "aws_security_group" "a" {
  vpc_id = aws_vpc.a.id
  name   = "${var.identifier}-sg-a"

  tags = {
    Name = "${var.identifier}-sg-a"
  }
}

resource "aws_vpc_security_group_ingress_rule" "a_icmp" {
  security_group_id = aws_security_group.a.id
  cidr_ipv4         = aws_vpc.b.cidr_block
  ip_protocol       = "icmp"
  from_port         = -1
  to_port           = -1
}

resource "aws_vpc_security_group_egress_rule" "a_all" {
  security_group_id = aws_security_group.a.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "a" {
  ami                         = data.aws_ssm_parameter.al2023_arm64.value
  instance_type               = "t4g.nano"
  subnet_id                   = aws_subnet.a.id
  vpc_security_group_ids      = [aws_security_group.a.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_ssm.name
  associate_public_ip_address = true

  tags = {
    Name = "${var.identifier}-ec2-a"
  }
}
