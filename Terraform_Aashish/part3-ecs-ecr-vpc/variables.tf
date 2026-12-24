variable "aws_region" {
  default = "us-east-1"
}

variable "ecs_execution_role_arn" {
  description = "ARN of ecsTaskExecutionRole"
  default     = "arn:aws:iam::123456789012:role/ecsTaskExecutionRole"
}
