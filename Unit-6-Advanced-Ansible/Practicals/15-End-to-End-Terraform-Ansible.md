# Practical 15 — End-to-End Automation with Terraform and Ansible

## Aim
Build a complete end-to-end IaC + Configuration Management pipeline where **Terraform provisions an AWS EC2 instance and dynamically writes the Ansible inventory**, and **Ansible configures the server and deploys a web application**.

---

## Included Project in This Repo
See [../project/terraform-ansible/](../project/terraform-ansible/):
- `main.tf` — Provisions Security Group, AWS EC2 instance, and generates `generated_inventory.ini` via `local_file`
- `variables.tf` — Region, instance type, key pair name, and SSH key path variables
- `outputs.tf` — Prints EC2 public IP and web URL
- `inventory.tpl` — Template used by Terraform to produce Ansible inventory
- `configure.yml` — Ansible playbook executed against `generated_inventory.ini`

---

## Workflow Diagram

```text
[Terraform: main.tf]
   |-- 1. Creates Security Group (22, 80) + EC2 Instance
   |-- 2. Exports Public IP into generated_inventory.ini
   v
[Ansible: configure.yml]
   |-- 3. Reads generated_inventory.ini
   |-- 4. Installs Nginx + deploys web app + verifies HTTP 200
```

---

## Procedure

1. **Navigate to the Integration Project:**
   ```bash
   cd Unit-6-Advanced-Ansible/project/terraform-ansible
   ```

2. **Initialize & Plan Terraform:**
   ```bash
   terraform init
   terraform plan \
     -var="key_name=my-aws-keypair" \
     -var="private_key_path=~/.ssh/my-aws-keypair.pem"
   ```

3. **Apply Terraform to Provision EC2 & Generate Inventory:**
   ```bash
   terraform apply -auto-approve \
     -var="key_name=my-aws-keypair" \
     -var="private_key_path=~/.ssh/my-aws-keypair.pem"
   ```
   Wait ~30 seconds for EC2 SSH daemon to finish booting.

4. **Verify Generated Inventory & Ping Host:**
   ```bash
   cat generated_inventory.ini
   ansible all -i generated_inventory.ini -m ping
   ```

5. **Run Ansible Playbook Against Provisioned Host:**
   ```bash
   ansible-playbook -i generated_inventory.ini configure.yml
   ```

6. **Verify Deployed Web Application:**
   ```bash
   curl -s "$(terraform output -raw web_url)"
   ```

7. **Destroy All Cloud Resources After Testing:**
   ```bash
   terraform destroy -auto-approve \
     -var="key_name=my-aws-keypair" \
     -var="private_key_path=~/.ssh/my-aws-keypair.pem"
   ```

---

## Expected Result
- Zero manual IP copy-pasting between Terraform and Ansible.
- Terraform provisions infrastructure and hands off host details cleanly to Ansible.
- `terraform destroy` leaves zero orphaned AWS resources.
