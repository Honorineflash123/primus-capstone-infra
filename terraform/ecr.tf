resource "aws_ecr_repository" "frontend" {
  name = "primus-capstone/frontend"
}

resource "aws_ecr_repository" "backend" {
  name = "primus-capstone/backend"
}
