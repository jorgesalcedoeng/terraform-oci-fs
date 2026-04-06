output "public_ips" {
  value = [for vm in oci_core_instance.vm : vm.public_ip]
}