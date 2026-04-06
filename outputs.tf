output "vcn_id" {
  value = module.network.vcn_id
}

output "public_subnet_id" {
  value = module.network.public_subnet_id
}

output "private_subnet_id" {
  value = module.network.private_subnet_id
}

output "public_ips" {
  value = module.compute.public_ips
}

output "mount_ip" {
  value = module.fs.mount_ip
}