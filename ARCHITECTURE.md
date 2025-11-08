# Architecture Documentation

## Overview
Serverless media streaming application on AWS designed for 200 users/hour with high availability.

## Architecture Components

### 1. **Content Delivery Layer**
- **CloudFront CDN**: Global content delivery with edge locations
- **S3 Bucket**: Media file storage (videos, images)

### 2. **Application Layer**
- **API Gateway**: RESTful API endpoint (/media)
- **Lambda Function**: Serverless compute (Node.js 18.x)
  - Handles API requests
  - Interacts with DynamoDB and S3
  - Auto-scales based on demand

### 3. **Data Layer**
- **DynamoDB**: Media metadata storage
  - On-demand billing mode
  - Serverless, auto-scaling
- **S3**: Media content storage
  - Versioning enabled
  - Private bucket with CloudFront OAI

### 4. **Network Layer**
- **VPC**: Isolated network (10.0.0.0/16)
- **Public Subnets**: Multi-AZ (us-east-1a, us-east-1b)
- **Internet Gateway**: Internet connectivity
- **Route Tables**: Traffic routing
- **Security Groups**: Firewall rules

### 5. **Security**
- **IAM Roles**: Least-privilege access
- **CloudFront OAI**: Secure S3 access
- **HTTPS**: Encryption in transit
- **VPC**: Network isolation

### 6. **Monitoring & Logging**
- **CloudWatch Logs**: Lambda execution logs
- **Log Retention**: 7 days

## Traffic Flow

1. User → CloudFront → S3 (for static content)
2. User → API Gateway → Lambda → DynamoDB/S3 (for dynamic content)

## High Availability

- **Multi-AZ**: Subnets across 2 availability zones
- **Auto-Scaling**: Lambda scales automatically
- **Serverless**: No single point of failure
- **CloudFront**: Global edge locations

## Scalability

- Designed for 200 users/hour
- Lambda: Can scale to thousands of concurrent executions
- DynamoDB: On-demand scaling
- CloudFront: Unlimited global distribution

## Cost Optimization

- Serverless architecture (pay-per-use)
- CloudWatch log retention (7 days)
- DynamoDB on-demand billing
- Estimated cost: ~$22/month

## Security Best Practices

✅ Private S3 bucket  
✅ CloudFront OAI for secure access  
✅ IAM least-privilege policies  
✅ VPC network isolation  
✅ Security groups with minimal ports  
✅ HTTPS enforcement  
