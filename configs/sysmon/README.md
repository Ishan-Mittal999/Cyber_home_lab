
# Sysmon Configuration

This lab uses **Sysinternals Sysmon** paired with **Olaf Hartong's Modular Sysmon Config**.

## Download Links
- Sysmon: https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon
- Config XML: https://raw.githubusercontent.com/olafhartong/sysmon-modular/master/sysmonconfig.xml

## Installation (Elevated PowerShell)
Extract `Sysmon.zip` and place `sysmonconfig.xml` in your Downloads folder, then run:

```powershell
cd $env:USERPROFILE\Downloads\Sysmon
.\Sysmon64.exe -accepteula -i ..\sysmonconfig.xml
```

Verify the service is running:
```powershell
Get-Service Sysmon64
```
