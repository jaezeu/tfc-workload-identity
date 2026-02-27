output "oidc_provider_arn" {
  description = "ARN of the HCP Terraform OIDC provider"
  value       = aws_iam_openid_connect_provider.hcp_terraform.arn
}

output "role_arn" {
  description = "ARN of the IAM role for workload identity"
  value       = aws_iam_role.tfc_workload_identity_role.arn
}

output "role_name" {
  description = "Name of the IAM role for workload identity"
  value       = aws_iam_role.tfc_workload_identity_role.name
}

output "oidc_provider_url" {
  description = "URL of the HCP Terraform OIDC provider"
  value       = aws_iam_openid_connect_provider.hcp_terraform.url
}
