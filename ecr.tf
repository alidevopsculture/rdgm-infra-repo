# We use a loop (for_each) to create multiple repositories cleanly

resource "aws_ecr_repository" "app_repos" {
    for_each = toset(["rdgm-backend", "rdgm-frontend"])
    name = each.value
    image_tag_mutability = "MUTABLE"

    # Enforces AWS-native scanning on push for vulnerabilities
    image_scanning_configuration {
        scan_on_push = true
    }

    # Encrypts the images at rest using AWS managed keys
    encryption_configuration {
        encryption_type = "KMS"
    }

    tags = {
        Environment = var.environment
        Project = "RoyalDigitalMart"
    }
}

resource "aws_ecr_lifecycle_policy" "cleanup_policy" {
    for_each = aws_ecr_repository.app_repos
    repository = each.value.name

    policy = <<EOF
    {
    "rules": [
        {
            "rulePriority": 1,
            "description": "Keep last 10 images only to keep ECR neat and cut costs",
            "selection": {
                "tagStatus": "any",
                "countType": "imageCountMoreThan",
                "countNumber": 10
            },
            "action": {
                "type": "expire"
            }
        }
    ]
}
EOF
}