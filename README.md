# Terraform Cloud Workload Identity Role

This Terraform configuration sets up AWS IAM resources to enable HCP Terraform (Terraform Cloud) workload identity authentication using OpenID Connect (OIDC).

## What This Creates

- **OIDC Provider**: Establishes trust between AWS and HCP Terraform
- **IAM Role**: Role that HCP Terraform workspaces can assume
- **Policy Attachment**: Attaches a policy to the role

## Prerequisites

- AWS Account with appropriate permissions
- HCP Terraform account & organization
- Terraform >= 1.9
- AWS Provider ~> 6.0

## Usage

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Review the plan**:
   ```bash
   terraform plan
   ```

3. **Apply the configuration**:
   ```bash
   terraform apply
   ```

4. **Configure your HCP Terraform workspace**:
   - Add the output `role_arn` as an environment variable in your workspace

## Outputs

- `oidc_provider_arn` - ARN of the OIDC provider
- `role_arn` - ARN of the IAM role (use this in your HCP Terraform workspace)
- `role_name` - Name of the IAM role
- `oidc_provider_url` - URL of the OIDC provider

## Security Considerations

⚠️ **Important**: This configuration currently grants `AdministratorAccess`. For production use, consider:
- Creating a custom policy with least-privilege permissions
- Restricting the workspace condition to specific workspaces instead of `*`

## Customization

To customize for your organization:
1. Update the organization name in [data.tf](data.tf) (currently: `hcp-poc-jazeel`)
2. Modify the workspace pattern to match your naming convention
3. Replace `AdministratorAccess` with a more restrictive policy

## Resources Created

- `aws_iam_openid_connect_provider.hcp_terraform`
- `aws_iam_role.tfc_workload_identity_role`
- `aws_iam_role_policy_attachment.tfc_workload_identity_role_full_access`
