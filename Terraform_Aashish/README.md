# Terraform AWS Deployment (Flask + Express)

This project deploys a Flask backend (port 5000) and a Node.js/Express frontend (port 3000) on AWS using Terraform across three configurations:

1. **Part 1 (`part1-single-ec2/`)**: Both Flask and Express on a single EC2 instance.
2. **Part 2 (`part2-separate-ec2/`)**: Flask and Express on two separate EC2 instances in a custom VPC with security groups.
3. **Part 3 (`part3-ecs-ecr-vpc/`)**: Containerized Flask and Express deployed to AWS ECS Fargate with ECR repositories, custom VPC, and an Application Load Balancer (ALB).

## Usage

For each part:
```bash
cd part1-single-ec2   # or part2-separate-ec2 / part3-ecs-ecr-vpc
terraform init
terraform plan
terraform apply
```

## State Management
Each configuration includes an S3 backend block (commented/configurable) for remote state management.
