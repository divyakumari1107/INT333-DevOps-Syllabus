# Variables, Facts, Handlers, Prompts, Tags, and Blocks

## 1. Variables & Environment Variables

Variables parameterize playbooks across environments (`dev`, `prod`) and can live in:
- Playbook `vars:` / `vars_files:`
- `group_vars/<group>.yml` and `host_vars/<host>.yml`
- Role `defaults/main.yml` and `vars/main.yml`
- Command line (`-e "key=value"` — highest precedence)

### Remote Environment Variables (`environment:`)
Pass proxy or runtime environment variables to a task or play:
```yaml
- name: Run database migration
  ansible.builtin.command: python3 manage.py migrate
  environment:
    APP_ENV: production
    PORT: "8080"
```

---

## 2. Ansible Facts (`ansible_facts`)

At the start of a play, Ansible runs the `setup` module (unless `gather_facts: false`) and populates `ansible_facts`:
- `ansible_facts['os_family']` (`Debian`, `RedHat`)
- `ansible_facts['distribution']` (`Ubuntu`, `Rocky`)
- `ansible_facts['default_ipv4']['address']`
- `ansible_facts['processor_vcpus']`
- `ansible_facts['memtotal_mb']`

```yaml
- name: Install Apache on Debian/Ubuntu
  ansible.builtin.apt:
    name: apache2
    state: present
  when: ansible_facts['os_family'] == "Debian"
```

---

## 3. Handlers

**Handlers** are special tasks that run **only when notified** (`notify:`) by a task whose state actually changed (`changed: true`), and they run **once at the end of the play**—even if notified multiple times. Ideal for restarting or reloading services (`nginx`, `sshd`).

---

## 4. Interactive Prompts (`vars_prompt`)

Pause at playbook start to ask the operator for dynamic inputs (or passwords with `private: true`):
```yaml
vars_prompt:
  - name: deploy_version
    prompt: "Enter application version tag to deploy"
    default: "v1.0.0"
    private: false
```

---

## 5. Tags

Attach `tags:` to tasks or roles so you can run or skip subsets of a large playbook:
```yaml
- name: Deploy Nginx config
  ansible.builtin.template:
    src: nginx.conf.j2
    dest: /etc/nginx/nginx.conf
  tags: [config, nginx]
```
Run only tagged tasks: `ansible-playbook site.yml --tags config`.

---

## 6. Blocks (`block` / `rescue` / `always`)

**Blocks** group tasks together to share directives (`become`, `when`, `tags`) or implement `try / catch / finally` error handling:
```yaml
- name: Safe Application Deployment Block
  block:
    - name: Deploy release artifact
      ansible.builtin.copy:
        src: app.html
        dest: /var/www/html/index.html
  rescue:
    - name: Log failure and roll back
      ansible.builtin.debug:
        msg: "Deployment failed — triggering rollback!"
  always:
    - name: Ensure Nginx remains running
      ansible.builtin.service:
        name: nginx
        state: started
```
