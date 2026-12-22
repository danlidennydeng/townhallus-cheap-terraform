resource "aws_route53_zone" "townhallus" {
  name = "townhallus.com"
}

output "route53_nameservers" {
  value = aws_route53_zone.townhallus.name_servers
}
