# 🚀 Multi-Environment AWS Infrastructure with Terraform

![AWS Infrastructure](C:/Users/Ajay/.gemini/antigravity/brain/2b22b085-226b-412c-b95c-27c7b02eed07/terraform_aws_architecture_1770488235650.png)

A production-ready Terraform project that automates the deployment of AWS infrastructure across multiple environments (Development, Staging, and Production). This infrastructure includes EC2 instances with Nginx web servers, S3 storage buckets, and DynamoDB tables.

[![Terraform](https://img.shields.io/badge/Terraform-v1.0+-623CE4?logo=terraform&logoColor=white)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazon-aws&logoColor=white)](https://aws.amazon.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 📋 Table of Contents

- [Features](#-features)
- [Architecture](#-architecture)
- [Prerequisites](#-prerequisites)
- [Project Structure](#-project-structure)
- [Quick Start](#-quick-start)
- [Configuration](#-configuration)
- [Deployment](#-deployment)
- [Outputs](#-outputs)
- [Cost Estimation](#-cost-estimation)
- [Security Considerations](#-security-considerations)
- [Cleanup](#-cleanup)

---

## ✨ Features

- **Multi-Environment Support**: Separate configurations for Dev, Staging, and Production
- **Automated EC2 Deployment**: Pre-configured instances with Nginx web server
- **Scalable Storage**: Environment-specific S3 buckets
- **NoSQL Database**: DynamoDB tables with pay-per-request billing
- **Security First**: Security groups, SSH key management, and public access blocking
- **Infrastructure as Code**: Fully declarative and version-controlled
- **Modular Design**: Reusable Terraform modules for easy maintenance

---

## 🏗️ Architecture

### Infrastructure Components

Each environment deploys the following resources:

| Component | Development | Staging | Production |
|-----------|-------------|---------|------------|
| **EC2 Instances** | 1 × t2.micro | 1 × t2.small | 2 × t2.micro |
| **EBS Volume** | 10 GB | 10 GB | 20 GB |
| **S3 Bucket** | ✅ | ✅ | ✅ |
| **DynamoDB Table** | ✅ | ✅ | ✅ |
| **Security Group** | ✅ | ✅ | ✅ |
| **SSH Key Pair** | ✅ | ✅ | ✅ |

### AWS Services Used

- **Amazon EC2**: Virtual servers running Ubuntu with Nginx
- **Amazon S3**: Object storage for static content
- **Amazon DynamoDB**: NoSQL database with StudentId as hash key
- **Amazon VPC**: Default VPC with custom security groups
- **AWS IAM**: Key pair management for SSH access

---

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- **Terraform** >= 1.0
  ```bash
  # Windows (Chocolatey)
  choco install terraform
  
  # macOS (Homebrew)
  brew install terraform
  
  # Linux
  wget https://releases.hashicorp.com/terraform/1.6.0/terraform_1.6.0_linux_amd64.zip
  unzip terraform_1.6.0_linux_amd64.zip
  sudo mv terraform /usr/local/bin/
  ```

- **AWS CLI** configured with credentials
  ```bash
  aws configure
  ```

- **SSH Key Pair**: The project uses `tws-tera-key.pub` for EC2 access

---

## 📁 Project Structure

```
d:/teraform/infra/
├── main.tf                    # Root module - defines 3 environments
├── provider.tf                # AWS provider configuration (eu-west-1)
├── terrform.tf                # Terraform version and provider requirements
├── tws-tera-key.pub          # SSH public key for EC2 access
├── install_nginx.sh          # User data script for Nginx installation
└── ajay/                      # Reusable infrastructure module
    ├── variable.tf            # Input variables
    ├── ec2.tf                 # EC2, VPC, Security Group resources
    ├── s3.tf                  # S3 bucket configuration
    ├── dynmo.tf               # DynamoDB table configuration
    └── outputs.tf             # Output values
```

---

## 🚀 Quick Start

### 1. Clone and Navigate

```bash
cd d:/teraform/infra
```

### 2. Review Configuration

Check the [main.tf](file:///d:/teraform/infra/main.tf) file to verify environment settings:

```hcl
# Development Environment
module "dev-infra" {
    source         = "./ajay"
    env            = "dev"
    instance_count = 1
    instance_type  = "t2.micro"
    bucket_name    = "terraform-app-bucket"
    hash_key       = "StudentId"
}
```

### 3. Initialize Terraform

```bash
terraform init
```

This downloads the AWS provider and initializes the backend.

### 4. Validate Configuration

```bash
terraform validate
```

Expected output: `Success! The configuration is valid.`

### 5. Preview Changes

```bash
terraform plan
```

Review the execution plan showing all resources to be created.

### 6. Deploy Infrastructure

```bash
terraform apply
```

Type `yes` when prompted to confirm deployment.

---

## ⚙️ Configuration

### Environment Variables

Each environment can be customized in [main.tf](file:///d:/teraform/infra/main.tf):

| Variable | Description | Example |
|----------|-------------|---------|
| `env` | Environment name | `dev`, `stg`, `prd` |
| `instance_count` | Number of EC2 instances | `1`, `2`, `3` |
| `instance_type` | EC2 instance type | `t2.micro`, `t2.small` |
| `ami` | Amazon Machine Image ID | `ami-0d64bb532e0502c46` |
| `volume_size` | EBS volume size (GB) | `10`, `20` |
| `bucket_name` | S3 bucket name suffix | `terraform-app-bucket` |
| `hash_key` | DynamoDB hash key | `StudentId` |

### AWS Region

The infrastructure deploys to **eu-west-1** (Ireland). To change regions, edit [provider.tf](file:///d:/teraform/infra/provider.tf):

```hcl
provider "aws" {
  region = "eu-west-1"  # Change to your preferred region
}
```

> [!IMPORTANT]
> If you change the region, update the AMI ID in `main.tf` to match the new region.

---

## 🌐 Deployment

### What Gets Created

When you run `terraform apply`, the following resources are created **per environment**:

#### EC2 Resources
- EC2 instances with Nginx pre-installed
- Custom security group allowing ports 22, 80, 443
- SSH key pair for secure access
- EBS volumes (gp3 type)

#### Storage & Database
- S3 bucket with environment prefix (e.g., `dev-terraform-app-bucket`)
- DynamoDB table with PAY_PER_REQUEST billing mode
- Hash key: `StudentId` (String type)

#### Networking
- Default VPC configuration
- Security group with ingress/egress rules
- Public IP addresses for EC2 instances

### Deployment Time

- **Initial deployment**: ~5-7 minutes
- **Subsequent updates**: ~2-3 minutes

---

## 📤 Outputs

After successful deployment, Terraform outputs the following information:

```bash
terraform output
```

### Available Outputs

```hcl
# EC2 Public IP Addresses
dev_infra_ec2_public_ips = ["54.123.45.67"]
stg_infra_ec2_public_ips = ["54.123.45.68"]
prd_infra_ec2_public_ips = ["54.123.45.69", "54.123.45.70"]

# Per-Environment Outputs (from module)
- ec2_public_ips          # List of public IPs
- ec2_instance_ids        # List of instance IDs
- s3_bucket_name          # S3 bucket identifier
- dynamodb_table_name     # DynamoDB table name
- security_group_id       # Security group ID
```

### Accessing EC2 Instances

```bash
# SSH into an instance
ssh -i tws-tera-key ubuntu@<public_ip>

# View Nginx welcome page
curl http://<public_ip>
```

---

## 💰 Cost Estimation

### Monthly Cost Breakdown (Approximate)

| Resource | Quantity | Unit Cost | Monthly Cost |
|----------|----------|-----------|--------------|
| EC2 t2.micro | 3 instances | ~$8.50/month | ~$25.50 |
| EC2 t2.small | 1 instance | ~$17/month | ~$17.00 |
| EBS gp3 (10GB) | 3 volumes | ~$0.80/month | ~$2.40 |
| EBS gp3 (20GB) | 1 volume | ~$1.60/month | ~$1.60 |
| S3 Storage | 3 buckets | Pay per use | ~$0.50 |
| DynamoDB | 3 tables | Pay per request | ~$1.00 |
| **Total** | | | **~$48/month** |

> [!TIP]
> Costs vary by region and usage. Use [AWS Pricing Calculator](https://calculator.aws/) for accurate estimates.

---

## 🔐 Security Considerations

### Current Security Configuration

✅ **Implemented**
- Security groups with specific port rules
- SSH key-based authentication
- Environment-specific resource tagging
- Default VPC isolation

⚠️ **Recommendations**

> [!WARNING]
> **SSH Access**: Security group allows SSH from anywhere (`0.0.0.0/0`). Restrict to your IP:
> ```hcl
> cidr_blocks = ["YOUR_IP/32"]
> ```

> [!CAUTION]
> **S3 Bucket Names**: Must be globally unique. If deployment fails, change `bucket_name` in `main.tf`.

> [!NOTE]
> **Private Key**: Ensure you have the private key corresponding to `tws-tera-key.pub` stored securely.

### Best Practices

1. **Enable S3 Encryption**: Add encryption configuration to `s3.tf`
2. **Enable S3 Versioning**: Protect against accidental deletions
3. **Use IAM Roles**: Instead of hardcoded credentials
4. **Enable CloudWatch**: For monitoring and logging
5. **Implement Backup**: Use AWS Backup for EC2 and DynamoDB

---

## 🧹 Cleanup

To destroy all created resources and avoid ongoing charges:

```bash
# Preview what will be destroyed
terraform plan -destroy

# Destroy all resources
terraform destroy
```

Type `yes` when prompted to confirm destruction.

> [!CAUTION]
> This will permanently delete all EC2 instances, S3 buckets, and DynamoDB tables. Ensure you have backups of any important data.

### Selective Destruction

To destroy only one environment:

```bash
terraform destroy -target=module.dev-infra
```

---

## 🛠️ Troubleshooting

### Common Issues

**Issue**: `Error: error creating EC2 Instance: InvalidKeyPair.NotFound`
- **Solution**: Ensure `tws-tera-key.pub` exists in the project root

**Issue**: `Error: error creating S3 bucket: BucketAlreadyExists`
- **Solution**: S3 bucket names must be globally unique. Change `bucket_name` in `main.tf`

**Issue**: `Error: No valid credential sources found`
- **Solution**: Run `aws configure` to set up AWS credentials

**Issue**: AMI not found in region
- **Solution**: Update AMI ID for your target region

---

## 📚 Additional Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 👨‍💻 Author

**Ajay**

- Infrastructure automation enthusiast
- AWS & Terraform practitioner

---

## 🌟 Acknowledgments

- AWS for providing excellent cloud infrastructure
- HashiCorp for Terraform
- The open-source community

---

<div align="center">

**⭐ If you found this project helpful, please give it a star! ⭐**

Made with ❤️ using Terraform and AWS

</div>
