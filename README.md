# Infrastructure as Code

Terraform and CloudFormation templates for provisioning AWS infrastructure,
written as part of a structured 6-month DevOps internship.

---

## Contents

### Terraform — Modular EC2 + RDS Setup

Provisions the following AWS resources using a modular Terraform structure:

- EC2 instance with custom security group
- RDS instance with custom security group
- Security group rules for secure EC2 to RDS communication

modules/ec2/             — EC2 instance configuration
modules/rds/             — RDS instance configuration
modules/security_groups/ — Security group definitions

### CloudFormation

YAML template provisioning AWS infrastructure via CloudFormation stack.

---

## How to Run Terraform

Initialize:
\```bash
terraform init
\```

Preview changes:
\```bash
terraform plan
\```

Apply infrastructure:
\```bash
terraform apply
\```

Destroy infrastructure:
\```bash
terraform destroy
\```

---

## Important

Never commit real credentials to this repository.
Configure AWS credentials via AWS CLI before running:

\```bash
aws configure
\```

terraform.tfvars and terraform.tfstate are excluded via .gitignore.

---

## Context

Provisioned as part of Task 7 of a structured 6-month DevOps internship.
Covers AWS resource setup using Console, CLI, CloudFormation, and Terraform.

Author: Saheer Ali S B
