# AWS EC2 Instance Connect Endpoint Project

## Overview

This Terraform project deploys a secure network infrastructure on AWS, leveraging the **EC2 Instance Connect Endpoint (EIC)**. This architecture allows you to establish a secure shell (SSH) connection to an EC2 instance running in a **private subnet** without requiring a public IPv4 address, an Internet Gateway (IGW), or a Bastion host/Jumpbox.

## Features

- **Secure Connectivity**: Connect to private instances using their private IP addresses.
- **No Public IPs**: The application server has no public IP exposure.
- **Audit Logs**: Connections are logged via AWS CloudTrail (if enabled on the account).
- **Least Privilege**: Security groups are tightly scoped to allow traffic only from the EIC Endpoint to the instance.

## Architecture

The following resources are provisioned:
1.  **VPC**: A Virtual Private Cloud to host the infrastructure.
2.  **Private Subnet**: A subnet with no direct internet access.
3.  **EC2 Instance Connect Endpoint**: The interface endpoint allowing secure SSH access.
4.  **Security Groups**:
    - `eic-endpoint-sg`: Allows outbound traffic to the private subnet on port 22.
    - `private-instance-sg`: Allows inbound traffic on port 22 *only* from the EIC endpoint security group.
5.  **EC2 Instance**: An Amazon Linux 2023 server deployed in the private subnet.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) (v1.0 or later)
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) installed and configured with appropriate permissions.

## Usage

### 1. Initialize
Initialize the Terraform backend and provider plugins.
```bash
terraform init
```

### 2. Plan
Review the resources that will be created.
```bash
terraform plan
```

### 3. Apply
Provision the infrastructure.
```bash
terraform apply
```

### 4. Connect
Once the infrastructure is provisioned, you can connect to the private instance using the AWS CLI. You will need the **Instance ID**, which you can find in the AWS Console or by inspecting the state (`terraform show`).

```bash
aws ec2-instance-connect ssh --instance-id <YOUR_INSTANCE_ID> --os-user ec2-user
```

Alternatively, you can open a tunnel:
```bash
aws ec2-instance-connect open-tunnel --instance-id <YOUR_INSTANCE_ID>
```

### 5. Cleanup
To remove all resources created by this project:
```bash
terraform destroy
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| `aws_region` | The AWS region to deploy resources into. | `string` | `us-east-1` |
| `environment` | The items environment name (e.g., dev, prod). Used for tagging. | `string` | `dev` |
| `vpc_cidr` | The CIDR block for the VPC. | `string` | `10.0.0.0/16` |
| `private_subnet_cidr` | The CIDR block for the private subnet. | `string` | `10.0.1.0/24` |
| `instance_type` | The EC2 instance type to launch. | `string` | `t3.micro` |

## Outputs

| Name | Description |
|------|-------------|
| `vpc_id` | The ID of the created VPC. |
| `instance_private_ip` | The private IP address of the provisioned EC2 instance. |

## Requirements

| Name | Version |
|------|---------|
| Terraform | >= 1.0 |
| AWS Provider | >= 5.0 |
