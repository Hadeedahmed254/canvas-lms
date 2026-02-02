# 🚀 Enterprise Canvas LMS CI/CD Pipeline on AWS

This repository demonstrates a production-grade CI/CD and Infrastructure-as-Code (IaC) setup for deploying **Canvas LMS** on Amazon Web Services (AWS) using **EKS (Kubernetes)**.

## 🏗 Architecture Overview
The architecture is designed for high availability, security, and scalability:

- **Compute**: Amazon EKS (Elastic Kubernetes Service) with managed node groups.
- **Database**: Amazon RDS for PostgreSQL (Multi-AZ for production).
- **Caching**: Amazon ElastiCache for Redis.
- **Storage**: Amazon S3 for user uploads and static assets.
- **CI/CD**: GitHub Actions integrated with Amazon ECR (Elastic Container Registry).
- **Security**: Trivy for container scanning, AWS Secrets Manager for sensitive data.

## 🛠 Tech Stack
- **IaC**: Terraform (VPC, EKS, RDS, Redis, S3).
- **Orchestration**: Kubernetes (Helm charts / Manifests).
- **CI/CD**: GitHub Actions.
- **Containerization**: Multi-stage Docker optimization.
- **Monitoring**: AWS CloudWatch + Prometheus/Grafana (recommended).

## 🚀 The CI/CD Pipeline
The pipeline is defined in `.github/workflows/deploy.yml` and includes the following stages:

1.  **Lint & Test**: Automatic Ruby (Rubocop) and Javascript linting + RSpec unit tests.
2.  **Security Audit**: trivy-action scans the container image for vulnerabilities before pushing.
3.  **Build**: Optimized Multi-stage Docker build to keep image sizes small.
4.  **Push**: Secure push to Amazon ECR with image tagging.
5.  **Deploy**: 
    - Rolling updates to EKS.
    - Automated Database Migrations.
    - Slack/Discord notifications (optional).

## 📂 Project Structure
```text
├── .github/workflows/  # CI/CD Pipeline Definitions
├── terraform/          # Infrastructure as Code (AWS Resources)
├── k8s/                # Kubernetes Manifests (Deployments, HPA, SVC)
├── Dockerfile          # Optimized Multi-stage Canvas LMS Dockerfile
└── README.md           # Documentation & Strategy
```

## 💡 Why this approach?
- **Zero Downtime**: Kubernetes rolling updates ensure the application remains available during deployments.
- **Scalability**: Horizontal Pod Autoscaler (HPA) automatically scales Canvas based on CPU/Memory usage.
- **Immutable Infrastructure**: Using Terraform ensures the environment is reproducible and version-controlled.
- **Security First**: Non-root container execution and automated vulnerability scanning at the CI level.

## 🛠 How to Deploy
1.  **Provision Infrastructure**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Setup Secrets**: Add `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` to GitHub Secrets.
3.  **Deploy**: Push to the `main` branch to trigger the pipeline.

---
*Developed by [Your Name] for the Canvas LMS AWS DevOps Pitch.*
