# Inventory Files, SSH, and Ansible with Vagrant

## 1. Ansible Inventory Files

An **inventory** tells Ansible *which* hosts exist, *how* to group them, and *what* connection settings to use. Inventories can be written in **INI** or **YAML** format.

### INI Inventory Example
```ini
[webservers]
web01 ansible_host=192.168.56.21
web02 ansible_host=192.168.56.22

[databases]
db01 ansible_host=192.168.56.31

# Group of groups
[production:children]
webservers
databases

[production:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/id_ed25519
ansible_python_interpreter=/usr/bin/python3
```

### Common Inventory Behavioral Parameters

| Variable | Purpose |
| :--- | :--- |
| `ansible_host` | Actual IP address or DNS name to connect to |
| `ansible_port` | SSH port (default `22`) |
| `ansible_user` | Remote SSH username |
| `ansible_ssh_private_key_file` | Path to private key for SSH auth |
| `ansible_connection` | `ssh` (default), `local` (control node itself), or `docker` |
| `ansible_become` | Set `true` to escalate privileges via `sudo` |

---

## 2. SSH & `ansible.cfg`

Placing an `ansible.cfg` file in your project root avoids repeating flags like `-i inventory.ini` on every command:

```ini
[defaults]
inventory = ./inventory.ini
remote_user = ubuntu
host_key_checking = False
retry_files_enabled = False
```

---

## 3. Using Ansible with Vagrant

**Vagrant** (by HashiCorp) automates creating and destroying local VirtualBox VMs via a single `Vagrantfile`, making it an ideal companion for testing Ansible playbooks locally.

### Two Ways Vagrant + Ansible Work Together
1. **Vagrant Provisioner (`config.vm.provision "ansible"`):** Vagrant boots the VM and automatically triggers `ansible-playbook` against it using a generated inventory in `.vagrant/provisioners/ansible/inventory/vagrant_ansible_inventory`.
2. **Manual Inventory:** Boot multi-VM labs with `vagrant up`, then point Ansible directly at the private network IPs (`192.168.56.x`) defined in the `Vagrantfile`.

See the ready-to-use `Vagrantfile` and inventory in [../examples/](../examples/).
