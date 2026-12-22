# email.tf

# ============================================================
# Email Infrastructure - TownhallUS.com
# ============================================================

locals {
  email_domain  = "townhallus.com"
  email_zone_id = aws_route53_zone.townhallus.zone_id
}

# ============================================================
# 1. Customer Support Email - Zoho
# ============================================================

resource "aws_route53_record" "email_mx" {
  zone_id = local.email_zone_id
  name    = local.email_domain
  type    = "MX"
  ttl     = 300

  records = [
    "10 mx.zoho.com",
    "20 mx2.zoho.com",
    "50 mx3.zoho.com"
  ]
}

# ============================================================
# 2. Transactional Email - Mailtrap
# ============================================================

# Domain ownership verification
resource "aws_route53_record" "email_transactional_verification" {
  zone_id = local.email_zone_id
  name    = "mt23.${local.email_domain}"
  type    = "CNAME"
  ttl     = 300

  records = [
    "smtp.mailtrap.live"
  ]
}

# DKIM authentication - Selector 1
resource "aws_route53_record" "email_transactional_dkim1" {
  zone_id = local.email_zone_id
  name    = "rwmt1._domainkey.${local.email_domain}"
  type    = "CNAME"
  ttl     = 300

  records = [
    "rwmt1.dkim.smtp.mailtrap.live"
  ]
}

# DKIM authentication - Selector 2
resource "aws_route53_record" "email_transactional_dkim2" {
  zone_id = local.email_zone_id
  name    = "rwmt2._domainkey.${local.email_domain}"
  type    = "CNAME"
  ttl     = 300

  records = [
    "rwmt2.dkim.smtp.mailtrap.live"
  ]
}

# Custom domain tracking
resource "aws_route53_record" "email_transactional_tracking" {
  zone_id = local.email_zone_id
  name    = "mt-link.${local.email_domain}"
  type    = "CNAME"
  ttl     = 300

  records = [
    "t.mailtrap.live"
  ]
}

# ============================================================
# 3. Shared Email Authentication
# ============================================================

resource "aws_route53_record" "email_dmarc" {
  zone_id = local.email_zone_id
  name    = "_dmarc.${local.email_domain}"
  type    = "TXT"
  ttl     = 300

  records = [
    "v=DMARC1; p=none"
  ]
}