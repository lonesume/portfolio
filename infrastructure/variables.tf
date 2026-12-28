variable "image_digest" {
  description = "Immutable ECR image digest for deployment"
  type        = string
}

variable "allowed_ip" {
  description = "Authorized IPv4 CIDR for Atlas testing"
  type        = string
}