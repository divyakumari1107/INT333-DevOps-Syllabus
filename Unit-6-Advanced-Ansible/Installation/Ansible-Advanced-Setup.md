# Advanced Ansible Setup (Roles, Galaxy & AWS)

## 1. Verify Installed Components

```bash
ansible --version
ansible-playbook --version
ansible-galaxy --version
python3 --version
```

---

## 2. Recommended Production Project Layout

```text
ansible-project/
├── ansible.cfg
├── inventory/
│   ├── dev.ini
│   └── prod.ini
├── group_vars/
│   ├── all.yml
│   └── webservers.yml
├── host_vars/
├── roles/
│   └── webserver/
│       ├── defaults/main.yml
│       ├── handlers/main.yml
│       ├── tasks/main.yml
│       ├── templates/index.html.j2
│       └── vars/main.yml
└── site.yml
```

---

## 3. Generate a Role Skeleton

```bash
mkdir -p roles
ansible-galaxy role init roles/webserver
```

---

## 4. AWS Deployment Prerequisites

To use AWS dynamic inventory (`amazon.aws.aws_ec2`) or AWS provisioning modules:

```bash
# Install AWS SDK dependencies for Python
pip3 install boto3 botocore

# Install official AWS Ansible collection
ansible-galaxy collection install amazon.aws

# Configure AWS credentials securely (never commit keys!)
aws configure
```
