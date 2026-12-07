# Advanced Ansible Commands Reference

Commands for playbook execution, syntax checking, dry runs, tags, roles (`ansible-galaxy`), Vault encryption, and AWS collections.

---

## 1. Playbook Execution & Validation

```bash
# Check YAML and Ansible playbook syntax
ansible-playbook -i inventory.ini site.yml --syntax-check

# Dry-run mode with live config file diff
ansible-playbook -i inventory.ini site.yml --check --diff

# Execute playbook normally
ansible-playbook -i inventory.ini site.yml

# Increase verbosity (-v, -vv, -vvv, -vvvv for SSH debug)
ansible-playbook -i inventory.ini site.yml -vv

# Limit execution to specific host(s) or group
ansible-playbook -i inventory.ini site.yml --limit web01

# Override variables from CLI
ansible-playbook -i inventory.ini site.yml -e "app_env=staging nginx_port=8080"
```

---

## 2. Tags & Step-by-Step Debugging

```bash
# List all tasks and tags in a playbook
ansible-playbook -i inventory.ini site.yml --list-tasks
ansible-playbook -i inventory.ini site.yml --list-tags

# Run only tasks matching specific tag(s)
ansible-playbook -i inventory.ini site.yml --tags "install,config"

# Skip tasks matching a tag
ansible-playbook -i inventory.ini site.yml --skip-tags "restart"

# Step through tasks interactively (confirm y/n before each task)
ansible-playbook -i inventory.ini site.yml --step
```

---

## 3. Roles & Collections (`ansible-galaxy`)

```bash
# Scaffold a standard Ansible role directory layout
ansible-galaxy role init roles/webserver

# Install a role or collection from Ansible Galaxy
ansible-galaxy collection install amazon.aws
ansible-galaxy install -r requirements.yml

# List installed collections
ansible-galaxy collection list
```

---

## 4. Secrets Management (`ansible-vault`)

```bash
# Create a new encrypted variable file
ansible-vault create secrets.yml

# Edit or view an encrypted file
ansible-vault edit secrets.yml
ansible-vault view secrets.yml

# Encrypt an existing plaintext file
ansible-vault encrypt group_vars/prod/vault.yml

# Run a playbook prompting for the Vault password
ansible-playbook -i inventory.ini site.yml --ask-vault-pass
```
