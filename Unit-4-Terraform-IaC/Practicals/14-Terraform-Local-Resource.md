# Practical 14 — Install Terraform and Provision Infrastructure

## Aim
Install Terraform, initialize a working directory, inspect an execution plan, and provision infrastructure cleanly using both a **zero-cost local provider lab** and an **AWS EC2 module example**.

---

## Included Terraform Files in This Repo
- **Zero-Cost Local Lab:** [../terraform/local-demo/](../terraform/local-demo/)
- **AWS EC2 Web Server Module & Root Stack:** [../terraform/aws-ec2-demo/](../terraform/aws-ec2-demo/)

---

## Procedure (Local Provider Lab — No Cloud Account Required)

1. **Navigate to the Local Demo Directory:**
   ```bash
   cd Unit-4-Terraform-IaC/terraform/local-demo
   ```

2. **Initialize Terraform:**
   ```bash
   terraform init
   ```
   *(Downloads the `hashicorp/local` and `hashicorp/random` providers and generates `.terraform.lock.hcl`.)*

3. **Format & Validate Configuration:**
   ```bash
   terraform fmt -check
   terraform validate
   ```

4. **Preview the Execution Plan:**
   ```bash
   terraform plan
   ```
   Observe that Terraform plans to create a random pet server ID and write a rendered configuration summary file (`generated/server-info.txt`).

5. **Apply the Configuration:**
   ```bash
   terraform apply -auto-approve
   ```

6. **Inspect State & Outputs:**
   ```bash
   terraform state list
   terraform output
   cat generated/server-info.txt
   ```

7. **Clean Up:**
   ```bash
   terraform destroy -auto-approve
   ```

---

## Optional Extension: AWS EC2 Provisioning
If you have an AWS account configured via `aws configure`:
```bash
cd ../aws-ec2-demo
terraform init
terraform plan -var="environment=dev"
# Review plan carefully before running apply; always run terraform destroy afterward!
```

---

## Expected Result
- `terraform init`, `terraform validate`, `terraform plan`, `terraform apply`, and `terraform destroy` succeed cleanly.
- `terraform.tfstate` accurately tracks creation and deletion of resources.
