
# Phase 1: Architecture & Planning

## Objective
Design the logical network diagram and plan IP addressing before installing any virtual machines. Having a clear diagram helps you understand data flow and prepares you for cybersecurity interview whiteboard questions.

## Recommended Hardware Requirements
- **RAM:** 16 GB minimum recommended (can work on 8 GB by installing one VM at a time and reducing Windows VMs to 2 GB RAM after setup)
- **Storage:** 250 GB free disk space
- **Architecture:** x86-64 Windows/Linux host (Apple Silicon M1/M2/M3 Mac users should build this lab in the cloud using Vultr or Microsoft Azure)

## Network & IP Addressing Plan
- **Subnet:** `192.168.10.0/24`
- **VirtualBox Network Mode:** NAT Network (`ad-project`)
- **Gateway:** `192.168.10.1`
- **Domain:** `mydfir.local`

| Component | OS | IP Address | Role & Installed Tools |
| :--- | :--- | :--- | :--- |
| Splunk Server | Ubuntu Server 22.04 | `192.168.10.10` | SIEM receiving logs on port `9997` (Web UI `:8000`) |
| Domain Controller (`addc01`) | Windows Server 2022 | `192.168.10.7` | Active Directory, DNS, Sysmon, Splunk UF |
| Target PC (`TARGET-PC`) | Windows 10 Pro | `192.168.10.100` | Domain-joined workstation, Sysmon, Splunk UF, Atomic Red Team |
| Attacker (`kali`) | Kali Linux | `192.168.10.250` | Offensive testing (`crowbar`, `rockyou.txt`) |

## Diagramming in draw.io
1. Open [draw.io](https://app.diagrams.net/).
2. Add two **Server** icons (`Splunk Server`, `Active Directory DC`), two **Computer** icons (`TARGET-PC`, `Kali Linux` in red), a **Switch**, a **Router**, and a **Cloud** (Internet).
3. Connect all four hosts to the switch, the switch to the router, and the router to the Internet.
4. Draw green dotted lines from `addc01` and `TARGET-PC` to the `Splunk Server` to represent log forwarding over port `9997`.
5. Export the diagram as PNG/SVG into `diagrams/ad-lab-topology.png`.
