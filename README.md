# Automated AWS Infrastructure with Terraform

This project automates provisioning of AWS infrastructure — EC2, S3, and RDS — using reusable Terraform modules and secure remote state (S3 + DynamoDB).

## Prerequisites
- Terraform >= 1.2.0
- AWS CLI v2 configured
- IAM permissions for EC2, S3, RDS, Secrets Manager, and DynamoDB

## Setup

### 1. Bootstrap remote state
```bash
cd bootstrap
./bootstrap_backend.sh my-terraform-state-bucket-demo terraform-state-locks us-east-1
```

### 2. Initialize Terraform
```bash
terraform init -backend-config=backend.tfvars.example
```

### 3. Plan and Apply
```bash
terraform plan -var-file=env/terraform.tfvars.example
terraform apply -var-file=env/terraform.tfvars.example
```

### 4. View Outputs
```bash
terraform output
```

### 5. Destroy
```bash
terraform destroy -var-file=env/terraform.tfvars.example
```
