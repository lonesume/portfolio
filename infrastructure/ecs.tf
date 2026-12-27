resource "aws_ecs_cluster" "atlas" {
  name = "atlas-cluster"

  tags = {
    Name = "atlas-cluster"
  }
}
resource "aws_ecs_task_definition" "atlas" {
  family                   = "atlas-portfolio"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = aws_iam_role.ecs_execution.arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "ARM64"
  }

  container_definitions = jsonencode([
    {
      name      = "atlas-portfolio"
      image     = "${aws_ecr_repository.atlas.repository_url}@${var.image_digest}"
      essential = true

      portMappings = [{
        containerPort = 3000
        hostPort      = 3000
        protocol      = "tcp"
      }]

      environment = [{
        name  = "NODE_ENV"
        value = "production"
      }]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.atlas.name
          "awslogs-region"        = data.aws_region.current.region
          "awslogs-stream-prefix" = "atlas"
        }
      }
    }
  ])

  depends_on = [
    aws_iam_role_policy_attachment.ecs_execution
  ]
}