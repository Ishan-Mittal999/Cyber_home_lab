
# Troubleshooting Guide

Common issues encountered while building this Active Directory Home Lab and how to fix them:

| Issue | Likely Cause | Fix |
| :--- | :--- | :--- |
| Cannot ping between Windows VMs | Windows Firewall blocks ICMP by default | Test connectivity against `192.168.10.10` (Splunk) or create an inbound ICMP firewall rule if needed. |
| No logs appearing in Splunk `index=endpoint` | `inputs.conf` edited in `default/` or service not restarted | Place `inputs.conf` in `etc\system\local\`, switch **SplunkForwarder** service Log On to **Local System**, and restart the service. |
| Splunk web UI unreachable from Windows | Wrong port or missing receiving/firewall rule | Browse to `http://192.168.10.10:8000` and verify receiving port `9997` is enabled in Splunk Settings. |
| `TARGET-PC` cannot join `mydfir.local` | DNS still pointing to `8.8.8.8` | Change `TARGET-PC` IPv4 DNS server to the Domain Controller IP (`192.168.10.7`). |
| `group 'vboxsf' does not exist` on Ubuntu | Missing guest utilities package | Run `sudo apt-get install virtualbox-guest-utils`, reboot, then add user to `vboxsf`. |
| Crowbar does not find valid password | Missing target password or wrong CIDR | Confirm the test password is in `passwords.txt` and target IP uses `/32` (`192.168.10.100/32`). |
| Atomic Red Team files quarantined | Microsoft Defender blocking test payloads | Add a lab-only exclusion for `C:\` or `C:\AtomicRedTeam` inside Windows Security. |
| Atomic Red Team events not visible right away | Splunk ingestion/indexing delay | Wait 1–2 minutes and expand the Splunk time range (`Last 15 minutes` or `Last 60 minutes`). |
