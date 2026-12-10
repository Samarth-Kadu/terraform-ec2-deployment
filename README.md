# AWS EC2 Deployment Using Terraform

## Project Overview

This project demonstrates provisioning and managing AWS EC2 infrastructure using Terraform (Infrastructure as Code).

The project uses Terraform to configure an EC2 instance, manage infrastructure through reusable configuration files, and retrieve instance details through Terraform outputs.

It also demonstrates deploying an Nginx web server on Ubuntu.

## Technologies Used

- AWS EC2
- Terraform
- AWS
- Ubuntu Linux
- Nginx
- Bash scripting
- Git and GitHub
- SSH

## Project Architecture

Terraform manages an Ubuntu EC2 instance in the AWS Mumbai region (`ap-south-1`).

The instance is configured with:
- EC2 instance type: t3.micro
- Ubuntu AMI
- Existing AWS key pair
- Existing security group
- 8 GB gp3 root volume
- Nginx web server

## Project Structure

```text
terraform-EC2/
├── .gitignore
├── .terraform.lock.hcl
├── provider.tf
├── ec2.tf
├── variables.tf
├── outputs.tf
├── install_nginx.sh
└── README.md
```

## File Description

| File | Purpose |
|---|---|
| provider.tf | Configures the AWS provider and region |
| ec2.tf | Defines the EC2 instance |
| variables.tf | Defines reusable Terraform variables |
| outputs.tf | Displays EC2 instance details |
| install_nginx.sh | Contains Nginx installation commands |
| .gitignore | Excludes sensitive and unnecessary files |
| .terraform.lock.hcl | Locks provider dependency versions |

## Terraform Workflow

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Format Configuration

```bash
terraform fmt
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Review Execution Plan

```bash
terraform plan
```

### 5. Deploy Infrastructure

```bash
terraform apply
```

### 6. View Terraform Outputs

```bash
terraform output
```

## Nginx Web Server

The project includes a Bash script named `install_nginx.sh`.

It contains commands to:
- Update Ubuntu packages.
- Install Nginx.
- Enable the Nginx service.
- Start the Nginx service.

For a newly created EC2 instance, Terraform can pass this script through EC2 User Data to automate installation during initial boot.

**Note:** The existing EC2 instance used during this project was already created before the User Data script was configured. Nginx was therefore installed manually on that instance.

## Security Considerations

- SSH private keys are excluded from Git.
- Terraform state files are excluded from Git.
- AWS credentials and sensitive variables should never be committed.
- SSH access should be restricted to trusted IP addresses.
- HTTP access should only be enabled when required.

## Key Learning Outcomes

- Infrastructure as Code using Terraform.
- AWS provider configuration.
- EC2 provisioning and management.
- Terraform variables and outputs.
- Terraform state management.
- Bash scripting and EC2 User Data.
- Linux package management.
- Nginx installation and service management.
- SSH connectivity.
- Git and GitHub version control.

## Author

**Samarth Kadu**

GitHub: [Samarth-Kadu](https://github.com/Samarth-Kadu)
