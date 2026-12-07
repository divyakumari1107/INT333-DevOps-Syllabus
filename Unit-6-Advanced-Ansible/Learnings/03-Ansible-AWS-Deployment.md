# Ansible with AWS for Application Deployment

## 1. Cloud Automation Overview

Ansible automates both **cloud configuration** (connecting to EC2 instances via SSH) and **cloud orchestration** (using the `amazon.aws` collection or pairing with Terraform).

---

## 2. Typical AWS EC2 Deployment Workflow

1. **Provision Infrastructure:**
   - Launch an Ubuntu/Amazon Linux EC2 instance with a Security Group allowing:
     - TCP `22` (SSH from your IP)
     - TCP `80` / `443` (HTTP/HTTPS traffic)
   - Attach an SSH Key Pair (`my-ec2-key.pem`, permissions `chmod 400`).
2. **Configure Inventory:**
   - Static inventory pointing to the EC2 Public IP (`ansible_host=<EC2_PUBLIC_IP>`, `ansible_user=ubuntu`, `ansible_ssh_private_key_file=~/.ssh/my-ec2-key.pem`), **or**
   - Dynamic inventory (`aws_ec2.yml`) querying EC2 tags automatically.
3. **Execute Deployment Playbook:**
   - Update OS packages & install web server (`nginx` or `apache2`).
   - Clone or template application assets into `/var/www/html/`.
   - Configure reverse proxy or custom vhost and trigger reload via handler.
   - Verify health endpoint locally with `ansible.builtin.uri` (`status_code: 200`).

---

## 3. Security Best Practices for AWS + Ansible

- **Never commit `.pem` private keys or AWS Access/Secret Keys** into Git.
- Use `ansible-vault` for API tokens or database passwords.
- Restrict SSH (`22`) security group ingress to your personal IP (`<my-ip>/32`).
- Use `become: true` cleanly rather than logging in directly as `root`.
- Terminate/destroy EC2 instances after lab completion to stay within AWS Free Tier limits.
