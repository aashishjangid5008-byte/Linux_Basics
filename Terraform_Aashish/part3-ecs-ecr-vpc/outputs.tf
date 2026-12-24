output "ecr_backend_url" {
  value = aws_ecr_repository.backend.repository_url
}

output "ecr_frontend_url" {
  value = aws_ecr_repository.frontend.repository_url
}

output "alb_dns_name" {
  value = "http://${aws_lb.app_alb.dns_name}"
}
