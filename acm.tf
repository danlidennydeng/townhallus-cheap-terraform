
# Request ACM certificate for Express.js API
resource "aws_acm_certificate" "api" {
  domain_name       = "api.townhallus.com"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "townhallus-api-certificate"
  }
}

# Create Route 53 DNS validation records
resource "aws_route53_record" "api_certificate_validation" {
  for_each = {
    for dvo in aws_acm_certificate.api.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  zone_id = aws_route53_zone.townhallus.zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = 300

  records = [each.value.record]

  allow_overwrite = true
}

# Wait for ACM to issue the certificate
resource "aws_acm_certificate_validation" "api" {
  certificate_arn = aws_acm_certificate.api.arn

  validation_record_fqdns = [
    for record in aws_route53_record.api_certificate_validation :
    record.fqdn
  ]
}
