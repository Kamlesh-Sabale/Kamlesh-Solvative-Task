# DevOps Assignment - Media Streaming Platform

## 📋 Overview
Complete DevOps implementation demonstrating Infrastructure as Code, Configuration Management, Monitoring, and Containerization skills.

## 🏗️ Architecture
- **Cloud Provider**: AWS
- **Infrastructure**: Serverless (Lambda, API Gateway, S3, DynamoDB, CloudFront)
- **Configuration**: Ansible
- **Containerization**: Docker & Docker Compose
- **Monitoring**: Custom shell scripts
- **Expected Load**: 200 users/hour

## 📁 Project Structure
```
devops-assignment/
├── task1-infrastructure/     # Terraform IaC files
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── index.js
│   └── lambda_function.zip
├── task2-ansible/            # Ansible playbooks
│   ├── setup_server.yml
│   ├── inventory.ini
│   ├── ansible.cfg
│   └── requirements.yml
├── task3-scripts/            # Monitoring & backup scripts
│   ├── monitor_system.sh
│   └── mysql_backup.sh
├── task4-docker/             # Docker containerization
│   ├── Dockerfile
│   ├── docker-compose.yml
│   └── index.html
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Terraform >= 1.0
- Ansible >= 2.9
- Docker >= 20.10
- AWS CLI configured

### Deploy Infrastructure
\`\`\`bash
cd task1-infrastructure
terraform init
terraform apply
\`\`\`

### Configure Server
\`\`\`bash
cd task2-ansible
ansible-playbook -i inventory.ini setup_server.yml
\`\`\`

### Setup Monitoring & Backups
\`\`\`bash
cd task3-scripts
./monitor_system.sh
./mysql_backup.sh
\`\`\`

### Deploy Docker Application
\`\`\`bash
cd task4-docker
docker-compose up -d
# Access: http://13.210.137.198:8888/
\`\`\`

## 🔒 Security Features
- Private S3 bucket with CloudFront OAI
- IAM least-privilege policies
- Security groups with minimal access
- Encrypted data at rest
- HTTPS enforcement

## 📊 Monitoring
- Real-time CPU/Memory tracking
- Top process monitoring
- Automated MySQL backups
- 7-day retention policy

## 📝 License
MIT

---
**Status**: Production Ready 🚀
