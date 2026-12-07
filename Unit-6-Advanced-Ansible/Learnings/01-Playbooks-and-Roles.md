# Advanced Ansible: Playbooks and Roles

## 1. Playbook Structure & Execution

An **Ansible Playbook** is a YAML file containing one or more **plays**. Each play maps a group of target hosts to an ordered list of **tasks** (plus optional `vars`, `handlers`, and `roles`).

### Anatomy of a Playbook
```yaml
---
- name: Configure Web Servers
  hosts: webservers
  become: true
  vars:
    http_port: 80

  tasks:
    - name: Install Nginx package
      ansible.builtin.apt:
        name: nginx
        state: present
        update_cache: true

    - name: Deploy index page from Jinja2 template
      ansible.builtin.template:
        src: index.html.j2
        dest: /var/www/html/index.html
        mode: "0644"
      notify: Restart Nginx

  handlers:
    - name: Restart Nginx
      ansible.builtin.service:
        name: nginx
        state: restarted
```

### Key YAML Rules
- Indentation uses **spaces only** (2 spaces standard) — **never tabs**.
- Lists start with `- ` (`tasks`, `hosts`, `roles`).
- Key-value mappings use `key: value`.
- Quote strings containing colons or starting with `{{` (e.g., `"{{ app_port }}"`).

---

## 2. Ansible Roles

A **Role** decomposes large playbooks into modular, reusable components with a standardized directory layout so Ansible loads files automatically without explicit paths:

| Directory | Purpose |
| :--- | :--- |
| `tasks/main.yml` | Main list of tasks executed by the role |
| `handlers/main.yml` | Handlers triggered by `notify` |
| `templates/` | Jinja2 (`.j2`) templates referenced by filename directly |
| `files/` | Static files copied via `copy` module |
| `defaults/main.yml` | Lowest-precedence default variables (easy to override) |
| `vars/main.yml` | Higher-precedence role variables |
| `meta/main.yml` | Role metadata and role dependencies |

### Using Roles in `site.yml`
```yaml
---
- name: Apply standard web stack
  hosts: webservers
  become: true
  roles:
    - common
    - role: webserver
      vars:
        site_title: "INT-333 Production Portal"
```
