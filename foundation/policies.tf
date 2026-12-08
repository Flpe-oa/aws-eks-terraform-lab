resource "aws_iam_role_policy" "github_s3_state" {
  name = "github-actions-s3-state"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = "arn:aws:s3:::lab-trfm-state"

        Condition = {
          StringLike = {
            "s3:prefix" = [
              "eks-lab/*"
            ]
          }
        }
      },
      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject"
        ]

        Resource = "arn:aws:s3:::lab-trfm-state/eks-lab/terraform.tfstate"
      },
      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]

        Resource = "arn:aws:s3:::lab-trfm-state/eks-lab/terraform.tfstate.tflock"
      }
    ]
  })
}