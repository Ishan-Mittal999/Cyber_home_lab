
# Phase 5: Attacks, Emulation & Detection

## Objective
Generate realistic attack telemetry using Kali Linux (`crowbar`) and Atomic Red Team, then investigate the resulting logs in Splunk.

## 1. Configure Kali Static IP & Tools
1. Set static IP via Network Manager:
   - IP: `192.168.10.250/24`, Gateway: `192.168.10.1`, DNS: `8.8.8.8`.
2. Disconnect/reconnect the interface and verify with `ip a` and `ping 192.168.10.10`.
3. Install `crowbar` and prepare a workspace:
   ```bash
   sudo apt-get update && sudo apt-get upgrade -y
   mkdir -p ~/Desktop/ad-project && cd ~/Desktop/ad-project
   sudo apt-get install -y crowbar
   sudo gunzip /usr/share/wordlists/rockyou.txt.gz
   head -n 20 /usr/share/wordlists/rockyou.txt > passwords.txt
   # Append the lab test user's password to passwords.txt for verification
   ```

## 2. Enable RDP on `TARGET-PC`
1. Open **System Properties → Remote**.
2. Select **Allow remote connections to this computer**.
3. Click **Select Users → Add** → add `jsmith` and `tsmith`.

## 3. Run RDP Brute-Force Attack (Crowbar)
```bash
crowbar -b rdp -u tsmith -C passwords.txt -s 192.168.10.100/32
```
> Use `/32` CIDR notation so Crowbar targets only the single host `192.168.10.100`.

## 4. Investigate in Splunk
```spl
index=endpoint tsmith
```
- **Event ID `4625`** (*An account failed to log on*): 20 failed attempts clustered within seconds.
- **Event ID `4624`** (*An account was successfully logged on*): 1 success showing workstation `kali` and source IP `192.168.10.250`.

## 5. Install & Run Atomic Red Team on `TARGET-PC`
1. Add a **lab-only** Microsoft Defender folder exclusion for `C:\` (never do this on a production machine!).
2. Run [`scripts/install-atomic-red-team.ps1`](../scripts/install-atomic-red-team.ps1) in an elevated PowerShell window.
3. Run MITRE ATT&CK tests:
   ```powershell
   # T1136.001 - Create Account: Local Account
   Invoke-AtomicTest T1136.001

   # T1059.001 - Command and Scripting Interpreter: PowerShell
   Invoke-AtomicTest T1059.001
   ```
4. Query Splunk (`index=endpoint "NewLocalUser"` or `index=endpoint "bypass"` — see [`detections/splunk-queries.md`](../detections/splunk-queries.md)) to verify visibility.
