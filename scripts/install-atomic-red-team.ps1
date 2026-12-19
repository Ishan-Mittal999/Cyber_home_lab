
# Run in an elevated PowerShell window on TARGET-PC (lab environment only!)
Set-ExecutionPolicy Bypass -Scope CurrentUser -Force

IEX (IWR 'https://raw.githubusercontent.com/redcanaryco/invoke-atomicredteam/master/install-atomicredteam.ps1' -UseBasicParsing)
Install-AtomicRedTeam -getAtomics

Write-Host "Atomic Red Team installed in C:\AtomicRedTeam" -ForegroundColor Green
