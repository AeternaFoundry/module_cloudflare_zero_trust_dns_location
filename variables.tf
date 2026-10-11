variable "zero_trust_dns_locations" {
  description = <<EOT
Map of zero_trust_dns_locations, attributes below
Required:
    - account_id
    - name
Optional:
    - client_default
    - dns_destination_ips_id
    - ecs_support
    - endpoints
    - max_ttl
    - networks
EOT

  type = map(object({
    account_id             = string
    name                   = string
    client_default         = optional(bool)
    dns_destination_ips_id = optional(string)
    ecs_support            = optional(bool)
    endpoints = optional(object({
      doh = object({
        enabled = optional(bool)
        networks = optional(list(object({
          network = string
        })))
        require_token = optional(bool)
      })
      dot = object({
        enabled = optional(bool)
        networks = optional(list(object({
          network = string
        })))
      })
      ipv4 = object({
        enabled = optional(bool)
      })
      ipv6 = object({
        enabled = optional(bool)
        networks = optional(list(object({
          network = string
        })))
      })
    }))
    max_ttl = optional(object({
      mode     = string
      ttl_secs = optional(number)
    }))
    networks = optional(list(object({
      network = string
    })))
  }))
}

