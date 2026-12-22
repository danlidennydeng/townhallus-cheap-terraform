resource "aws_route53_record" "google_verification" {
  zone_id = aws_route53_zone.townhallus.zone_id

  name = "townhallus.com"
  type = "TXT"
  ttl  = 300

  records = [
    "google-site-verification=9lpaaVgLt31YKEkCEMXCjbLfmluGmNOSEP9BQIvv5NU",
    "v=spf1 include:zohomail.com -all",
  ]
}