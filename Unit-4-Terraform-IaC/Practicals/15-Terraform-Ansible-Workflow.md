# Practical 15 — Terraform with Ansible Workflow Overview

## Aim
Understand and execute the end-to-end IaC + Configuration Management pipeline where **Terraform provisions infrastructure** and **Ansible automatically configures the provisioned host**.

*(See [Unit-6 Practical 15](../../Unit-6-Advanced-Ansible/Practicals/15-End-to-End-Terraform-Ansible.md) and [Unit-6/project/terraform-ansible/](../../Unit-6-Advanced-Ansible/project/terraform-ansible/) for the complete runnable code.)*

---

## Division of Responsibilities
- **Terraform:**
  - Provisions VPC/security group (allowing ports `22` and `80`) and an EC2/VM instance.
  - Dynamically generates an Ansible `inventory.ini` file using Terraform's `local_file` resource and `templatefile()`.
- **Ansible:**
  - Connects to the IP address exported by Terraform over SSH.
  - Installs Nginx, deploys the web application HTML, and verifies HTTP `200 OK`.

---

## End-to-End Execution Steps

1. Authenticate your cloud CLI (`aws configure`) and ensure your SSH key pair exists.
2. Run Terraform to create the server and output `inventory.ini`:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
3. Verify Ansible can reach the newly provisioned host:
   ```bash
   ansible all -i inventory.ini -m ping
   ```
4. Run the Ansible configuration playbook:
   ```bash
   ansible-playbook -i inventory.ini site.yml
   ```
5. Open the server's public IP in a browser or test with `curl http://<PUBLIC_IP>/`.
6. Tear down cloud resources after verification:
   ```bash
   terraform destroy
   ```

---

## Safety Reminder
- Never commit `.tfvars`, `.tfstate`, AWS credentials, or `.pem` private keys.
- Always run `terraform destroy` when finished with cloud labs.
