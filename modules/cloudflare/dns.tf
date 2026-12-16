# patkub.vip - Cloudflare DNS Records

data "cloudflare_zone" "zone_1" {
  zone_id = var.cf_zone_id
}

# Email Security Records
resource "cloudflare_dns_record" "email_1" {
  content = "\"v=DMARC1; p=reject; sp=reject; adkim=s; aspf=s;\""
  name    = "_dmarc.${data.cloudflare_zone.zone_1.name}"
  proxied = false
  ttl     = 1
  type    = "TXT"
  zone_id = var.cf_zone_id
}

resource "cloudflare_dns_record" "email_2" {
  content = "\"v=DKIM1; p=\""
  name    = "*._domainkey.${data.cloudflare_zone.zone_1.name}"
  proxied = false
  ttl     = 1
  type    = "TXT"
  zone_id = var.cf_zone_id
}

resource "cloudflare_dns_record" "email_3" {
  content = "\"v=spf1 -all\""
  # patkub.vip
  name    = data.cloudflare_zone.zone_1.name
  proxied = false
  ttl     = 1
  type    = "TXT"
  zone_id = var.cf_zone_id
}

# Cloudflare Tunnel for Meerkat SSH
resource "cloudflare_dns_record" "meerkat_ssh" {
  content = "${cloudflare_zero_trust_tunnel_cloudflared.meerkat_zero_trust_tunnel_cloudflared.id}.cfargotunnel.com"
  name    = "meerkat.${data.cloudflare_zone.zone_1.name}"
  proxied = true
  ttl     = 1
  type    = "CNAME"
  zone_id = var.cf_zone_id
}

# End patkub.vip - Cloudflare DNS Records
