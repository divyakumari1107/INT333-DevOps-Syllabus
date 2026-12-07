# Introduction to Ansible and Architecture

## 1. Configuration Management & What Makes Ansible Different

**Ansible** is an open-source IT automation engine used for configuration management, application deployment, cloud provisioning, and orchestration.

Unlike Puppet or Chef, Ansible is:
- **Agentless:** No daemon or agent software needs to be installed on managed servers.
- **Push-Based:** Control node pushes tasks over standard **SSH** (Linux) or **WinRM** (Windows).
- **Human-Readable:** Uses **YAML** instead of a custom programming DSL.
- **Idempotent:** Modules check current state before making changes.

---

## 2. How Ansible Works Internally

```text
+-----------------------------------+
|         Control Node              |
|  [Inventory] + [Playbook/Modules] |
+-----------------+-----------------+
                  |  1. Connects via SSH
                  |  2. Transfers small Python module script
                  v
+-----------------------------------+
|         Managed Node              |
|  3. Executes module in Python     |
|  4. Returns JSON result & cleans  |
|     up temporary script           |
+-----------------------------------+
```

1. Ansible reads your **Inventory** to find target IPs/hostnames.
2. It connects over **SSH** (using `Paramiko` or native `OpenSSH`).
3. It copies the requested **Module** (small Python script) to the managed node's `~/.ansible/tmp/`.
4. The managed node runs the module, returns structured **JSON** output (`changed`, `failed`, `msg`), and deletes the temporary script.

---

## 3. Main Components of Ansible

| Component | Description |
| :--- | :--- |
| **Control Node** | Machine with Ansible installed from which commands and playbooks are executed. |
| **Managed Nodes** | Target servers/VMs/network devices controlled by Ansible (no Ansible install required). |
| **Inventory** | INI or YAML file listing managed hosts, host groups, and connection variables. |
| **Modules** | Discrete units of work (`apt`, `dnf`, `copy`, `template`, `service`, `user`, `file`). |
| **Plugins** | Extend Ansible core behavior (connection, callback, filter, lookup plugins). |
| **Playbooks** | YAML files orchestrating ordered plays and tasks across host groups. |

---

## 4. Ansible & Red Hat

Originally created by Michael DeHaan in 2012, Ansible was acquired by **Red Hat** in 2015. Red Hat integrates Ansible into:
- **Ansible Core (`ansible-core`):** The minimal open-source CLI and execution engine.
- **Ansible Community Package (`ansible`):** `ansible-core` bundled with curated community collections.
- **Red Hat Ansible Automation Platform (AAP) / AWX:** Enterprise web UI, RBAC, REST API, job scheduling, and workflows.

---

## 5. From Shell Scripts to Ansible

| Aspect | Traditional Shell Script | Ansible Playbook |
| :--- | :--- | :--- |
| **Idempotency** | Must write manual `if/else` guards everywhere | Built into almost every module |
| **OS Portability** | Breaks between `apt` (Ubuntu) and `dnf` (RHEL) | Abstracts via `package` / `ansible_os_family` |
| **Multi-Host Execution** | Requires custom `for host in ...; do ssh ...` loops | Built-in parallel SSH (`forks`) & host groups |
| **Readability & Reporting** | Raw stdout text | Structured `ok` / `changed` / `failed` recap |
