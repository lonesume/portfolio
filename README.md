# Brian Joseph | Developer Portfolio

A Next.js developer portfolio extended with a cloud-native DevOps
infrastructure and automated CI/CD pipeline through Operation Atlas.

## Operation Atlas

Operation Atlas is an independent DevOps engineering initiative
designed to transform an existing web application into a secure,
containerized, reproducible, and automatically deployable cloud workload.

The original portfolio remains hosted on Vercel, while AWS serves
as an independent cloud deployment environment.

## Technology Stack

| Category                | Technology                 |
| ----------------------- | -------------------------- |
| Application             | Next.js, React, TypeScript |
| Containerization        | Docker, Docker Buildx      |
| CI/CD                   | GitHub Actions             |
| Infrastructure as Code  | Terraform                  |
| Cloud Provider          | Amazon Web Services        |
| Container Registry      | Amazon ECR, GHCR           |
| Container Orchestration | Amazon ECS Fargate         |
| Authentication          | OpenID Connect, AWS IAM    |
| Networking              | Amazon VPC                 |
| Security Scanning       | Trivy                      |
| Observability           | Amazon CloudWatch          |
| Version Control         | Git, GitHub                |

## System Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Build and Test]
    D --> E[Docker Smoke Tests]
    E --> F[Trivy Security Scan]
    F --> G[Multi-Architecture Build]
    G --> H[GitHub Container Registry]
    G --> I[Amazon ECR]
    C --> J[AWS OIDC Authentication]
    J --> I
    J --> K[ECS Deployment]
    I --> K
    K --> L[ECS Fargate]
    L --> M[CloudWatch Logs]
    N[Terraform] --> I
    N --> L
    N --> O[VPC and Security Groups]
    N --> P[IAM Roles]
    N --> M
    O --> L
```

## Engineering Features

### Continuous Integration

- Automated application builds and validation.
- Container-based smoke testing.
- HTTP response validation across application routes.
- Automated vulnerability scanning using Trivy.
- Pipeline failure on detected fixable high or critical vulnerabilities.

### Continuous Delivery

- Automated publishing to Amazon ECR and GHCR.
- Multi-platform builds supporting AMD64 and ARM64.
- Immutable ECR image tags.
- Digest-pinned container deployments.
- Automated ECS task definition registration.
- ECS service updates and deployment stability verification.
- Branch-restricted AWS deployments.

### Infrastructure as Code

AWS infrastructure is provisioned and managed using Terraform.

Managed resources include:

- Virtual Private Cloud (VPC)
- Public subnet
- Internet gateway and route table
- Security groups
- Elastic Container Registry
- ECS cluster
- ECS task definition
- ECS service
- IAM roles and policies
- GitHub OIDC identity provider
- CloudWatch log group

### Security

- Short-lived AWS credentials through GitHub OIDC.
- No persistent AWS access keys required by CI/CD.
- Resource-scoped deployment permissions where supported.
- Restricted IAM role passing.
- ECR encryption and image scanning.
- Non-root container execution.
- IP-restricted application ingress.
- ECS deployment circuit breaker with rollback enabled.

### Observability

Application runtime logs are centralized through Amazon CloudWatch,
providing visibility into container startup and application behavior.

ECS service status and task lifecycle are monitored using the AWS CLI.

## AWS Runtime Configuration

| Parameter             | Configuration      |
| --------------------- | ------------------ |
| Region                | us-east-2          |
| Compute               | AWS Fargate        |
| Operating System      | Linux              |
| Architecture          | ARM64              |
| CPU                   | 0.25 vCPU          |
| Memory                | 512 MiB            |
| Application Port      | 3000               |
| Deployment Strategy   | Rolling deployment |
| Default Desired Count | 0                  |

## Repository Structure

```text
portfolio/
├── .github/
│   └── workflows/
│       └── ci.yml
├── infrastructure/
│   ├── ecr.tf
│   ├── ecs.tf
│   ├── ecs-iam.tf
│   ├── iam.tf
│   ├── logging.tf
│   ├── main.tf
│   ├── network.tf
│   ├── oidc.tf
│   ├── outputs.tf
│   ├── providers.tf
│   ├── service.tf
│   ├── variables.tf
│   └── versions.tf
├── docs/
│   └── design.md
├── public/
├── src/
├── Dockerfile
├── .dockerignore
└── README.md
```

## Local Development

Install dependencies:

```bash
npm ci
```

Start the development server:

```bash
npm run dev
```

## Local Container Execution

Build the Docker image:

```bash
docker build -t atlas-portfolio .
```

Run the container:

```bash
docker run --rm -p 3000:3000 atlas-portfolio
```

Access the application at:

http://localhost:3000

## Infrastructure Deployment

Prerequisites:

- AWS CLI
- Terraform
- Docker
- Authenticated AWS account
- Existing ECR image digest for the task definition

Initialize Terraform:

```bash
terraform -chdir=infrastructure init
```

Validate the configuration:

```bash
terraform -chdir=infrastructure validate
```

Provide the required Terraform variables:

```bash
export TF_VAR_image_digest="sha256:YOUR_IMAGE_DIGEST"
export TF_VAR_allowed_ip="$(curl -4 -fsS https://checkip.amazonaws.com)/32"
```

Review and apply infrastructure changes:

```bash
terraform -chdir=infrastructure plan -out=atlas.tfplan
terraform -chdir=infrastructure apply atlas.tfplan
```

The initial ECR repository must be provisioned and populated
before deploying a task definition that references its image.

## Operational Cost Management

The AWS environment is configured as an on-demand development
and demonstration environment.

Start the application:

```bash
aws ecs update-service \
  --cluster atlas-cluster \
  --service atlas-service \
  --desired-count 1 \
  --region us-east-2 \
  --profile atlas
```

Stop the application:

```bash
aws ecs update-service \
  --cluster atlas-cluster \
  --service atlas-service \
  --desired-count 0 \
  --region us-east-2 \
  --profile atlas
```

Scaling to zero eliminates ongoing Fargate task compute usage
while preserving infrastructure and deployment configuration.

Registry storage and logging costs may still apply.

## Deployment Validation

- Successfully provisioned AWS infrastructure using Terraform.
- Successfully authenticated GitHub Actions through AWS OIDC.
- Successfully published multi-architecture container images.
- Successfully automated ECS task definition updates.
- Successfully launched the application on AWS Fargate.
- Verified application accessibility through a web browser.
- Verified application startup through CloudWatch logs.
- Successfully scaled the service back to zero.

## Current Limitations

This environment is intended for engineering demonstrations,
not production-grade public hosting.

- Direct HTTP access through a temporary public IP.
- Single-subnet deployment.
- No dedicated application load balancer.
- No custom domain or TLS termination.
- Terraform state is currently managed locally.
- Runtime availability requires at least one running ECS task.

## Design Documentation

The original portfolio design research, functional requirements,
wireframes, and UI/UX references are preserved in
[docs/design.md](docs/design.md).

The application was originally built using the
[T3 Stack](https://create.t3.gg/) and drew design inspiration
from [Erik Jonsson](https://erikjonsson.se/).

## Author

Brian Joseph

Computer Science — Florida A&M University

Software Engineering | Cloud Infrastructure | DevOps

[GitHub](https://github.com/lonesume)
