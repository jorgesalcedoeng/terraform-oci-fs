data "oci_identity_availability_domains" "ads" {
  compartment_id = var.compartment_ocid
}

data "oci_core_private_ips" "mt_ips" {
  subnet_id = var.private_subnet_id

  filter {
    name   = "id"
    values = oci_file_storage_mount_target.mt.private_ip_ids
  }
}