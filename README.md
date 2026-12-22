# tech-fest-aws-automation
Automated Tech Fest website deployment using Terraform and Ansible on AWS
# Automated Website Deployment on AWS using Terraform and Ansible

## 1. Project Overview

This project automates the deployment of a Tech Fest website on AWS using Terraform and Ansible. Terraform creates the cloud infrastructure, while Ansible configures the servers and deploys the website.

## 2. Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Ansible
- Ubuntu
- Apache Web Server
- Amazon S3
- GitHub

## 3. Task 1: GitHub Repository and Project Setup

Created a GitHub repository named `tech-fest-aws-automation` with separate folders for Terraform and Ansible configuration files.

## 4. Task 2: VPC and Network Design

Created a VPC (`10.0.0.0/16`) with two public subnets (`10.0.1.0/24` and `10.0.2.0/24`) in different Availability Zones. Configured an Internet Gateway and public route table.

## 5. Task 3: Security Groups

Configured security groups to restrict SSH access to the developer's public IP and allow HTTP traffic through the Application Load Balancer.

## 6. Task 4: EC2 Instance Deployment

Provisioned two Ubuntu EC2 instances using Terraform. Configured variables for the AWS region, instance type and server count, including a validation rule.

## 7. Task 5: Remote Terraform State

Configured an Amazon S3 bucket to store Terraform state remotely, with encryption, versioning and public access blocked.

## 8. Task 6: Ansible Inventory Configuration

Created an Ansible inventory containing the public IP addresses of both EC2 instances and verified connectivity using Ansible ping.

## 9. Task 7: Website Deployment Using Ansible

Created an Ansible playbook to update packages, install Apache, deploy the Tech Fest webpage using an HTML template and start the web server. Each webpage displays its server hostname.

## 10. Task 8: Application Load Balancer

Configured an AWS Application Load Balancer with a target group, health checks and an HTTP listener to distribute incoming requests between both EC2 instances through one public URL.

## 11. Task 9: Deployment Verification

Re-ran the Ansible playbook to verify idempotency and used `terraform plan` to confirm that no infrastructure changes were required.

## 12. Task 10: Infrastructure Cleanup

After the demonstration, Terraform's `destroy` command is used to remove the managed AWS infrastructure. The S3 bucket containing the remote Terraform state is retained.

## 13. Deployment Commands

**Terraform:**

```bash
cd terraform
terraform init
terraform validate
terraform plan
terraform apply
```

**Ansible:**

```bash
cd ../ansible
ansible all -m ping
ansible-playbook playbook.yml
```

**Get the website URL:**

```bash
cd ../terraform
terraform output -raw load_balancer_url
```

**Cleanup:**

```bash
terraform destroy
```

## 14. Conclusion

This project demonstrates automated cloud infrastructure provisioning and website deployment using Terraform, Ansible and AWS. The Application Load Balancer provides a single access point for the website hosted on two EC2 instances.
