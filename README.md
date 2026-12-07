# INT-333 | DevOps & Advanced Configuration Management

### Automating Infrastructure. Managing Configurations. Monitoring Reliable Systems.

> *"Don't just learn the tools. Understand the systems behind them. Build, automate, monitor, troubleshoot, and make them work."*

Welcome to the **INT-333 DevOps & Advanced Configuration Management** complete syllabus repository. This repository pairs structured theoretical notes and command references with ready-to-run configuration files, manifests, Nagios plugins, Terraform templates, and Ansible playbooks across all **6 Units** and **15 Lab Practicals**.

---

## Course Roadmap

| Unit | Domain | Core Topics | Primary Tools | Folder |
| :--- | :--- | :--- | :--- | :--- |
| **01** | Puppet Basics | Configuration management, Pull vs Push models, Puppet Master/Agent, CA, Manifests, Facter | Puppet, VirtualBox | [Unit-1-Puppet-Basics](./Unit-1-Puppet-Basics/) |
| **02** | Advanced Puppet | Package/Service/File relationships, Modules, Classes, Functions, ERB Templates, Scaling | Puppet, Apache/Nginx | [Unit-2-Advanced-Puppet](./Unit-2-Advanced-Puppet/) |
| **03** | Nagios Monitoring | Continuous monitoring, Architecture, Plugins, Soft/Hard states, Host & Service checks, Web UI | Nagios Core, Bash, Python | [Unit-3-Nagios-Monitoring](./Unit-3-Nagios-Monitoring/) |
| **04** | Infrastructure as Code | Terraform workflow, HCL syntax, Providers (AWS/Azure/GCP), State, Modules, Workspaces | Terraform, Cloud Providers | [Unit-4-Terraform-IaC](./Unit-4-Terraform-IaC/) |
| **05** | Introduction to Ansible | Agentless architecture, SSH, Inventory files, Ad-hoc commands, Vagrant integration | Ansible, SSH, Vagrant | [Unit-5-Ansible-Basics](./Unit-5-Ansible-Basics/) |
| **06** | Advanced Ansible | Playbooks, Roles, Handlers, Variables, Facts, Prompts, Tags, Blocks, AWS EC2 & Terraform integration | Ansible, AWS, Terraform | [Unit-6-Advanced-Ansible](./Unit-6-Advanced-Ansible/) |

---

## Repository Architecture

```text
INT333-DevOps-Syllabus/
├── .gitignore
├── README.md
├── SYLLABUS.md
│
├── Unit-1-Puppet-Basics/
│   ├── Learnings/          # Core concepts & architecture notes
│   ├── Commands/           # CLI & syntax reference
│   ├── Installation/       # Setup & VM guides
│   ├── Practicals/         # Lab guides (Practicals 1–3)
│   └── manifests/          # Runnable Puppet .pp files
│
├── Unit-2-Advanced-Puppet/
│   ├── Learnings/
│   ├── Commands/
│   ├── Installation/
│   ├── Practicals/         # Lab guides (Practicals 4–6)
│   └── modules/            # Custom Puppet webserver module & ERB templates
│
├── Unit-3-Nagios-Monitoring/
│   ├── Learnings/
│   ├── Commands/
│   ├── Installation/
│   ├── Practicals/         # Lab guides (Practicals 7–10)
│   └── configs/            # Nagios host/service .cfg & Bash/Python check plugins
│
├── Unit-4-Terraform-IaC/
│   ├── Learnings/
│   ├── Commands/
│   ├── Installation/
│   ├── Practicals/         # Lab guides (Practicals 14–15)
│   └── terraform/          # HCL configs, local demo, and reusable AWS module
│
├── Unit-5-Ansible-Basics/
│   ├── Learnings/
│   ├── Commands/
│   ├── Installation/
│   ├── Practicals/         # Lab guides (Practicals 11–12)
│   └── examples/           # Inventory files, ansible.cfg, Vagrantfile
│
└── Unit-6-Advanced-Ansible/
    ├── Learnings/
    ├── Commands/
    ├── Installation/
    ├── Practicals/         # Lab guides (Practicals 12–15)
    └── project/            # Full Ansible roles, playbooks, & Terraform+Ansible workflow
```

---

## 15 Lab Practicals Index

| # | Practical Title | Unit | Guide |
| :---: | :--- | :---: | :--- |
| **01** | Install VirtualBox and Import Learning VMs | Unit 1 | [01-VirtualBox-and-Learning-VMs.md](./Unit-1-Puppet-Basics/Practicals/01-VirtualBox-and-Learning-VMs.md) |
| **02** | Install and Configure Puppet | Unit 1 | [02-Local-Puppet-Manifest.md](./Unit-1-Puppet-Basics/Practicals/02-Local-Puppet-Manifest.md) |
| **03** | Create and Apply Puppet Manifests | Unit 1 | [02-Local-Puppet-Manifest.md](./Unit-1-Puppet-Basics/Practicals/02-Local-Puppet-Manifest.md) |
| **04** | Create and Deploy Puppet Modules | Unit 2 | [03-Puppet-Module-and-Web-Server.md](./Unit-2-Advanced-Puppet/Practicals/03-Puppet-Module-and-Web-Server.md) |
| **05** | Configure Puppet Server-Agent Architecture | Unit 2 | [04-Puppet-Master-Agent-and-Dynamic-Config.md](./Unit-2-Advanced-Puppet/Practicals/04-Puppet-Master-Agent-and-Dynamic-Config.md) |
| **06** | Use Facter and Templates for Dynamic Configuration | Unit 2 | [04-Puppet-Master-Agent-and-Dynamic-Config.md](./Unit-2-Advanced-Puppet/Practicals/04-Puppet-Master-Agent-and-Dynamic-Config.md) |
| **07** | Install Nagios Core and Configure Monitoring | Unit 3 | [07-Install-Nagios-and-Monitor-Web-Server.md](./Unit-3-Nagios-Monitoring/Practicals/07-Install-Nagios-and-Monitor-Web-Server.md) |
| **08** | Create Custom Nagios Plugins (Bash & Python) | Unit 3 | [08-Custom-Nagios-Plugin.md](./Unit-3-Nagios-Monitoring/Practicals/08-Custom-Nagios-Plugin.md) |
| **09** | Monitor Apache/Nginx Web Servers Using Nagios | Unit 3 | [07-Install-Nagios-and-Monitor-Web-Server.md](./Unit-3-Nagios-Monitoring/Practicals/07-Install-Nagios-and-Monitor-Web-Server.md) |
| **10** | Use Nagios Web Interface for Hosts, Services & Alerts | Unit 3 | [10-Nagios-Web-Interface-and-Application.md](./Unit-3-Nagios-Monitoring/Practicals/10-Nagios-Web-Interface-and-Application.md) |
| **11** | Install Ansible and Create Inventory Files | Unit 5 | [11-Install-Ansible-and-Inventory.md](./Unit-5-Ansible-Basics/Practicals/11-Install-Ansible-and-Inventory.md) |
| **12** | Run Ad-Hoc Commands & Write Basic Playbooks | Unit 5 / 6 | [12-Ansible-Ad-Hoc-Commands.md](./Unit-5-Ansible-Basics/Practicals/12-Ansible-Ad-Hoc-Commands.md) / [12-Playbook-Package-and-Service.md](./Unit-6-Advanced-Ansible/Practicals/12-Playbook-Package-and-Service.md) |
| **13** | Deploy a Sample Application on AWS EC2 Using Ansible | Unit 6 | [13-AWS-Application-Deployment.md](./Unit-6-Advanced-Ansible/Practicals/13-AWS-Application-Deployment.md) |
| **14** | Install Terraform and Provision Infrastructure | Unit 4 | [14-Terraform-Local-Resource.md](./Unit-4-Terraform-IaC/Practicals/14-Terraform-Local-Resource.md) |
| **15** | End-to-End Infrastructure & Config with Terraform + Ansible | Unit 4 / 6 | [15-Terraform-Ansible-Workflow.md](./Unit-4-Terraform-IaC/Practicals/15-Terraform-Ansible-Workflow.md) / [15-End-to-End-Terraform-Ansible.md](./Unit-6-Advanced-Ansible/Practicals/15-End-to-End-Terraform-Ansible.md) |

---

## Course Outcomes (CO1–CO6)

- **CO1:** Understand the fundamentals and architecture of Puppet.
- **CO2:** Demonstrate configuration management skills using Puppet manifests, modules, templates, and server-agent workflows.
- **CO3:** Install and configure Nagios Core for continuous infrastructure and application monitoring.
- **CO4:** Understand and implement Infrastructure as Code (IaC) automation using Terraform.
- **CO5:** Describe the agentless architecture of Ansible, its installation, inventory management, and ad-hoc execution.
- **CO6:** Construct modular Ansible playbooks and roles to automate multi-server and cloud deployments.

---

## Infrastructure & Lab Safety Practices

- Run system-level experiments inside isolated VirtualBox / Vagrant VMs or dedicated test cloud accounts.
- Never commit SSH private keys (`*.pem`, `id_rsa`), `.tfvars` secrets, Terraform state files (`*.tfstate`), or cloud credentials.
- Always preview changes before applying (`puppet apply --noop`, `terraform plan`, `ansible-playbook --check`).
- Destroy temporary cloud labs (`terraform destroy`) immediately after verification to prevent unexpected billing.

---

## References & Official Documentation

### Recommended Books
1. *Mastering Puppet 5* — Ryan Russell-Yates, Packt Publishing
2. *Ansible for DevOps: Server and Configuration Management for Humans* — Jeff Geerling
3. *Learning Nagios* — Wojciech Kocjan
4. *Terraform: Up & Running* — Yevgeniy Brikman

### Official Documentation
- [Puppet Documentation](https://www.puppet.com/docs)
- [Nagios Core Documentation](https://www.nagios.org/documentation/)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Ansible Documentation](https://docs.ansible.com/)

---

**Course:** INT-333 – DevOps & Advanced Configuration Management  
**Author:** Divya Kumari  
**Syllabus Reference:** [SYLLABUS.md](./SYLLABUS.md)
