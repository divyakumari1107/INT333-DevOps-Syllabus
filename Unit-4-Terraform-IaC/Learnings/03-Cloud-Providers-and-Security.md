# Cloud Providers, Security Best Practices & Terraform with Ansible

## 1. Multi-Cloud Providers (AWS, Azure, GCP)

Terraform uses dedicated provider blocks to talk to each cloud's APIs:

### AWS (`hashicorp/aws`)
```hcl
provider "aws" {
  region = var.aws_region
}
```
*Auth:* Environment variables (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`), `~/.aws/credentials`, or IAM Instance Profiles / OIDC.

### Microsoft Azure (`hashicorp/azurerm`)
```hcl
provider "azurerm" {
  features {}
}
```
*Auth:* `az login` for interactive dev, or Service Principal (`ARM_CLIENT_ID`, `ARM_CLIENT_SECRET`, `ARM_TENANT_ID`, `ARM_SUBSCRIPTION_ID`).

### Google Cloud Platform (`hashicorp/google`)
```hcl
provider "google" {
  project = var.gcp_project_id
  region  = "us-central1"
}
```
*Auth:* `gcloud auth application-default login` or `GOOGLE_APPLICATION_CREDENTIALS` service account JSON.

---

## 2. Terraform Security & Best Practices

1. **Never Hardcode Credentials:** Never put AWS keys, passwords, or `.pem` keys inside `.tf` files. Use environment variables, IAM roles, or secret managers.
2. **Protect State Files:** State files can contain sensitive outputs and passwords—encrypt remote backends at rest and add `*.tfstate*` to `.gitignore`.
3. **Use `sensitive = true`:** Mark secret variables and outputs so Terraform masks them in terminal logs.
4. **Pin Provider & Module Versions:** Use `required_providers` constraints (`~> 5.0`) to prevent breaking updates.
5. **Least Privilege IAM & Network Rules:** Restrict SSH (`22`) to your trusted IP instead of `0.0.0.0/0` in production security groups.
6. **Always Inspect `terraform plan`:** Review destructive actions (`-/+` or `-`) before running `apply`.

---

## 3. Combining Terraform with Ansible

Terraform and Ansible solve **complementary** layers of infrastructure automation:

| Layer | Best Tool | Responsibilities |
| :--- | :--- | :--- |
| **Provisioning (Day 0)** | **Terraform** | Create VPCs, subnets, security groups, load balancers, VMs (EC2/Azure VM/GCE), and outputs (public IPs). |
| **Configuration (Day 1+)** | **Ansible** | SSH into newly provisioned VMs, install packages, render templates, deploy application code, and start services. |

### Integration Pattern
1. Terraform provisions the compute instance(s) and uses the `local_file` resource (or `terraform output`) to generate an `inventory.ini` file with the new server's public IP.
2. Ansible reads that generated inventory and runs a playbook to configure the OS and deploy the web application.
