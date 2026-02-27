data "tls_certificate" "provider" {
  url = "https://app.terraform.io"
}

data "aws_iam_policy_document" "tfc_oidc_assume_role_policy" {
  statement {
    effect = "Allow"
 
    actions = ["sts:AssumeRoleWithWebIdentity"]
 
    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.hcp_terraform.arn]
    }
 
    condition {
      test     = "StringEquals"
      variable = "app.terraform.io:aud"
      values   = ["aws.workload.identity"]
    }
 
    condition {
      test     = "StringLike"
      variable = "app.terraform.io:sub"
      values   = ["organization:hcp-poc-jazeel:project:*:workspace:*:run_phase:*"]
    }
  }
}

data "aws_iam_policy" "full_access" {
  arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}