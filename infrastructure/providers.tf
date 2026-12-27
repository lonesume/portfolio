provider "aws" {
  region  = "us-east-2"
  profile = "atlas"

  default_tags {
    tags = {
      Project     = "Operation Atlas"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}