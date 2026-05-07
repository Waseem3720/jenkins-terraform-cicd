output "controller_ip" {
  value = aws_instance.jenkins_controller.public_ip
}

output "agent_ip" {
  value = aws_instance.jenkins_agent.public_ip
}

output "alb_dns_name" {
  value = aws_lb.app_alb.dns_name
}

output "tg_blue_arn" {
  value = aws_lb_target_group.tg_blue.arn
}

output "tg_green_arn" {
  value = aws_lb_target_group.tg_green.arn
}

output "ecr_repo_url" {
  value = aws_ecr_repository.myapp_repo.repository_url
}