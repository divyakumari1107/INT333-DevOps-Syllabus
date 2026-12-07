# Ansible Installation Guide

Ansible runs on a **Control Node** (Linux, macOS, or Windows via WSL2) and manages **Managed Nodes** over SSH without needing any agent installed on the targets.

---

## 1. Prerequisites

### Control Node
- Python 3.9+
- OpenSSH client
- Linux/macOS (or Windows 10/11 **WSL2 Ubuntu**)

### Managed Nodes
- SSH server running (`openssh-server`)
- Python 3 installed
- SSH public key authentication configured from Control Node

---

## 2. Installing on Ubuntu / Debian

### Option A: Official Ubuntu PPA (Latest Ansible)
```bash
sudo apt-get update
sudo apt-get install -y software-properties-common
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt-get install -y ansible
```

### Option B: Python `pip` / `pipx` (Recommended for Isolated Versions)
```bash
sudo apt-get update && sudo apt-get install -y python3-pip pipx
pipx install --include-deps ansible
pipx ensurepath
```

---

## 3. Installing on RHEL / Rocky / Fedora

```bash
# On Fedora
sudo dnf install -y ansible

# On RHEL / Rocky Linux 9
sudo dnf install -y epel-release
sudo dnf install -y ansible
```

---

## 4. Installing on macOS

```bash
brew install ansible
```

---

## 5. Verify Installation & Prepare Passwordless SSH

```bash
ansible --version
```

### Generate & Copy SSH Keys to Managed Nodes
```bash
# 1. Generate an Ed25519 SSH keypair on the Control Node (if you don't have one)
ssh-keygen -t ed25519 -C "ansible-control"

# 2. Copy the public key to each managed node
ssh-copy-id ubuntu@192.168.56.21
ssh-copy-id ubuntu@192.168.56.22

# 3. Test passwordless login
ssh ubuntu@192.168.56.21 "hostname && python3 --version"
```
