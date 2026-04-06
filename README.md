
# 🚀 Terraform OCI File Storage Lab
## Despliegue Profesional de File System NFS en Oracle Cloud Infrastructure

---

## 📌 Descripción

Proyecto de Infrastructure as Code (IaC) que despliega una arquitectura completa en Oracle Cloud Infrastructure (OCI) usando Terraform. 
Permite implementar almacenamiento compartido mediante NFS (File Storage Service - FSS) accesible desde múltiples instancias.

---

## 🏗️ Arquitectura

```
Internet
   │
   ▼
┌──────────────────────────────┐
│        Public Subnet         │
│        (Compute VMs)         │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│        Private Subnet        │
│        (Mount Target)        │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│     File Storage Service     │
│            (FSS)             │
└──────────────────────────────┘
```

---

## 📁 Estructura del Proyecto

```
oci-fs/
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── versions.tf
├── terraform.tfvars
│
├── modules/
│   ├── network/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── compute/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── user_data.yaml
│   │
│   └── fs/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── oci-lab.pub
└── README.md
```

---

## ⚙️ Componentes

### 🔹 Network
- VCN y subnets (pública/privada)
- Security Lists (SSH, HTTP, NFS)

### 🔹 Compute
- VM.Standard.E4.Flex
- Cloud-init
- Montaje automático NFS

### 🔹 File Storage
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
echo "test desde $(hostname)" > /mnt/fss/test.txt

5. Validar desde otra VM:
cat /mnt/fss/test.txt

6. Reiniciar:
sudo reboot

7. Validar persistencia:
df -h | grep fss

---

## 🧪 Troubleshooting

- Timeout → revisar puertos NFS
- Permisos → revisar export_options

---

## 📈 Mejores Prácticas

- Uso de NSG
- Restricción de CIDR
- IAM dinámico
- Logging

---

## 🏷️ Tags

terraform, oci, nfs, devops

---

## ✅ Validación Final

✔ Arquitectura correcta  
✔ NFS funcional  
✔ Persistencia validada  
