# TODO (Part 2): output "vpc_ids": a map of environment name to VPC id, built from the module outputs.
output "vpc_ids" {
  description = "VPC id of each environment, by environment name"
  value       = { for env, network in module.network : env => network.vpc_id }
}