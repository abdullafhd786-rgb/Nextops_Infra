NextOps Infra is a Terraform-based project designed to automate Azure infrastructure provisioning using reusable modules across Dev, QA, and Production environments.

🏗️ Resources Created

Azure Resource Groups

Virtual Networks and Subnets

Linux Virtual Machines (Ubuntu 22.04)

Network Interfaces and Public IPs

🛠️ Prerequisites

Azure Subscription

Terraform (v1.5+)

Azure CLI

Git

Azure Storage Account and Blob Container (tfstate) for remote state

🚀 Deployment Guide

1. Clone the repository

git clone https://github.com/abdullafhd786-rgb/Nextops_Infra.git
cd Nextops_Infra

2. Login to Azure

az login
az account set --subscription "<SUBSCRIPTION_ID>"

3. Select environment

cd environments/dev

Use qa or prod instead of dev for other environments.

4. Configure backend

cp backend.dev.hcl.example backend.dev.hcl

Update the storage account and resource group details in the backend file.

5. Configure variables

Create terraform.tfvars using the required variables defined in variable.tf.

6. Initialize and deploy

terraform init -backend-config=backend.dev.hcl
terraform fmt -recursive
terraform validate
terraform plan
terraform apply

📂 Project Structure

Nextops_Infra/
├── environments/
│   ├── dev/
│   ├── qa/
│   └── prod/
└── modules/
    ├── azurerm_resource_group/
    ├── azurerm_virtual_network/
    ├── azurerm_subnet/
    └── azurerm_linku_virtual_machine/

🔐 Security Notes

Never commit passwords, credentials, or sensitive .tfvars files.

Secure the remote Terraform state.

Current VM configuration enables password authentication and public IPs. Review access and network security before production deployment.
