resource "cloudflare_zero_trust_dns_location" "zero_trust_dns_locations" {
  for_each = var.zero_trust_dns_locations

  account_id             = each.value.account_id
  name                   = each.value.name
  client_default         = each.value.client_default
  dns_destination_ips_id = each.value.dns_destination_ips_id
  ecs_support            = each.value.ecs_support
  endpoints              = each.value.endpoints
  max_ttl                = each.value.max_ttl
  networks               = each.value.networks
}

