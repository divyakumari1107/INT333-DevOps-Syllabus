# Terraform Configuration, Dependencies, State, Modules & Workspaces

## 1. HCL Configuration Files

Terraform loads all `*.tf` files in the working directory together as one logical configuration. Common file conventions:
- `providers.tf` — `terraform { required_providers { ... } }` and `provider` blocks.
- `variables.tf` — Input `variable` declarations with types, descriptions, and defaults.
- `main.tf` — Core `resource` and `data` blocks.
- `outputs.tf` — `output` values exposed after `apply` (IPs, URLs, IDs).
- `terraform.tfvars` — Concrete variable values (keep secrets out of Git).

---

## 2. Resources, Data Sources & Dependencies

- **`resource`:** Creates/manages infrastructure (e.g., `resource "aws_instance" "web" { ... }`).
- **`data`:** Reads existing infrastructure without modifying it (e.g., `data "aws_ami" "ubuntu" { ... }`).

### Implicit vs. Explicit Dependencies
- **Implicit Dependency (Recommended):** Referencing an attribute of another resource (e.g., `vpc_id = aws_vpc.main.id`) automatically tells Terraform to create `aws_vpc.main` first.
- **Explicit Dependency (`depends_on`):** Used when a dependency is behavioral rather than an attribute reference:
  ```hcl
  resource "aws_instance" "app" {
    # ...
    depends_on = [aws_iam_role_policy_attachment.app_policy]
  }
  ```

---

## 3. State & State Management

Terraform stores a JSON mapping between your `.tf` resource names and real cloud IDs in **`terraform.tfstate`**.

### Why State Matters
- Tracks real-world resource IDs (e.g., `i-0abc123...`).
- Tracks metadata and dependency ordering for safe deletion.
- Improves performance on large infrastructures via caching.

### Local vs. Remote State
- **Local State (`terraform.tfstate`):** Fine for solo learning labs, dangerous for teams (risk of conflicts, accidental loss, or leaking plaintext secrets).
- **Remote State Backends:** Store state centrally with encryption and **state locking** (prevents two engineers running `apply` simultaneously):
  - AWS S3 (+ DynamoDB/native lockfile)
  - Azure Blob Storage
  - Google Cloud Storage (GCS)
  - HCP Terraform (Terraform Cloud)

---

## 4. Modules & Workspaces

### Modules
A **module** is a reusable folder of `.tf` files called via a `module` block so you don't copy-paste VPC or EC2 code across environments:
```hcl
module "web_app" {
  source        = "./modules/ec2_webserver"
  instance_type = var.instance_type
  environment   = terraform.workspace
}
```

### Workspaces
**Workspaces** allow one codebase to maintain separate isolated `.tfstate` files for multiple environments (`default`, `dev`, `staging`, `prod`).
- Access the active workspace name inside HCL via `terraform.workspace` (e.g., `tags = { Environment = terraform.workspace }`).
- Remote state files are stored per workspace automatically under `terraform.tfstate.d/<workspace>/`.
