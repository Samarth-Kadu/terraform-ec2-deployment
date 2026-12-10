# AWS EC2 Deployment Using Terraform

## Project Overview
This project demonstrates automated provisioning of an AWS EC2 instance using Terraform (Infrastructure as Code).

The objective is to deploy and manage AWS infrastructure through reusable Terraform configuration files instead of manually creating resources through the AWS Management Console.

## Technologies Used
- AWS
- Terraform
- Ubuntu
- Linux
- SSH
- Infrastructure as Code (IaC)

## Project Structure

```text
terraform-EC2/
├── .gitignore
├── .terraform.lock.hcl
├── ec2.tf
├── provider.tf
└── README.md
```

## Terraform Workflow

The following commands are used to deploy the infrastructure:

**1. Initialize Terraform**
```bash
terraform init
```

**2. Validate Configuration**
```bash
terraform validate
```

**3. Review Execution Plan**
```bash
terraform plan
```

**4. Deploy Infrastructure**
```bash
terraform apply
```

**5. Destroy Infrastructure**
```bash
terraform destroy
```

## Key Learning Outcomes

- AWS EC2 provisioning using Terraform.
- Infrastructure as Code concepts.
- Terraform provider configuration.
- Terraform initialization and validation.
- Infrastructure deployment and management.
- SSH connectivity to AWS EC2 instances.

## Security

Sensitive files such as SSH private keys, Terraform state files and credentials are excluded using `.gitignore`.

## Author
Samarth Kadu
