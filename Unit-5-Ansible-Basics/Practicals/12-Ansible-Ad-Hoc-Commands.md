# Practical 12 (Part A) — Run Ansible Ad-Hoc Commands

## Aim
Execute one-off administrative tasks across managed hosts using Ansible ad-hoc commands (`setup`, `command`, `shell`, `copy`, `file`, `package`, `service`, `user`).

---

## Prerequisites
- Working Ansible installation and `inventory.ini` from [Practical 11](./11-Install-Ansible-and-Inventory.md).

---

## Procedure

Run the following ad-hoc commands from `Unit-5-Ansible-Basics/examples/` (substitute `local` with `webservers` or `all` depending on your active lab VMs):

### 1. Gather System Facts (`setup`)
```bash
ansible local -i inventory.ini -m setup -a "filter=ansible_distribution*"
ansible local -i inventory.ini -m setup -a "filter=ansible_memtotal_mb"
```

### 2. Check Uptime, Memory & Disk Usage (`command` / `shell`)
```bash
ansible local -i inventory.ini -a "uptime"
ansible local -i inventory.ini -a "free -m"
ansible local -i inventory.ini -m shell -a "df -h | grep -E 'Filesystem|/$'"
```

### 3. Manage Files (`file` & `copy`)
```bash
# Create a directory
ansible local -i inventory.ini -m file -a "path=/tmp/ansible-demo state=directory mode=0755"

# Copy a file with specific permissions
ansible local -i inventory.ini -m copy -a "content='Hello from Ansible Ad-Hoc\n' dest=/tmp/ansible-demo/info.txt mode=0644"

# Verify file contents
ansible local -i inventory.ini -a "cat /tmp/ansible-demo/info.txt"
```

### 4. Manage Packages & Services (with `--become` / `-b`)
```bash
# Install curl on target nodes
ansible local -i inventory.ini -b -m package -a "name=curl state=present"

# Ensure SSH service is running (on Linux VMs)
ansible webservers -i inventory.ini -b -m service -a "name=ssh state=started enabled=yes"
```

### 5. Clean Up Test Directory (Demonstrating `state=absent`)
```bash
ansible local -i inventory.ini -m file -a "path=/tmp/ansible-demo state=absent"
```

---

## Expected Result
- Facts are returned in structured JSON.
- File creation returns `"changed": true` on the first run and `"changed": false` on the second run (demonstrating idempotency).
- Cleanup removes `/tmp/ansible-demo` cleanly.
