# Practical 11 — Install Ansible and Create an Inventory

## Aim
Install Ansible on a control node, configure an inventory file (with local and/or remote VM targets), and verify connectivity using the `ping` module.

---

## Included Files in This Repo
- [../examples/ansible.cfg](../examples/ansible.cfg)
- [../examples/inventory.ini](../examples/inventory.ini)
- [../examples/Vagrantfile](../examples/Vagrantfile)

---

## Procedure

### Step 1: Install Ansible
```bash
sudo apt-get update
sudo apt-get install -y ansible
ansible --version
```

### Step 2: Inspect the Inventory File
Navigate to `Unit-5-Ansible-Basics/examples/`:
```bash
cd Unit-5-Ansible-Basics/examples
cat inventory.ini
```
- Notice `[local]` uses `ansible_connection=local` so you can test immediately even without a second VM.
- Notice `[webservers]` and `[databases]` show how multi-node VirtualBox/Vagrant VMs are grouped.

### Step 3: Inspect the Inventory Graph
```bash
ansible-inventory -i inventory.ini --graph
```

### Step 4: Test Connectivity (`ping` Module)
```bash
# Test local node (works out of the box)
ansible local -i inventory.ini -m ping

# Test remote VMs (when VMs are running and SSH keys are configured)
ansible webservers -i inventory.ini -m ping
```

---

## Expected Output
```text
localhost | SUCCESS => {
    "changed": false,
    "ping": "pong"
}
```

---

## Expected Result
- `ansible --version` prints the installed Ansible core version and Python interpreter.
- `ansible-inventory --graph` displays all host groups cleanly.
- `ansible ... -m ping` returns `"ping": "pong"` confirming SSH/local execution and Python availability on the target.
