# Ansible Basic Commands Reference

Essential commands for verifying Ansible installation, inspecting inventories, testing SSH connectivity, and running ad-hoc tasks.

---

## 1. Version & Configuration

```bash
# Display Ansible version, config file path, and Python version
ansible --version

# Inspect active Ansible configuration settings
ansible-config dump --only-changed
```

---

## 2. Inventory Inspection

```bash
# Display inventory structure as a visual graph
ansible-inventory -i inventory.ini --graph

# Dump full inventory variables as JSON
ansible-inventory -i inventory.ini --list

# List all hosts matching a pattern
ansible all -i inventory.ini --list-hosts
ansible webservers -i inventory.ini --list-hosts
```

---

## 3. Ad-Hoc Commands (`ansible <pattern> -m <module> -a "<args>"`)

```bash
# Test SSH & Python connectivity across all hosts
ansible all -i inventory.ini -m ping

# Run an arbitrary command (command module is default)
ansible all -i inventory.ini -a "uptime"
ansible all -i inventory.ini -a "df -h"

# Run shell commands with pipes/redirects (requires shell module)
ansible all -i inventory.ini -m shell -a "ps aux | grep nginx"

# Gather full system facts from managed nodes
ansible webservers -i inventory.ini -m setup
ansible webservers -i inventory.ini -m setup -a "filter=ansible_os_family"

# Manage packages with privilege escalation (-b / --become)
ansible webservers -i inventory.ini -b -m apt -a "name=nginx state=present update_cache=yes"

# Manage services
ansible webservers -i inventory.ini -b -m service -a "name=nginx state=started enabled=yes"

# Copy a file to remote hosts
ansible all -i inventory.ini -b -m copy -a "src=./hello.txt dest=/tmp/hello.txt mode=0644"

# Manage users
ansible all -i inventory.ini -b -m user -a "name=devops state=present shell=/bin/bash"
```

---

## 4. Documentation Lookup (`ansible-doc`)

```bash
# List all installed modules
ansible-doc -l

# Read documentation & examples for a specific module
ansible-doc copy
ansible-doc apt
ansible-doc service
```
