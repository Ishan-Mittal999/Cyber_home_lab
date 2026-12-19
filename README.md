# Active Directory Home Lab — Build, Attack & Detect

![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Platform](https://img.shields.io/badge/Virtualization-VirtualBox-blue)
![SIEM](https://img.shields.io/badge/SIEM-Splunk%20Enterprise-FF5C00)
![Telemetry](https://img.shields.io/badge/Logging-Sysmon-informational)
![Adversary%20Emulation](https://img.shields.io/badge/Emulation-Atomic%20Red%20Team-red)
![MITRE](https://img.shields.io/badge/Framework-MITRE%20ATT%26CK-8A2BE2)

A hands-on, on-premise **Active Directory Home Lab** built to simulate a real enterprise Windows domain environment, ingest rich endpoint and server telemetry into **Splunk Enterprise**, emulate adversary behavior using **Kali Linux** and **Atomic Red Team**, and investigate attacks from a **SOC / Blue Team** perspective.

> **Why this project matters:** Most organizations rely on Active Directory to manage users, computers, and permissions. Building this lab from scratch demonstrates practical skills in **IT/Windows administration, networking, SIEM engineering, telemetry collection, offensive testing, and detection engineering**—all documented so both recruiters and fellow students can easily follow along.

---

## Table of Contents

- [Architecture & Lab Topology](#architecture--lab-topology)
- [Virtual Machine & IP Inventory](#virtual-machine--ip-inventory)
- [Skills & Tools Demonstrated](#skills--tools-demonstrated)
- [Project Walkthrough](#project-walkthrough)
- [Repository Structure](#repository-structure)
- [Attack & Detection Highlights](#attack--detection-highlights)
- [Recommended Screenshots (Proof of Work)](#recommended-screenshots-proof-of-work)
- [Future Enhancements](#future-enhancements)
- [Ethical Use Disclaimer](#ethical-use-disclaimer)
- [Credits & References](#credits--references)

---

## Architecture & Lab Topology

All four virtual machines sit inside an isolated VirtualBox **NAT Network** (`192.168.10.0/24`), allowing them to communicate with each other while keeping internet access for updates and downloads. Both Windows hosts run **Sysmon** and the **Splunk Universal Forwarder** to ship security telemetry to the Splunk server on TCP port `9997`.

```mermaid
flowchart TB
    Internet((Internet)) --- Router[NAT Network Router<br/>192.168.10.1]
    Router --- Switch[Virtual Switch<br/>192.168.10.0/24]

    Switch --- Splunk[Ubuntu Server 22.04<br/>Splunk Enterprise<br/>192.168.10.10]
    Switch --- DC[Windows Server 2022<br/>AD DC: addc01<br/>mydfir.local | 192.168.10.7]
    Switch --- Target[Windows 10 Pro<br/>TARGET-PC<br/>192.168.10.100]
    Switch --- Kali[Kali Linux<br/>Attacker Machine<br/>192.168.10.250]

    DC -. Sysmon + UF (TCP 9997) .-> Splunk
    Target -. Sysmon + UF (TCP 9997) .-> Splunk
    Kali -- RDP Brute Force (Crowbar) --> Target
```

---

## Virtual Machine & IP Inventory

| Hostname / Role | Operating System | IP Address | Key Software / Services |
| :--- | :--- | :--- | :--- |
| **Splunk Server** | Ubuntu Server 22.04 LTS | `192.168.10.10/24` | Splunk Enterprise (Web UI `:8000`, Receiver `:9997`) |
| **addc01** (Domain Controller) | Windows Server 2022 (Desktop Exp.) | `192.168.10.7/24` | AD DS (`mydfir.local`), DNS, Sysmon, Splunk UF |
| **TARGET-PC** (Workstation) | Windows 10 Pro | `192.168.10.100/24` | Domain-joined, RDP enabled, Sysmon, Splunk UF, Atomic Red Team |
| **Kali** (Attacker) | Kali Linux 64-bit | `192.168.10.250/24` | `crowbar`, `rockyou.txt` wordlist |

- **Network:** `192.168.10.0/24` (VirtualBox NAT Network named `ad-project`)
- **Default Gateway:** `192.168.10.1`
- **Domain Name:** `mydfir.local`
- **Domain Users Created:** `jsmith` (Jenny Smith — `IT` OU), `tsmith` (Terry Smith — `HR` OU)
- **Splunk Index:** `endpoint`

> **Hardware Requirements:** At least **16 GB RAM** and **250 GB disk space** are recommended for running all VMs smoothly. (On 8 GB RAM machines, install VMs one at a time and reduce Windows VMs to 2 GB RAM after setup. Apple Silicon M1/M2/M3 Mac users should deploy in the cloud using Vultr or Azure.)

---

## Skills & Tools Demonstrated

- **Virtualization & Networking:** VirtualBox NAT Network design, static IP configuration (Windows IPv4 & Ubuntu Netplan), CIDR notation (`/24`, `/32`), DNS resolution, VM snapshots, and SHA-256 hash verification.
- **Enterprise Identity (Active Directory):** Promoting a Windows Server to a Domain Controller, creating Organizational Units (`IT`, `HR`), managing domain user accounts, configuring domain DNS, and joining Windows endpoints to a domain.
- **SIEM & Telemetry Engineering:** Deploying Splunk Enterprise on Linux, configuring receiving port `9997`, creating custom indexes (`endpoint`), deploying **Sysmon** with Olaf Hartong's modular config, and tuning `inputs.conf` for Windows Universal Forwarders.
- **Offensive Security & Adversary Emulation:** Performing targeted RDP brute-force testing with **Crowbar** and a custom `rockyou.txt` subset, and running **MITRE ATT&CK**-mapped **Atomic Red Team** tests (`T1136.001`, `T1059.001`).
- **Blue Team Investigation & Detection:** Querying Splunk SPL for Windows Security Event IDs (`4625`, `4624`, `4720`), identifying visibility gaps, and validating detection telemetry.

---

## Project Walkthrough

This lab is structured into five clear phases—follow the detailed guides inside `docs/` to reproduce it step by step:

1. **[Phase 1 — Architecture & Planning](docs/01-architecture-and-planning.md):** Hardware requirements, IP addressing plan, and `draw.io` topology design.
2. **[Phase 2 — Virtual Machine Setup](docs/02-vm-setup.md):** Installing VirtualBox (with SHA-256 verification) and provisioning Windows 10, Kali Linux, Windows Server 2022, and Ubuntu Server 22.04.
3. **[Phase 3 — Splunk & Sysmon Configuration](docs/03-splunk-and-sysmon.md):** Setting up the NAT Network, Ubuntu Netplan static IP, Splunk Enterprise, Sysmon, Universal Forwarder, and `inputs.conf`.
4. **[Phase 4 — Active Directory Deployment](docs/04-active-directory-setup.md):** Installing AD DS, promoting `addc01` (`mydfir.local`), creating OUs/users, joining `TARGET-PC`, and taking VM snapshots.
5. **[Phase 5 — Attacks, Emulation & Detection](docs/05-attacks-and-detection.md):** Running an RDP brute-force attack with Crowbar, hunting Event IDs `4625`/`4624` in Splunk, and executing Atomic Red Team techniques.
6. **[Troubleshooting Guide](docs/06-troubleshooting.md):** Fixes for the most common lab pitfalls (DNS, `NT SERVICE` permissions, ICMP pings, Defender exclusions, and Crowbar CIDR).

---

## Repository Structure

```text
active-directory-home-lab/
├── README.md                          # Project overview (this file)
├── LICENSE                            # MIT License
├── .gitignore                         # Ignores ISOs, VMs, wordlists, temp files
├── docs/
│   ├── 01-architecture-and-planning.md
│   ├── 02-vm-setup.md
│   ├── 03-splunk-and-sysmon.md
│   ├── 04-active-directory-setup.md
│   ├── 05-attacks-and-detection.md
│   └── 06-troubleshooting.md
├── configs/
│   ├── netplan/
│   │   └── 00-installer-config.yaml   # Ubuntu static IP configuration
│   ├── splunk/
│   │   └── inputs.conf                # Windows Universal Forwarder inputs
│   └── sysmon/
│       └── README.md                  # Sysmon modular config setup guide
├── detections/
│   └── splunk-queries.md              # SPL queries for hunting lab attacks
├── scripts/
│   ├── create-ad-users.ps1            # Optional PowerShell OU & user setup
│   └── install-atomic-red-team.ps1    # Atomic Red Team installation script
├── diagrams/
│   └── README.md                      # Where to export draw.io topology image
└── screenshots/
    └── README.md                      # Checklist of proof-of-work screenshots
```

---

## Attack & Detection Highlights

### 1. RDP Brute-Force Attack (Kali → `TARGET-PC`)
- Enabled RDP on `TARGET-PC` for domain users `jsmith` and `tsmith`.
- Built a targeted 21-line password list from `rockyou.txt` and executed `crowbar` against `192.168.10.100/32`.
- **Splunk Investigation (`index=endpoint tsmith`):**
  - Identified **20 failed logon events** (Event ID **`4625`**) clustered within seconds—a clear indicator of brute-force activity.
  - Identified **1 successful logon event** (Event ID **`4624`**) showing the attacker workstation name (`kali`) and source IP (`192.168.10.250`).

### 2. Adversary Emulation (Atomic Red Team)
- Installed **Invoke-AtomicRedTeam** on `TARGET-PC` (with a lab-only Microsoft Defender exclusion).
- Executed **`T1136.001`** (Create Account: Local Account) — created `NewLocalUser` and checked Splunk telemetry for detection latency/visibility gaps.
- Executed **`T1059.001`** (Command & Scripting Interpreter: PowerShell) — detected encoded/bypass PowerShell execution strings in Sysmon & Splunk logs.

See [`detections/splunk-queries.md`](detections/splunk-queries.md) for the exact SPL queries used.

---

## Recommended Screenshots (Proof of Work)

To make this portfolio stand out to recruiters, add screenshots to `screenshots/` covering:
1. Lab topology diagram (`diagrams/ad-lab-topology.png`)
2. VirtualBox Manager showing all 4 VMs
3. Active Directory Users and Computers (`IT` and `HR` OUs with `jsmith`, `tsmith`)
4. Splunk `Search & Reporting` showing both hosts (`TARGET-PC` & `addc01`) under `index=endpoint`
5. Crowbar successful RDP brute-force output on Kali
6. Splunk showing Event ID `4625` spike and `4624` success from Kali
7. Atomic Red Team execution and corresponding Splunk detection

---

## Future Enhancements

- [ ] Build automated **Splunk alerts and dashboards** for brute-force attempts and privilege escalation.
- [ ] Add a **pfSense / OPNsense firewall** to simulate segmented VLANs and forward syslog (`UDP 514`) to Splunk.
- [ ] Deploy **Wazuh** or **Zeek / Suricata** for additional EDR and network IDS telemetry.
- [ ] Simulate Kerberoasting, Pass-the-Hash, and Golden Ticket attacks with corresponding detection rules.

---

## Ethical Use Disclaimer

All offensive techniques and attack simulations documented in this repository were performed strictly inside an isolated, self-owned local virtual lab for **educational and defensive research purposes**. Never run brute-force tools or adversary emulation scripts against systems or networks without explicit written authorization.

---

## Credits & References

- Guided by the **Active Directory Project (Home Lab)** 5-part series by **[MyDFIR](https://www.youtube.com/@MyDFIR)**
- **Sysmon Modular Config:** [olafhartong/sysmon-modular](https://github.com/olafhartong/sysmon-modular)
- **Atomic Red Team:** [redcanaryco/invoke-atomicredteam](https://github.com/redcanaryco/invoke-atomicredteam)
- **MITRE ATT&CK Framework:** [attack.mitre.org](https://attack.mitre.org/)
