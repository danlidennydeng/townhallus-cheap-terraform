# Retrieve the existing default VPC in us-east-2
data "aws_vpc" "default" {
  default = true
}
