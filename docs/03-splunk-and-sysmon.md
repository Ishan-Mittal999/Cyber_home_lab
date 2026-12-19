
# Phase 3: Splunk & Sysmon Configuration

## Objective
Connect all VMs on an isolated NAT Network, deploy Splunk Enterprise on Ubuntu, and configure Sysmon + Splunk Universal Forwarder on both Windows hosts.

## 1. Create VirtualBox NAT Network
1. Open **Tools → Network → NAT Networks → Create**.
2. Name: `ad-project`
3. IPv4 Prefix: `192.168.10.0/24` (leave DHCP enabled).
4. Attach all four VMs (**Settings → Network → Attached to: NAT Network → `ad-project`**).

## 2. Configure Static IP on Ubuntu (Splunk Server)
Edit `/etc/netplan/00-installer-config.yaml` using the sample in [`configs/netplan/00-installer-config.yaml`](../configs/netplan/00-installer-config.yaml):
```bash
sudo nano /etc/netplan/00-installer-config.yaml
sudo netplan apply
ip a
ping google.com
```

## 3. Install Splunk Enterprise on Ubuntu
1. Download the Linux `.deb` package from [splunk.com](https://www.splunk.com/) (free trial account).
2. Share the download folder via VirtualBox Shared Folders (install `virtualbox-guest-additions-iso` and `virtualbox-guest-utils`, add your user to `vboxsf`, and mount to `~/share`).
3. Install and start Splunk:
   ```bash
   sudo dpkg -i splunk-*.deb
   cd /opt/splunk/bin
   sudo -u splunk ./splunk start --accept-license
   sudo ./splunk enable boot-start -user splunk
   ```
4. Access the Web UI at `http://192.168.10.10:8000`.

## 4. Configure `TARGET-PC` & `addc01`
1. Rename hosts: `TARGET-PC` (Windows 10) and `addc01` (Windows Server 2022).
2. Set static IP on `TARGET-PC`:
   - IP: `192.168.10.100`, Mask: `255.255.255.0`, Gateway: `192.168.10.1`, DNS: `8.8.8.8` (changed to `192.168.10.7` in Phase 4).
3. Install **Splunk Universal Forwarder** (64-bit MSI) pointing to receiving indexer `192.168.10.10:9997`.
4. Install **Sysmon** using Olaf Hartong's modular config (see [`configs/sysmon/README.md`](../configs/sysmon/README.md)).
5. Copy [`configs/splunk/inputs.conf`](../configs/splunk/inputs.conf) into:
   ```text
   C:\Program Files\SplunkUniversalForwarder\etc\system\local\inputs.conf
   ```
   *(Never edit the file inside `\default\`.)*
6. Open `services.msc` → **SplunkForwarder** → **Properties → Log On** → switch to **Local System account**, then restart the service.
7. Repeat steps 3–6 on `addc01`.

## 5. Configure Splunk Server Receiving
1. **Settings → Indexes → New Index** → name it `endpoint`.
2. **Settings → Forwarding and receiving → Configure receiving → New Receiving Port** → enter `9997`.
3. Verify ingestion in **Search & Reporting**:
   ```spl
   index=endpoint
   ```
   Confirm you see logs from **both** `TARGET-PC` and `addc01`.
