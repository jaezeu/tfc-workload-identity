resource "aws_iam_openid_connect_provider" "hcp_terraform" {
  url = "https://app.terraform.io"
 
  client_id_list = [
    "aws.workload.identity",
  ]
 
  thumbprint_list = [
    data.tls_certificate.provider.certificates[0].sha1_fingerprint,
  ]

  tags = {
    Name        = "HCP Terraform OIDC Provider"
    ManagedBy   = "Terraform"
    Purpose     = "Workload Identity"
    Environment = "Sandbox"
  }
}

resource "aws_iam_role" "tfc_workload_identity_role" {
  name               = "tfc-workload-identity-role"
  description        = "IAM role for HCP Terraform workload identity authentication"
  assume_role_policy = data.aws_iam_policy_document.tfc_oidc_assume_role_policy.json

  tags = {
    Name        = "TFC Workload Identity Role"
    ManagedBy   = "Terraform"
    Purpose     = "Workload Identity"
    Environment = "Sandbox"
  }
}

resource "aws_iam_role_policy_attachment" "tfc_workload_identity_role_full_access" {
  policy_arn = data.aws_iam_policy.full_access.arn
  role       = aws_iam_role.tfc_workload_identity_role.name
}