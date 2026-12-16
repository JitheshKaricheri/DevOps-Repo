terraform {
 required_version=">=1.5"
 backend "s3" {}
 required_providers { aws={source="hashicorp/aws",version="~>5.0"} }
}
provider "aws" { region=var.region }
resource "aws_ecs_cluster" "main" { name="${var.project}-cluster" }
resource "aws_cloudwatch_log_group" "app" { name="/ecs/${var.project}" retention_in_days=14 }
