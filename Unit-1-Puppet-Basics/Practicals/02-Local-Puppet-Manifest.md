# Practicals 02 & 03 — Install Puppet and Apply Basic Manifests

## Aim
1. **Practical 02:** Install and configure Puppet (`puppet-agent`) on an isolated Linux VM.
2. **Practical 03:** Write, validate, dry-run, and apply declarative Puppet manifests to manage files, users, packages, and services.

---

## Procedure (Practical 02: Install & Configure Puppet)

1. Verify your Linux distribution:
   ```bash
   cat /etc/os-release
   ```
2. Install the Puppet 8 repository and `puppet-agent` package (Ubuntu example):
   ```bash
   sudo apt-get update && sudo apt-get install -y wget lsb-release
   CODENAME=$(lsb_release -cs)
   wget https://apt.puppet.com/puppet8-release-${CODENAME}.deb
   sudo dpkg -i puppet8-release-${CODENAME}.deb
   sudo apt-get update && sudo apt-get install -y puppet-agent
   ```
3. Add Puppet binaries to your `PATH`:
   ```bash
   export PATH=/opt/puppetlabs/bin:$PATH
   echo 'export PATH=/opt/puppetlabs/bin:$PATH' >> ~/.bashrc
   ```
4. Verify the installation:
   ```bash
   puppet --version
   facter os.family
   ```

---

## Procedure (Practical 03: Create & Apply Manifests)

### Step 1: Create a Basic File & User Manifest
Use the included manifest [manifests/hello.pp](../manifests/hello.pp) or create `hello.pp`:

```puppet
# Manage a system banner file
file { '/tmp/puppet-lab.txt':
  ensure  => file,
  content => "INT-333 Puppet Configuration Management Lab\nHost: ${facts['networking']['fqdn']}\n",
  mode    => '0644',
}

# Ensure a lab group and user exist
group { 'devops':
  ensure => present,
}

user { 'labadmin':
  ensure     => present,
  gid        => 'devops',
  shell      => '/bin/bash',
  managehome => true,
  require    => Group['devops'],
}

notify { 'lab_status':
  message => "Applied Puppet manifest on ${facts['os']['name']}",
}
```

### Step 2: Validate Syntax
```bash
puppet parser validate hello.pp
```
*(No output and exit code `0` indicates valid syntax.)*

### Step 3: Preview Changes with `--noop`
```bash
sudo puppet apply --noop hello.pp
```

### Step 4: Apply the Manifest
```bash
sudo puppet apply hello.pp
```

### Step 5: Test Idempotency
Run the exact same command a second time:
```bash
sudo puppet apply hello.pp
```
Observe that Puppet prints **zero** resource modification notices on the second run.

---

## Verification

```bash
cat /tmp/puppet-lab.txt
ls -l /tmp/puppet-lab.txt
id labadmin
```

### Drift Remediation Test
1. Delete `/tmp/puppet-lab.txt`:
   ```bash
   rm -f /tmp/puppet-lab.txt
   ```
2. Re-run `sudo puppet apply hello.pp` — Puppet detects the missing file and automatically restores it.

---

## Expected Result
- `puppet --version` outputs the installed Puppet version.
- `/tmp/puppet-lab.txt` exists with mode `0644` and dynamically populated hostname content.
- User `labadmin` and group `devops` are created idempotently.
