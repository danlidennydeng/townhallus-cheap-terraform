
locals {
  api_secret_names = toset([
    "MONGO",
    "JWT_SECRET",
    "MAILTRAP_TOKEN",
    "IPINFO_TOKEN"
  ])
}

resource "aws_secretsmanager_secret" "api" {
  for_each = local.api_secret_names

  name                    = "townhallus/prod/${each.key}"
  description             = "Production secret for TownhallUS API: ${each.key}"
  recovery_window_in_days = 30
}

# Allow the Beanstalk EC2 role to read only these secrets.
resource "aws_iam_role_policy" "api_secrets" {
  name = "townhallus-api-read-secrets"
  role = aws_iam_role.beanstalk_ec2.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "secretsmanager:GetSecretValue",
        "secretsmanager:DescribeSecret"
      ]
      Resource = [
        for secret in aws_secretsmanager_secret.api :
        secret.arn
      ]
    }]
  })
}
