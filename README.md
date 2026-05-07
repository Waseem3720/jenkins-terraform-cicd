# CI/CD DevSecOps Pipeline with Blue-Green Deployment

## Project Overview
This project demonstrates a complete DevSecOps CI/CD pipeline using Jenkins, Terraform, Docker, SonarQube, Trivy, AWS ECR, and Blue-Green deployment on AWS.

The pipeline automates:
- Application build and testing
- Static code analysis
- Security scanning
- Docker image creation
- Image push to AWS ECR
- Infrastructure provisioning with Terraform
- Blue-Green deployment using AWS Application Load Balancer (ALB)

---

# Technologies Used

- Python Flask
- Jenkins
- Groovy Shared Library
- Docker
- Trivy
- SonarQube
- Terraform
- AWS EC2
- AWS ECR
- AWS ALB
- AWS Auto Scaling Groups
- AWS S3
- GitHub

---

# Project Structure

```text
my_project/
│
├── app/
│   ├── app.py
│   ├── test_unit.py
│   └── test_integration.py
│
├── jenkins/
│   ├── Jenkinsfile
│   ├── plugins.txt
│   └── setup.md
│
├── terraform/
│   ├── main.tf
│   ├── outputs.tf
│   └── variables.tf
│
└── Dockerfile
```

---

# Features Implemented

## Task 1 – Jenkins Setup
- Jenkins Controller and Linux Agent configured on AWS EC2
- SSH-based agent communication
- Credentials configured securely
- Multibranch Pipeline support enabled

---

## Task 2 – Declarative Jenkins Pipeline

Pipeline stages:
1. Checkout
2. Build
3. Test
4. Package
5. Deploy

Additional Features:
- Parallel Unit and Integration Tests
- JUnit Reports
- Artifact Archiving
- Slack Notifications
- GitHub Webhook Integration

---

## Task 3 – Jenkins Shared Library

Reusable Groovy shared library implemented with:
- NotificationService
- DockerHelper

Global Pipeline Steps:
- notifySlack.groovy
- buildAndPushImage.groovy
- runSonarScan.groovy

---

## Task 4 – SonarQube Integration

- SonarQube server deployed on AWS EC2
- Jenkins integrated with SonarQube
- Coverage reports generated using coverage.py
- Quality Gate enforcement enabled
- Pipeline blocks on failed Quality Gate

---

## Task 5 – Docker, Trivy, and ECR

Implemented:
- Multi-stage Dockerfile
- Non-root runtime container
- Docker image tagging using:
  - Git SHA
  - Branch Name
- Trivy vulnerability scanning
- AWS ECR integration
- ECR lifecycle policy using Terraform

---

## Task 6 – Terraform CI/CD Pipeline

Terraform automation pipeline created with:
- terraform fmt
- terraform validate
- tfsec security scan
- terraform plan
- terraform apply/destroy

Additional Features:
- Manual approval stage
- S3 backend state management
- DynamoDB state locking
- Archived tfplan artifacts

---

## Task 7 – Blue-Green Deployment

Blue-Green deployment implemented using:
- Two Auto Scaling Groups:
  - asg-blue
  - asg-green
- Two Target Groups:
  - tg-blue
  - tg-green
- One Application Load Balancer

Deployment Flow:
1. Detect active environment
2. Deploy to idle environment
3. Perform smoke test
4. Switch ALB traffic
5. Maintain rollback environment

Additional Features:
- Manual rollback pipeline
- Deployment logs stored in S3
- Zero downtime deployment strategy

---

# Security Features

- SonarQube Static Analysis
- Trivy Container Scanning
- tfsec Terraform Security Scanning
- IAM Role-based AWS Authentication
- Jenkins Credentials Management
- Non-root Docker Runtime

---

# Pipeline Workflow

```text
GitHub Push
      ↓
Jenkins Pipeline Trigger
      ↓
Build Application
      ↓
Run Tests
      ↓
SonarQube Analysis
      ↓
Quality Gate Check
      ↓
Build Docker Image
      ↓
Trivy Security Scan
      ↓
Push to AWS ECR
      ↓
Blue-Green Deployment
      ↓
Smoke Testing
      ↓
Production Traffic Switch
```

---

# Deployment Strategy

The system uses Blue-Green deployment to achieve:
- Zero downtime deployments
- Easy rollback support
- Safer production releases
- Controlled traffic switching

At any moment:
- One environment serves production traffic
- The second environment remains standby

---

# Future Improvements

- Kubernetes deployment support
- Helm chart integration
- Prometheus and Grafana monitoring
- Automated rollback on monitoring alerts
- ArgoCD GitOps deployment

---

# Author

**Muhammad Waseem Hanif**  
BS Software Engineering  
FAST CFD Campus  

GitHub Repository:  
https://github.com/waseem3720/jenkins-terraform-cicd

Shared Library Repository:  
https://github.com/waseem3720/jenkins-shared-library