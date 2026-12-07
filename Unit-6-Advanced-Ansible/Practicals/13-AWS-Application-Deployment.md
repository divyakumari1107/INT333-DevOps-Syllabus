# Practical 13 — Deploy a Sample Web Application on AWS EC2 Using Ansible

## Aim
Connect Ansible from a local control node to a running AWS EC2 Ubuntu/Amazon Linux instance over SSH and automate deploying a sample web application with Nginx.

---

## Prerequisites
- An AWS EC2 instance running Ubuntu 22.04/24.04 (Free Tier `t2.micro` or `t3.micro`).
- Security Group allowing inbound TCP ports `22` (SSH) and `80` (HTTP).
- Downloaded SSH private key (`~/.ssh/aws-lab-key.pem`) with restricted permissions:
  ```bash
  chmod 400 ~/.ssh/aws-lab-key.pem
  ```

---

## Procedure

### Step 1: Configure EC2 Inventory
Use the template in [../project/aws-deploy/inventory.aws.ini.example](../project/aws-deploy/inventory.aws.ini.example):
```bash
cd Unit-6-Advanced-Ansible/project/aws-deploy
cp inventory.aws.ini.example inventory.ini
```
Replace `<EC2_PUBLIC_IP>` and `<PATH_TO_KEY_PEM>` with your actual EC2 IP and local key path (`inventory.ini` can stay untracked).

### Step 2: Test SSH & Ansible Connectivity
```bash
ansible aws_web -i inventory.ini -m ping
```
Expected: `"ping": "pong"`.

### Step 3: Validate & Run the Deployment Playbook
```bash
ansible-playbook -i inventory.ini deploy-ec2-app.yml --syntax-check
ansible-playbook -i inventory.ini deploy-ec2-app.yml
```
The playbook:
1. Updates APT cache and installs `nginx`.
2. Deploys a styled INT-333 sample application page (`/var/www/html/index.html`) showing the EC2 instance's hostname, private/public facts, and deployment timestamp.
3. Configures Nginx site and reloads via a handler.
4. Verifies `http://localhost/` returns HTTP `200`.

---

## Verification

From your local machine:
```bash
curl -I http://<EC2_PUBLIC_IP>/
curl -s http://<EC2_PUBLIC_IP>/
```
Or open `http://<EC2_PUBLIC_IP>/` in your web browser.

---

## Cleanup (Important!)
Terminate the EC2 instance from the AWS Console (or via `aws ec2 terminate-instances`) after taking screenshots/observations to avoid ongoing AWS charges.
