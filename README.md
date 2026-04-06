# 🚀 Terraform OCI File Storage Lab  
## Despliegue de File System NFS con Instancias en Oracle Cloud Infrastructure

---

## 📌 Descripción

Este proyecto implementa una solución completa de Infrastructure as Code (IaC) en Oracle Cloud Infrastructure (OCI) utilizando Terraform.

Permite desplegar una arquitectura donde múltiples instancias de cómputo acceden a un filesystem compartido (NFS) mediante File Storage Service (FSS).

---

## 🏗️ Arquitectura

Internet
   │
   ▼
Public Subnet (VMs)
   │
   ▼
Private Subnet (Mount Target)
   │
   ▼
File Storage (FSS)

---

## 📁 Estructura del Proyecto

oci-fs/
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── versions.tf
├── terraform.tfvars
├── modules/
│   ├── network/
│   ├── compute/
│   └── fs/
├── oci-lab.pub
└── README.md

---

## ⚙️ Componentes

### Network
- VCN
- Subnet pública y privada
- Reglas: SSH, HTTP, NFS

### Compute
- VM.Standard.E4.Flex
- Cloud-init
- Montaje automático NFS

### File Storage
- File System
- Mount Target
- Export NFS

---

## 🚀 Despliegue

terraform init
terraform validate
terraform plan
terraform apply -auto-approve

---

## 🔍 Validación del Laboratorio

1. Obtener IP:
terraform output public_ips

2. Conectarse:
ssh -i <key> ubuntu@<ip>

3. Validar montaje:
df -h | grep fss

4. Crear archivo:
echo "test" > /mnt/fss/test.txt

5. Validar desde otra VM:
cat /mnt/fss/test.txt

6. Reiniciar:
sudo reboot

7. Validar persistencia:
df -h | grep fss

---

## 🧪 Troubleshooting

Error timeout:
telnet <mount_ip> 2049

Error permisos:
revisar export_options

---

## 📈 Mejoras

- NSG
- IAM
- Autoscaling
- Logging

---

## 🏷️ Tags

terraform, oci, nfs, devops

---

## ✅ Validación Final

- Arquitectura funcional
- NFS operativo
- Persistencia validada
