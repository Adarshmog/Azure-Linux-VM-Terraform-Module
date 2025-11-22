# Azure Linux VM Terraform Module

This repository provides a complete, production-ready Terraform module to deploy an **Azure Linux Virtual Machine** with a **modular folder structure**, clean configuration files, and support for environment-based deployments.

The setup includes:
- Azure Resource Group  
- Virtual Network (VNet)  
- Subnet  
- Network Security Group (NSG)  
- Network Interface Card (NIC)  
- Public IP  
- Linux Virtual Machine  
- SSH Key Authentication  
- Output values for automation  

The entire design follows best Terraform practices and works completely inside Visual Studio Code.

---

## 📁 Folder Structure

Azure_Linux_VM/
│
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
│
├── modules/
│   ├── resource_group/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── network/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── vm/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
└── .gitignore

---

## 🚀 Deployment Steps

### **1️⃣ Authenticate to Azure**

Authenticate using a Service Principal inside PowerShell:

```sh
$env:ARM_CLIENT_ID="XXXX"
$env:ARM_CLIENT_SECRET="XXXX"
$env:ARM_TENANT_ID="XXXX"
$env:ARM_SUBSCRIPTION_ID="XXXX"

2️⃣ Initialize Terraform
terraform init

3️⃣ Validate
terraform validate

4️⃣ Plan
terraform plan

5️⃣ Apply
terraform apply -auto-approve


