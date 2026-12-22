resource "aws_route53_record" "frontend_root" {
  zone_id = aws_route53_zone.townhallus.zone_id
  name    = "townhallus.com"
  type    = "A"
  ttl     = 300

  records = ["216.198.79.1"]
}
resource "aws_route53_record" "frontend_www" {
  zone_id = aws_route53_zone.townhallus.zone_id
  name    = "www.townhallus.com"
  type    = "CNAME"
  ttl     = 300

  records = [
    "72d5a06ce62941da.vercel-dns-017.com"
  ]
}
