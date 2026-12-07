# Configuration Management

## 1. What is Configuration Management?

**Configuration Management (CM)** is the automated engineering practice of establishing and maintaining systems—servers, software packages, configuration files, users, services, and network rules—in a known, consistent, and desired state over time.

Without configuration management, infrastructure suffers from **configuration drift**: over weeks or months, ad-hoc manual edits (`ssh` + `apt install` + editing `/etc/nginx/nginx.conf`) cause "identical" servers to behave differently.

---

## 2. Why Configuration Management is Needed

1. **Eliminates Manual Errors:** Replaces error-prone manual server setup with repeatable code.
2. **Speed & Scalability:** Configure 100 or 1,000 servers as easily as 1.
3. **Consistency Across Environments:** Dev, staging, and production match identically.
4. **Self-Healing & Drift Remediation:** Automatically reverts unauthorized or accidental manual changes back to the desired state.
5. **Version Control & Auditing:** Infrastructure state lives in Git, providing full history, peer review, and rollback capability.
6. **Disaster Recovery:** Rebuild failed servers from scratch automatically in minutes.

---

## 3. Push-Based vs. Pull-Based Models

Configuration management tools generally follow one of two communication architectures:

| Feature | Pull-Based Model (e.g., Puppet, Chef) | Push-Based Model (e.g., Ansible) |
| :--- | :--- | :--- |
| **How it works** | An agent daemon on each target node periodically polls a central server, downloads its configuration catalog, and enforces it locally. | A central control node connects to target nodes (usually over SSH/WinRM) and pushes configuration tasks on demand. |
| **Agent requirement** | Requires an agent installed on every managed node. | Typically agentless (uses SSH + Python). |
| **Drift correction** | Continuous and automatic (e.g., every 30 minutes). | Happens when playbooks are triggered manually or via CI/CD/scheduler. |
| **Scalability** | High — nodes pull independently, distributing load. | Scales via forks/batching or pull-mode add-ons. |
| **Firewall / Network** | Nodes initiate outbound connections to the server (works well behind NAT). | Control node must reach every managed node directly. |

---

## 4. Declarative vs. Imperative Approaches

- **Imperative (Procedural):** You write *step-by-step instructions* describing **how** to reach a goal (e.g., a Bash script: *"run `apt update`, then run `apt install nginx`, then run `systemctl start nginx`"*). If you run it twice, it may fail or duplicate entries unless you write custom `if/else` checks everywhere.
- **Declarative:** You describe **what** the final desired state should look like (e.g., *"package `nginx` must be `installed`, service `nginx` must be `running`"*). The tool inspects the current state, calculates the delta, and applies only the minimal changes needed.

### Idempotency
A core property of declarative tools like Puppet: **applying the same configuration 1 time or 100 times produces the exact same end state without side effects.** If `nginx` is already installed and running, Puppet does nothing and reports `0 changes`.
