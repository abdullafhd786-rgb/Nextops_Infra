📌 Project Overview

NextOps Infra is an Infrastructure as Code (IaC) project built using Terraform to provision and manage Microsoft Azure infrastructure.

The project follows a modular architecture and supports three separate environments:

Development (Dev)

Quality Assurance (QA)

Production (Prod)

Terraform modules are used to provision Azure Resource Groups, Virtual Networks, Subnets, and Linux Virtual Machines.

The main objective is to make infrastructure deployment reusable, consistent, and easier to manage across multiple environments.

🏗️ Infrastructure Architecture

The project provisions the following Azure resources:

Azure Resource Groups

Azure Virtual Networks

Azure Subnets

Linux Virtual Machines (Ubuntu 22.04)

Public IP Addresses

Network Interface Cards (NICs)

Architecture Flow

                Terraform
                    |
          +---------+---------+
          |         |         |
         DEV       QA       PROD
          |         |         |
          +---------+---------+
                    |
             Azure Resources
                    |
          +---------+---------+
          |         |         |
       Resource   Virtual   Subnets
        Groups   Networks
                    |
              Linux VMs
                    |
              Public IPs

📂 Repository Structure

Nextops_Infra/
│
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── variable.tf
│   │   ├── outputs.tf
│   │   └── backend.dev.hcl.example
│   │
│   ├── qa/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── variable.tf
│   │   ├── outputs.tf
│   │   └── backend.qa.hcl.example
│   │
│   └── prod/
│       ├── main.tf
│       ├── provider.tf
│       ├── variable.tf
│       ├── outputs.tf
│       └── backend.prod.hcl.example
│
├── modules/
│   ├── azurerm_resource_group/
│   ├── azurerm_virtual_network/
│   ├── azurerm_subnet/
│   └── azurerm_linku_virtual_machine/
│
├── .gitignore
└── README.md

🛠️ Prerequisites

Before starting this project, make sure the following tools and requirements are available.

Requirement

Purpose

Azure Subscription

To provision Azure resources

Terraform >= 1.5.0

Infrastructure provisioning

Azure CLI

Azure authentication

Git

Clone and manage repository

VS Code

Code editor (recommended)

Azure Storage Account

Remote Terraform state

Azure Blob Container

Store Terraform state file

1. Install Terraform

Download and install Terraform from:

https://developer.hashicorp.com/terraform/install

Verify installation:

terraform --version

2. Install Azure CLI

Download Azure CLI:

https://learn.microsoft.com/en-us/cli/azure/install-azure-cli

Verify installation:

az version

3. Install Git

Download Git:

https://git-scm.com/downloads

Verify installation:

git --version

☁️ Azure Setup

Before deploying infrastructure, complete the following Azure setup.

Step 1: Login to Azure

az login

Check your available subscriptions:

az account list --output table

Select the required subscription:

az account set --subscription "<SUBSCRIPTION_ID>"

Verify the active subscription:

az account show

Step 2: Create Storage Account for Terraform Remote Backend

Terraform state will be stored remotely in Azure Blob Storage.

Create the following resources in your Azure subscription:

Resource Group for Terraform state

Azure Storage Account

Blob Container named tfstate

Important: These backend resources must exist before running terraform init.

You can create them through the Azure Portal or Azure CLI.

Example CLI commands:

az group create \
  --name rg-terraform-state \
  --location eastus

Create a storage account with a globally unique name:

az storage account create \
  --name <UNIQUE_STORAGE_ACCOUNT_NAME> \
  --resource-group rg-terraform-state \
  --location eastus \
  --sku Standard_LRS

Create the blob container:

az storage container create \
  --name tfstate \
  --account-name <UNIQUE_STORAGE_ACCOUNT_NAME> \
  --auth-mode login

Step 3: Configure Azure Permissions

For Azure AD authentication to the remote backend, ensure your authenticated identity has the required data-plane permissions on the storage account or container.

For example:

Storage Blob Data Contributor

Also ensure your identity has the necessary permissions to create the Azure infrastructure resources.

🚀 Project Deployment

Step 1: Clone the Repository

git clone https://github.com/abdullafhd786-rgb/Nextops_Infra.git

Navigate into the project:

cd Nextops_Infra

Step 2: Select Environment

Choose the environment you want to deploy.

For Development:

cd environments/dev

For QA:

cd environments/qa

For Production:

cd environments/prod

Step 3: Configure Backend

Each environment contains an example backend configuration file.

Copy the relevant example file and create your own local backend configuration.

For Dev:

cp backend.dev.hcl.example backend.dev.hcl

For QA:

cp backend.qa.hcl.example backend.qa.hcl

For Prod:

cp backend.prod.hcl.example backend.prod.hcl

Open the newly created .hcl file and update the following details:

Azure Storage Resource Group

Storage Account Name

Blob Container Name

State File Key

The environment state keys are:

Environment

State File

Dev

nextops-dev.tfstate

QA

nextops-qa.tfstate

Prod

nextops-prod.tfstate

Note: Do not commit your actual backend configuration file to GitHub.

Step 4: Configure Terraform Variables

Review the environment's variable.tf and main.tf files to identify the required input variables.

Create a local terraform.tfvars file in the selected environment directory and provide the required values.

Example:

# Example only – use the variable names and
# values defined in the selected environment.

Do not commit passwords, credentials, or other sensitive values to GitHub.

Step 5: Initialize Terraform

For Development:

terraform init -backend-config=backend.dev.hcl

For QA:

terraform init -backend-config=backend.qa.hcl

For Production:

terraform init -backend-config=backend.prod.hcl

Terraform will initialize the required providers and configure the remote backend.

Step 6: Validate Terraform Configuration

terraform validate

This checks whether the Terraform configuration is syntactically valid.

Step 7: Format Terraform Files

terraform fmt -recursive

Step 8: Review Terraform Plan

terraform plan -out=tfplan

Review the execution plan carefully before deploying resources.

Step 9: Apply Infrastructure

terraform apply tfplan

Terraform will provision the resources defined in the selected environment.

Step 10: Check Terraform Outputs

terraform output

Use the outputs to check the provisioned infrastructure details.

🧩 Terraform Modules

This project uses reusable Terraform modules.

Module

Responsibility

azurerm_resource_group

Creates Azure Resource Groups

azurerm_virtual_network

Creates Azure Virtual Networks

azurerm_subnet

Creates Azure Subnets

azurerm_linku_virtual_machine

Creates Linux VMs, NICs and Public IPs

Using modules helps maintain reusable and organized infrastructure code.

🔐 Security Considerations

Never commit credentials, passwords, or sensitive .tfvars files.

Keep Terraform state files in secured remote storage.

Restrict access to the Azure Storage Account.

Review Terraform plans before applying changes.

Restrict public network access to virtual machines.

Current implementation note: The VM module currently enables password authentication and provisions public IP addresses. Review and harden VM access and network security before using this configuration in production. An NSG and SSH-key-based authentication are recommended future improvements.

🧹 Destroy Infrastructure

To remove resources created by Terraform in the selected environment:

terraform destroy

Review the proposed deletion carefully before confirming.

Warning: This command can delete the infrastructure in the selected environment. Never run it against Production without proper authorization and review.

🔮 Future Enhancements

Azure Network Security Groups (NSG)

SSH key-based VM authentication

Azure Bastion integration

Azure DevOps CI/CD pipeline

Terraform security scanning

Infrastructure monitoring and logging

Improved production security and governance

👨‍💻 Author

Abdullah Fahad

DevOps Engineer | Microsoft Azure | Terraform | CI/CD | Cloud Infrastructure

GitHub: https://github.com/abdullafhd786-rgb

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

Automate Infrastructure. Simplify Operations. Build for Scale. 🚀
