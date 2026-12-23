# AWS Blue-Green CI/CD Deployment Pipeline

A DevOps project demonstrating automated application deployment using **GitHub Actions, AWS OIDC, AWS Systems Manager (SSM), Amazon EC2, and Application Load Balancer (ALB)**.

The pipeline deploys a new application version to the Green environment, verifies its health, and then switches traffic from Blue to Green. It also supports manual rollback.

## Project Overview

The main objective is to automate application deployment while minimizing downtime and reducing deployment risk.

### Key Features

- Automated CI/CD pipeline using GitHub Actions.
- Secure AWS authentication using GitHub OIDC.
- Automated deployment through AWS Systems Manager.
- Blue-Green deployment strategy.
- Application health checks before traffic switching.
- ALB traffic management.
- Automatic rollback to Blue if post-deployment verification fails.
- Manual rollback using GitHub Actions workflow dispatch.
- Flask application with health and version endpoints.

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Run Application Tests]
    D --> E[AWS OIDC Authentication]
    E --> F[AWS Systems Manager]
    F --> G[EC2 Instance]
    G --> H[Blue Flask App - Port 5000]
    G --> I[Green Flask App - Port 5001]
    H --> J[Application Load Balancer]
    I --> J
    J --> K[Users]
```

**Deployment flow:**

1. Developer pushes code to the `main` branch.
2. GitHub Actions starts the CI/CD pipeline.
3. Application tests run.
4. GitHub authenticates with AWS using OIDC.
5. SSM sends deployment commands to EC2.
6. The new version is deployed to Green.
7. Green health is verified.
8. ALB traffic switches to Green.
9. The application version is verified through ALB.
10. If post-switch verification fails, traffic is rolled back to Blue.

## AWS Services Used

| Service | Purpose |
|---|---|
| Amazon EC2 | Hosts Blue and Green Flask applications |
| Application Load Balancer | Routes user traffic |
| Target Groups | Represent Blue and Green environments |
| AWS Systems Manager | Executes deployment commands |
| IAM | Manages permissions and roles |
| GitHub OIDC | Secure authentication from GitHub Actions |
| VPC | Provides network infrastructure |
| Security Groups | Controls network access |

## Technologies Used

- AWS
- GitHub Actions
- Git and GitHub
- Python
- Flask
- Linux
- Bash scripting
- YAML
- AWS CLI
- pytest

## Project Structure

```text
aws-blue-green-cicd/
│
├── .github/
│   └── workflows/
│       └── deploy.yml
│
├── app/
│   ├── app.py
│   └── requirements.txt
│
├── scripts/
│   └── deploy-green.sh
│
├── tests/
│   └── test_app.py
│
├── README.md
└── .gitignore
```

## Application Endpoints

| Endpoint | Description |
|---|---|
| `/` | Application information |
| `/health` | Application health status |
| `/version` | Current deployed application version |

## Deployment Verification

The application was successfully deployed using GitHub Actions.

**Version endpoint:**

```json
{
  "version": "e7c4ab8a3203be6337ea0a30619efcd2d24ada3d"
}
```

**Health endpoint:**

```json
{
  "status": "healthy"
}
```

Both endpoints were verified through the Application Load Balancer.

## Blue-Green Deployment Strategy

- **Blue environment:** Existing application running on port `5000`.
- **Green environment:** New application version running on port `5001`.
- **Traffic management:** ALB listener forwards traffic to the selected target group.

The pipeline keeps Blue active while deploying and checking Green. After Green becomes healthy, traffic switches to Green.

**Important architecture note:** In this implementation, Blue and Green are separate Flask processes on the same EC2 instance, using different ports and target groups. They are not separate EC2 fleets.

## Rollback Strategy

The workflow supports two rollback mechanisms:

1. **Automatic rollback:** If application verification fails after switching to Green, the workflow switches traffic back to Blue.
2. **Manual rollback:** A user can trigger the GitHub Actions workflow manually and select the `rollback` operation.

## Security Practices

- GitHub OIDC authentication instead of storing long-lived AWS access keys in GitHub.
- IAM permissions restricted to the deployment requirements.
- EC2 access through AWS Systems Manager.
- No inbound SSH access required for deployment.
- Security groups restrict application ports to traffic from the ALB.

## How to Run

### 1. Clone the repository

```bash
git clone https://github.com/nehatech829-Devops/aws-blue-green-cicd.git
cd aws-blue-green-cicd
```

### 2. Install dependencies

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r app/requirements.txt
pip install pytest
```

### 3. Run tests

```bash
pytest -v
```

### 4. Deploy

Push changes to the `main` branch to trigger GitHub Actions.

```bash
git add .
git commit -m "Update application"
git push origin main
```

## Learning Outcomes

Through this project, I gained practical experience with:

- Implementing CI/CD pipelines.
- Configuring GitHub Actions.
- Setting up AWS OIDC authentication.
- Managing AWS IAM roles and policies.
- Automating deployments using SSM.
- Configuring ALB listeners and target groups.
- Implementing Blue-Green deployment.
- Performing application health checks.
- Handling deployment failures and rollback.

## Future Improvements

- Deploy Blue and Green on separate EC2 instances or Auto Scaling Groups.
- Add automated integration and security testing.
- Add CloudWatch monitoring and alarms.
- Introduce weighted traffic shifting.
- Add infrastructure provisioning through Terraform.

## Author

**Neha Nair**
