
# Phase 2: Virtual Machine Setup

## Objective
Install VirtualBox and provision all four virtual machines required for the lab.

## 1. Install VirtualBox & Verify Integrity
1. Download VirtualBox 7.x from [virtualbox.org](https://www.virtualbox.org/).
2. Verify the installer hash in PowerShell before running:
   ```powershell
   Get-FileHash .\VirtualBox-*.exe
   ```
   Compare the SHA-256 hash with the official checksums page.
3. If prompted for a missing **Microsoft Visual C++ 2019+ Redistributable** dependency, install it and rerun the VirtualBox installer.

## 2. Create the Four Virtual Machines

### A. Windows 10 Pro (`TARGET-PC`)
- Download the Windows 10 ISO using Microsoft's Media Creation Tool.
- **Settings:** 4 GB RAM, 50 GB virtual disk (skip unattended installation).
- During setup, choose **I don't have a product key** → **Windows 10 Pro** → **Custom install**.

### B. Kali Linux (`kali`)
- Download the pre-built **VirtualBox 64-bit** image from [kali.org](https://www.kali.org/).
- Extract the `.7z` archive with **7-Zip** and double-click the `.vbox` file to import it.
- Default credentials: `kali` / `kali`.

### C. Windows Server 2022 (`addc01`)
- Download the ISO from the **Microsoft Evaluation Center**.
- **Settings:** 4 GB RAM (can lower to 2 GB after installation on 8 GB hosts), 50 GB virtual disk (skip unattended installation).
- **Important:** Select **Windows Server 2022 Standard Evaluation (Desktop Experience)**—do not choose the CLI-only option.
- Set a strong password for the built-in `Administrator` account.
- Use **Input → Keyboard → Insert Ctrl-Alt-Del** to unlock the VM.

### D. Ubuntu Server 22.04 LTS (`splunk`)
- Download from [ubuntu.com](https://ubuntu.com/download/server).
- **Settings:** 8 GB RAM (or 4 GB on lower-spec hosts), 2 CPUs, 100 GB virtual disk.
- Skip Ubuntu Pro and optional snap packages during install.
- After reboot and login, update packages:
  ```bash
  sudo apt-get update && sudo apt-get upgrade -y
  ```
