
# Splunk Detection & Hunting Queries (SPL)

All queries target the custom `endpoint` index configured in `configs/splunk/inputs.conf`.

## 1. Confirm Log Ingestion from Both Hosts
```spl
index=endpoint earliest=-24h
| stats count by host, sourcetype
```

## 2. Hunt RDP Brute-Force Activity (Event ID 4625)
```spl
index=endpoint EventCode=4625
| stats count by TargetUserName, IpAddress, WorkstationName, host
| where count >= 5
| sort - count
```

## 3. Successful Logon After Brute Force (Event ID 4624)
```spl
index=endpoint EventCode=4624 tsmith
| table _time, host, TargetUserName, IpAddress, WorkstationName, LogonType
```

## 4. Correlate All Activity for a Target Account
```spl
index=endpoint tsmith
| stats count by EventCode, host
| sort - count
```

## 5. Detect Local Account Creation (MITRE T1136.001)
```spl
index=endpoint (EventCode=4720 OR "NewLocalUser")
| table _time, host, EventCode, Account_Name, SubjectUserName
```

## 6. Detect Suspicious PowerShell Execution (MITRE T1059.001)
```spl
index=endpoint ("ExecutionPolicy Bypass" OR "-NoProfile" OR "bypass" OR "EncodedCommand")
| table _time, host, sourcetype, CommandLine, ParentCommandLine
```
