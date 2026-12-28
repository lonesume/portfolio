resource "aws_ecs_service" "atlas" {
  name            = "atlas-service"
  cluster         = aws_ecs_cluster.atlas.id
  task_definition = aws_ecs_task_definition.atlas.arn
  desired_count   = 0
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = [aws_subnet.public.id]
    security_groups  = [aws_security_group.ecs.id]
    assign_public_ip = true
  }

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }
  lifecycle {
    ignore_changes = [
      task_definition
    ]
  }
  depends_on = [
    aws_iam_role_policy_attachment.ecs_execution,
    aws_route_table_association.public
  ]

  tags = {
    Name = "atlas-service"
  }
}