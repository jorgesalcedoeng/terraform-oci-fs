resource "oci_file_storage_file_system" "fs" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id      = var.compartment_ocid
  display_name        = "${var.project_name}-fs"
}

resource "oci_file_storage_mount_target" "mt" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id      = var.compartment_ocid
  display_name        = "${var.project_name}-mt"
  subnet_id           = var.private_subnet_id
  nsg_ids             = [var.private_nsg_id]
}

resource "oci_file_storage_export_set" "export_set" {
  display_name        = "${var.project_name}-export-set"
  mount_target_id     = oci_file_storage_mount_target.mt.id
}

resource "oci_file_storage_export" "export" {
  export_set_id = oci_file_storage_export_set.export_set.id
  file_system_id = oci_file_storage_file_system.fs.id
  path          = "/fss"

  export_options {
    source = var.vcn_cidr
    require_privileged_source_port = false
    access = "READ_WRITE"
    identity_squash = "NONE"
  }

}
