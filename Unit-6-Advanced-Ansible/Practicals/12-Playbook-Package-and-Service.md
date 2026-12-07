# Practical 12 (Part B) — Write and Execute an Ansible Playbook

## Aim
Write a modular Ansible playbook using **variables, facts, Jinja2 templates, handlers, tags, and blocks** to install, configure, and verify an Nginx web server.

---

## Included Playbook & Role in This Repo
- **Full Project:** [../project/webserver-playbook/](../project/webserver-playbook/)
  - `ansible.cfg`
  - `inventory.ini`
  - `site.yml`
  - `roles/webserver/` (`tasks/main.yml`, `handlers/main.yml`, `defaults/main.yml`, `templates/index.html.j2`)

---

## Procedure

1. **Navigate to the Playbook Directory:**
   ```bash
   cd Unit-6-Advanced-Ansible/project/webserver-playbook
   ```

2. **Inspect `site.yml` and `roles/webserver/tasks/main.yml`:**
   - Uses `ansible.builtin.package` / `apt` to install `nginx`.
   - Uses `ansible.builtin.template` to generate `/var/www/html/index.html` using Ansible facts (`ansible_facts['hostname']`, `ansible_facts['distribution']`, `ansible_facts['default_ipv4']['address']`).
   - Uses `notify: Restart Nginx` so Nginx restarts only when config/template changes.
   - Wraps verification inside a `block`/`rescue`/`always` structure.

3. **Validate Playbook Syntax:**
   ```bash
   ansible-playbook -i inventory.ini site.yml --syntax-check
   ```

4. **Dry-Run (`--check --diff`):**
   ```bash
   ansible-playbook -i inventory.ini site.yml --check --diff
   ```

5. **Execute the Playbook:**
   ```bash
   ansible-playbook -i inventory.ini site.yml
   ```

6. **Test Tags & Idempotency:**
   ```bash
   # Run only the verification tag
   ansible-playbook -i inventory.ini site.yml --tags verify

   # Run full playbook a second time and verify changed=0
   ansible-playbook -i inventory.ini site.yml
   ```

---

## Verification

```bash
curl -s http://localhost/
sudo systemctl status nginx
```

---

## Expected Result
- Playbook completes with `failed=0`.
- Second execution shows `changed=0` (full idempotency).
- Web server serves the dynamically rendered Jinja2 template page.
