# Task 1: Infrastructure as Code (Terraform)

## Overview
Terraform configuration for AWS serverless media streaming infrastructure.

## Components Deployed
- VPC with Multi-AZ subnets
- Lambda Function (Node.js 18.x)
- API Gateway REST API
- S3 Bucket for media storage
- DynamoDB table for metadata
- CloudFront CDN distribution
- IAM roles and policies
- CloudWatch logs

## Deployment Instructions

1. **Prerequisites**
```bash
   # Install Terraform
   terraform --version  # Should be >= 1.0
   
   # Configure AWS credentials
   aws configure
```

2. **Deploy**
```bash
   cd task1-infrastructure
   
   # Create Lambda package
   zip lambda_function.zip index.js
   
   # Initialize Terraform
   terraform init
   
   # Review plan
   terraform plan
   
   # Apply configuration
   terraform apply
```

3. **Get Outputs**
```bash
   terraform output
```

## Outputs
- API Gateway URL
- CloudFront Domain
- S3 Bucket Name
- DynamoDB Table Name

## Cleanup
```bash
terraform destroy
```
