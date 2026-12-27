resource "aws_cloudwatch_log_group" "atlas" {
  name              = "/ecs/atlas-portfolio"
  retention_in_days = 7

  tags = {
    Name = "atlas-portfolio-logs"
  }
}