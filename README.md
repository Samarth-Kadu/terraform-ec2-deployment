# AWS EC2 Deployment Using Terraform

## Project Overview

In this project, I used Terraform to deploy and manage an EC2 instance on AWS.

My main goal was to get some hands-on experience with Terraform and understand how we can create and manage AWS resources without doing everything manually from the AWS Console.

I deployed an Ubuntu EC2 instance in the ap-south-1 region and configured an Nginx web server on it. I also worked with Terraform variables, outputs, state files and Bash scripting during this project.

## Tools & Technologies

AWS EC2
Terraform
Ubuntu Linux
Nginx
Bash Scripting
Git & GitHub
SSH


## EC2 Instance Configuration

Here are the configurations I used for my EC2 instance:

#Configuration                  #Details
1. AWS Region   -------->    Mumbai (ap-south-1)
2. Instance Type-------->    t3.micro
3. Operating System----->    Ubuntu
4. Key Pair ------------>    Existing AWS Key Pair
5. Security Group ------>    Existing Security Group
6. Storage ------------->    8 GB (gp3)
7. Web Server ----------->    Nginix

## Project Structure

```bash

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

Nginx Installation

I created a Bash script called install_nginx.sh for installing Nginx on the Ubuntu instance.

The script performs the following tasks:

1. Updates the Ubuntu packages.
2. Installs Nginx.
3. Enables the Nginx service.
4. Starts the Nginx service.

I also explored how EC2 User Data can be used to execute this script automatically when an instance is launched.

In my case, the EC2 instance was already created before I configured User Data, so I installed Nginx manually on the existing instance and checked whether the web server was running properly.

## What I learned

While working on this project, I got practical experience with:

1. Creating and managing EC2 instances using Terraform.
2. Configuring the AWS provider.
3. Working with Terraform variables and outputs.
4. Understanding how Terraform state works.
5. Using basic Bash scripts for automation.
6. Installing and managing services in Ubuntu.
7. Connecting to EC2 instances using SSH.
8. Using Git and GitHub to maintain my project.

## Key Learning Outcomes

-> Infrastructure as Code using Terraform.

-> AWS provider configuration.

-> EC2 provisioning and management.

-> Terraform variables and outputs.

-> Terraform state management.

-> Bash scripting and EC2 User Data.

-> Linux package management.

-> Nginx installation and service management.

-> SSH connectivity.

-> Git and GitHub version control.

## Author

**Samarth Kadu**

GitHub: [Samarth-Kadu](https://github.com/Samarth-Kadu)
