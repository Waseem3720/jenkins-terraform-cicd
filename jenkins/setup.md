# Jenkins Setup Documentation

## 1. EC2 Instance Provisioning
A Jenkins controller EC2 instance was created in AWS using Terraform (VPC from previous assignment ignored as instructed). Security group allowed:
- Port 22 (SSH)
- Port 8080 (Jenkins UI)

## 2. Jenkins Installation
Jenkins was installed on Ubuntu 22.04 EC2 instance.

Steps:
- Installed Java 17
- Installed Git, Docker, AWS CLI, Terraform
- Installed Jenkins using .deb package
- Started Jenkins service

## 3. Jenkins Initial Setup
- Accessed Jenkins via browser using public IP on port 8080
- Retrieved initial admin password from:
  /var/lib/jenkins/secrets/initialAdminPassword
- Installed suggested plugins
- Created admin user

## 4. Plugin Installation
Installed required plugins:
- Pipeline
- Git
- GitHub Branch Source
- Docker Pipeline
- Credentials Binding
- Pipeline Utility Steps
- SonarQube Scanner
- Blue Ocean

## 5. Jenkins Agent Configuration
A separate EC2 instance was created as a build agent.

Steps:
- Installed Java 17 on agent
- Added new node in Jenkins:
  - Name: linux-agent
  - Label: linux-agent
  - Remote directory: /home/ubuntu
- Connected via SSH using private key
- Agent status verified as ONLINE

## 6. Credentials Configuration
Created credentials in Jenkins global domain:
- AWS Credentials (aws-creds)
- GitHub Token (github-token)
- Docker Credentials (docker-creds)
- Slack Webhook (slack-webhook)
- SonarQube Token (sonar-token)

All secrets are stored securely and not exposed in plaintext.

## 7. Pipeline Test Execution
A test pipeline was created and executed on the linux-agent.

Pipeline: