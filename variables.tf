variable "networkmanager_transit_gateway_peerings" {
  description = <<EOT
Map of networkmanager_transit_gateway_peerings, attributes below
Required:
    - core_network_id
    - transit_gateway_arn
Optional:
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    core_network_id     = string
    transit_gateway_arn = string
    tags                = optional(map(string))
    tags_all            = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

