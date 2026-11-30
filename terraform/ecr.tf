
resource "aws_ecr_repository" "developer_handover_app" {
  name                 = "developer-handover-app"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = var.project_tags
}
