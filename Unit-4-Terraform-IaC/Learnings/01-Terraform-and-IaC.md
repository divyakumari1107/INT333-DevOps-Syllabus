# Terraform and Infrastructure as Code (IaC)

## 1. What is Infrastructure as Code?

**Infrastructure as Code (IaC)** is the practice of provisioning, configuring, and managing compute, networking, storage, and cloud services using version-controlled definition files rather than clicking through cloud web consoles.

---

## 2. What is Terraform?

**Terraform** (by HashiCorp) is an open-source, cloud-agnostic, declarative IaC tool written in Go. It uses **HashiCorp Configuration Language (HCL)** to describe desired infrastructure across AWS, Azure, GCP, Kubernetes, Docker, GitHub, and hundreds of other providers.

### Key Benefits & Use Cases
1. **Multi-Cloud & Provider Agnostic:** One consistent workflow across AWS, Azure, GCP, and local providers.
2. **Declarative State Tracking:** Knows what exists (`terraform.tfstate`) vs. what is declared in `.tf` files and computes exact create/update/destroy plans.
3. **Immutable Infrastructure Mindset:** Replaces broken servers cleanly rather than patching drifting VMs.
4. **Reproducible Environments:** Spin up identical Dev, QA, Staging, and Production stacks in minutes.
5. **Safer Changes via `terraform plan`:** Preview exact additions, modifications, and deletions before touching production.

---

## 3. Terraform Architecture

```text
+--------------------+         +----------------------+         +------------------+
|  HCL Config Files  | ------> |   Terraform Core     | ------> |    Providers     |
|  (*.tf, *.tfvars)  |         | (Plan & Graph Engine)|         | (AWS/Azure/GCP)  |
+--------------------+         +----------+-----------+         +--------+---------+
                                          |                              |
                                          v                              v
                               +----------------------+         Cloud / API Calls
                               |  terraform.tfstate   |         (Create/Read/Update/
                               |   (Current State)    |          Destroy Resources)
                               +----------------------+
```

- **Terraform Core:** Reads `.tf` files and `.tfstate`, builds a **Directed Acyclic Graph (DAG)** of resource dependencies, and coordinates provider plugins over RPC.
- **Providers:** Plugins downloaded during `terraform init` (e.g., `hashicorp/aws`, `hashicorp/azurerm`, `hashicorp/google`, `hashicorp/local`) that translate HCL resources into cloud API calls.

---

## 4. Standard Terraform Workflow

1. **Write:** Author `.tf` configuration files (providers, resources, variables, outputs).
2. **Init (`terraform init`):** Download required providers, backend plugins, and child modules.
3. **Format & Validate (`terraform fmt` / `terraform validate`):** Ensure clean syntax and valid attribute references.
4. **Plan (`terraform plan`):** Dry-run comparing HCL configuration against real state; prints `+ create`, `~ update`, `-/+ replace`, `- destroy`.
5. **Apply (`terraform apply`):** Executes the plan to reach desired infrastructure state and updates `terraform.tfstate`.
6. **Destroy (`terraform destroy`):** Cleanly tears down all managed resources when no longer needed.
