# Practical 01 — Install VirtualBox and Import Learning VMs

## Aim
Install Oracle VM VirtualBox, configure virtual networking, and import/prepare Linux learning virtual machines (for Puppet and Ansible labs) in an isolated lab environment.

---

## Requirements
- Host OS: Windows 10/11, macOS, or Linux (64-bit) with hardware virtualization enabled (`VT-x` / `AMD-V` in BIOS/UEFI)
- RAM: Minimum 8 GB (16 GB recommended for multi-VM Master-Agent topologies)
- Free Disk Space: At least 30 GB
- Software:
  - [Oracle VM VirtualBox](https://www.virtualbox.org/wiki/Downloads)
  - Ubuntu Server 22.04/24.04 ISO or pre-built `.ova` Learning VM image

---

## Procedure

### Part A: Install VirtualBox
1. Download the VirtualBox installer for your host OS from the official website.
2. Run the installer with default options (accept the virtual network interface driver prompts).
3. Launch **Oracle VM VirtualBox Manager** and verify installation.
4. *(Optional)* Install the **VirtualBox Extension Pack** matching your exact VirtualBox version.

### Part B: Configure Host-Only / NAT Networking
To allow VMs to access the internet **and** talk to each other over static IPs:
1. Open **File → Tools → Network Manager** in VirtualBox.
2. Under **Host-only Networks**, ensure `VirtualBox Host-Only Ethernet Adapter` exists (e.g., `192.168.56.1/24`), or create a **NAT Network** (`10.0.2.0/24`).
3. For multi-VM labs (Puppet Server + Agent, or Ansible Control + Managed Nodes), attach:
   - **Adapter 1:** NAT (for internet / package downloads)
   - **Adapter 2:** Host-Only Adapter or Internal Network (for VM-to-VM communication)

### Part C: Import a Learning VM (`.ova`)
1. Open **File → Import Appliance**.
2. Browse and select the `.ova` learning VM file.
3. Review CPU (2 vCPUs recommended) and RAM (2048 MB+ for standard node, 4096 MB for Puppet Server).
4. Check **MAC Address Policy → Generate new MAC addresses for all network adapters**.
5. Click **Finish** and wait for import to complete.
6. Take a baseline **Snapshot** (`Clean-Baseline`) before making any changes.

---

## Verification

Boot the VM, log in, and run:
```bash
# Verify OS details and architecture
cat /etc/os-release
uname -a

# Verify network interfaces and internet connectivity
ip addr show
ping -c 3 8.8.8.8
```

---

## Expected Result
- VirtualBox launches cleanly with virtualization enabled.
- Learning VM boots without errors, obtains IP addresses, and can reach package repositories.
- A clean snapshot is saved for quick rollback during future practicals.
