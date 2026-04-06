output "mount_ip" {
  value = data.oci_core_private_ips.mt_ips.private_ips[0].ip_address
}