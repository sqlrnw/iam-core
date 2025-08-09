# AWS IAM Core Concepts with Terraform

This project demonstrates building and understanding AWS Identity and Access Management (IAM) core concepts using Terraform. The focus is on practical, step-by-step implementation while following AWS security best practices.

## What’s Included?
- Creation and management of **IAM Users**
- Creation of **IAM Groups** and organizing users
- Attaching **AWS Managed Policies** to groups
- Creating and attaching **Custom Managed Policies** using `aws_iam_policy_document`
- Configuring an **Account Password Policy** for strong security standards
- Verifying resources using AWS CLI commands

---

## 📸 Screenshots

### IAM Users
![IAM Users](images/iam-users.png)

### IAM Groups
![IAM Groups](images/iam-groups.png)

### Account Password Policy
![Password Policy](images/password-policy.png)

### AWS CLI – Get Group
![Get Group CLI](images/get-group-cli.png)

### AWS CLI – List Attached Group Policies
![Group Policies CLI](images/list-attached-group-policies-cli.png)

---

## How to Run
1. Configure AWS CLI with a valid profile:
   ```bash
   aws configure --profile terraform-admin

