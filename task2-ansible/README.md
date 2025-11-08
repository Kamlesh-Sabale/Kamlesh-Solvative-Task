# Task 2: Configuration Management (Ansible)

## Overview
Ansible playbook to configure Ubuntu server with required dependencies.

## What Gets Installed
1. Apache2 web server
2. MySQL database server
3. Docker & Docker Compose
4. NGINX container with ephemeral storage

## Usage
```bash
cd task2-ansible

# Run playbook
ansible-playbook -i inventory.ini setup_server.yml

# Verify installations
apache2 -v
mysql --version
docker --version
docker ps
```

## Services Running After Installation
- Apache2 on port 80
- MySQL on port 3306
- Docker container on port 8080
