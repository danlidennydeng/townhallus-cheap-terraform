
# Security group for the public ALB
resource "aws_security_group" "alb" {
  name_prefix = "townhallus-alb-"
  description = "ALB for TownhallUS API"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    Name = "townhallus-alb-sg"
  }
}

# Allow HTTPS to the ALB
resource "aws_vpc_security_group_ingress_rule" "alb_https" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

# Allow outbound traffic from the ALB
resource "aws_vpc_security_group_egress_rule" "alb_outbound" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# Security group for EC2 instances
resource "aws_security_group" "ec2" {
  name_prefix = "townhallus-ec2-"
  description = "EC2 instances for TownhallUS API"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    Name = "townhallus-ec2-sg"
  }
}

# Only allow the ALB to reach EC2 via HTTP
resource "aws_vpc_security_group_ingress_rule" "ec2_from_alb" {
  security_group_id            = aws_security_group.ec2.id
  referenced_security_group_id = aws_security_group.alb.id

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}

# Allow EC2 outbound traffic
resource "aws_vpc_security_group_egress_rule" "ec2_outbound" {
  security_group_id = aws_security_group.ec2.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
