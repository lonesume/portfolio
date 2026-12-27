output "aws_account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "aws_region" {
  value = data.aws_region.current.region
}

output "aws_identity" {
  value = data.aws_caller_identity.current.arn
}
output "ecr_repository_url" {
  value = aws_ecr_repository.atlas.repository_url
}
output "github_actions_role_arn" {
  value = aws_iam_role.github_actions.arn
}