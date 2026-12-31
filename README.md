\# Cloud Infrastructure Automation Using Terraform



\## 1. Project Overview

This project demonstrates the automation of cloud infrastructure on Amazon Web Services (AWS) using Terraform, an Infrastructure as Code (IaC) tool.



Instead of creating cloud resources manually through the AWS Management Console, Terraform configuration files are used to define and provision infrastructure.



\## 2. Project Objectives

\- Automate AWS infrastructure provisioning.

\- Understand cloud networking and compute services.

\- Deploy a web application on an EC2 instance.

\- Apply basic cloud security practices.

\- Monitor infrastructure performance using CloudWatch.



\## 3. AWS Services Used

\- \*\*Amazon VPC:\*\* Provides an isolated virtual network.

\- \*\*Public Subnet:\*\* Hosts the EC2 instance.

\- \*\*Internet Gateway:\*\* Enables internet connectivity.

\- \*\*Route Table:\*\* Controls network traffic routing.

\- \*\*Security Group:\*\* Controls inbound and outbound traffic.

\- \*\*Amazon EC2:\*\* Hosts the web server.

\- \*\*Amazon S3:\*\* Provides encrypted object storage.

\- \*\*Amazon CloudWatch:\*\* Monitors CPU utilization and generates alarms.

\- \*\*AWS Systems Manager:\*\* Provides remote instance access through Session Manager.



\## 4. Technologies and Tools

\- Terraform

\- Amazon Web Services (AWS)

\- AWS CLI

\- PowerShell

\- Apache HTTP Server

\- Git and GitHub



\## 5. Project Architecture

The infrastructure includes an AWS VPC, public subnet, Internet Gateway, route table, security group and EC2 instance.



The EC2 instance runs an Apache web server that serves a static webpage. An S3 bucket provides encrypted storage, while CloudWatch monitors CPU utilization.



AWS Systems Manager Session Manager is used for remote administration without opening SSH port 22.



\## 6. Project Structure

```text

Cloud\_Infrastructure\_Terraform/

├── main.tf

├── providers.tf

├── variables.tf

├── outputs.tf

├── network.tf

├── security.tf

├── compute.tf

├── storage.tf

├── monitoring.tf

├── .terraform.lock.hcl

├── .gitignore

└── README.md

```



\## 7. Implementation

1\. Configured the AWS provider in Terraform.

2\. Created a VPC and public subnet.

3\. Configured an Internet Gateway and route table.

4\. Created a security group for HTTP traffic.

5\. Provisioned an EC2 instance.

6\. Deployed a webpage using Apache HTTP Server.

7\. Created an encrypted S3 bucket with public access blocked.

8\. Configured a CloudWatch CPU utilization alarm.

9\. Used AWS Systems Manager Session Manager for remote access.



\## 8. Security Features

\- S3 server-side encryption using AES-256.

\- S3 public access blocked.

\- Security group rules configured for required traffic.

\- SSH port 22 kept closed.

\- AWS Systems Manager Session Manager used for remote administration.



\## 9. Learning Outcomes

Through this project, I learned:

\- Infrastructure as Code concepts.

\- Terraform configuration and resource management.

\- AWS networking and compute services.

\- Cloud storage and encryption.

\- Web server deployment.

\- Cloud monitoring and security.



\## 10. Author

B.Tech Computer Science and Engineering  

Cloud Computing Project



\---

\*\*Note:\*\* AWS resources may incur charges while active. Review and manage deployed resources before leaving them running.

