# Terraform Commands Reference

Core Terraform CLI workflow, state inspection, workspace management, formatting, and debugging commands.

---

## 1. Core Workflow (`init` → `validate` → `plan` → `apply` → `destroy`)

```bash
# Initialize working directory, download providers & modules
terraform init
terraform init -upgrade

# Format .tf files to canonical HCL style
terraform fmt
terraform fmt -recursive -check

# Validate syntax and internal configuration consistency
terraform validate

# Generate and preview an execution plan
terraform plan
terraform plan -out=tfplan

# Apply changes (with interactive confirmation, or from saved plan)
terraform apply
terraform apply tfplan
terraform apply -auto-approve

# Tear down all Terraform-managed infrastructure
terraform destroy
terraform destroy -auto-approve
```

---

## 2. Variables & Outputs

```bash
# Pass variables via CLI flag or .tfvars file
terraform plan -var="instance_type=t3.micro"
terraform apply -var-file="prod.tfvars"

# Display declared outputs
terraform output
terraform output -raw public_ip
terraform output -json
```

---

## 3. State Management (`terraform state`)

```bash
# Show all resources currently tracked in state
terraform state list

# Inspect detailed attributes of one resource
terraform state show aws_instance.web

# Rename/move a resource in state without destroying it
terraform state mv aws_instance.old aws_instance.new

# Remove a resource from state (leaves real infrastructure intact)
terraform state rm aws_instance.web

# Refresh state against real cloud APIs
terraform apply -refresh-only
```

---

## 4. Workspaces (Multiple Environments)

```bash
# List all workspaces and show current active workspace (*)
terraform workspace list

# Create and switch to a new workspace
terraform workspace new dev
terraform workspace new prod

# Switch between workspaces
terraform workspace select dev

# Show current workspace name
terraform workspace show
```

---

## 5. Inspection, Graph & Troubleshooting

```bash
# Print dependency graph in DOT format
terraform graph

# Open interactive HCL expression console
terraform console

# Import an existing cloud resource into Terraform state
terraform import aws_s3_bucket.logs my-existing-bucket

# Enable debug logging
TF_LOG=DEBUG terraform plan
```
