
# --------------------------------------------------
# Elastic Beanstalk Service Role
# --------------------------------------------------

resource "aws_iam_role" "beanstalk_service" {
  name = "townhallus-nextjs-beanstalk-service-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "elasticbeanstalk.amazonaws.com"
      }
      Action = "sts:AssumeRole"
      Condition = {
        StringEquals = {
          "sts:ExternalId" = "elasticbeanstalk"
        }
      }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "beanstalk_health" {
  role = aws_iam_role.beanstalk_service.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkEnhancedHealth"
}

resource "aws_iam_role_policy_attachment" "beanstalk_updates" {
  role = aws_iam_role.beanstalk_service.name

  policy_arn = "arn:aws:iam::aws:policy/AWSElasticBeanstalkManagedUpdatesCustomerRolePolicy"
}

# --------------------------------------------------
# EC2 Instance Role
# --------------------------------------------------

resource "aws_iam_role" "beanstalk_ec2" {
  name = "townhallus-nextjs-beanstalk-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# Web application permissions
resource "aws_iam_role_policy_attachment" "beanstalk_web" {
  role = aws_iam_role.beanstalk_ec2.name

  policy_arn = "arn:aws:iam::aws:policy/AWSElasticBeanstalkWebTier"
}

# Allow administration through Systems Manager
resource "aws_iam_role_policy_attachment" "beanstalk_ssm" {
  role = aws_iam_role.beanstalk_ec2.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# --------------------------------------------------
# EC2 Instance Profile
# --------------------------------------------------

resource "aws_iam_instance_profile" "beanstalk_ec2" {
  name = "townhallus-nextjs-beanstalk-instance-profile"
  role = aws_iam_role.beanstalk_ec2.name
}
