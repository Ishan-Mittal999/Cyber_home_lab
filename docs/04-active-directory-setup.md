
# Phase 4: Active Directory Deployment

## Objective
Install Active Directory Domain Services (AD DS), promote `addc01` to a Domain Controller, create Organizational Units and users, and join `TARGET-PC` to the domain.

## 1. Set Static IP on `addc01`
- IP Address: `192.168.10.7`
- Subnet Mask: `255.255.255.0`
- Default Gateway: `192.168.10.1`
- DNS Server: `8.8.8.8` (verify connectivity by pinging `google.com` and `192.168.10.10`).

## 2. Install AD DS & Promote to Domain Controller
1. Open **Server Manager → Manage → Add Roles and Features**.
2. Select **Role-based or feature-based installation** → check **Active Directory Domain Services** → **Add Features** → install.
3. Click the notification flag → **Promote this server to a domain controller**.
4. Choose **Add a new forest** → Root domain name: `mydfir.local`.
5. Set a DSRM password and proceed through defaults.
   - Note the `NTDS.dit` database path (`C:\Windows\NTDS`)—this file stores all AD objects and password hashes, making it a prime attacker target.
6. Click **Install** and allow the server to reboot.

## 3. Create OUs & Domain Users
Open **Server Manager → Tools → Active Directory Users and Computers**:
- Create OU **`IT`** → create user **Jenny Smith** (`jsmith`).
- Create OU **`HR`** → create user **Terry Smith** (`tsmith`).
- *(Lab convenience: uncheck "User must change password at next logon".)*
- Optional automation: run [`scripts/create-ad-users.ps1`](../scripts/create-ad-users.ps1) as Administrator.

## 4. Join `TARGET-PC` to `mydfir.local`
1. Update `TARGET-PC`'s IPv4 DNS server to point to the Domain Controller: **`192.168.10.7`**.
2. Open **System Properties → Computer Name → Change → Domain** → enter `mydfir.local`.
3. Authenticate with the domain `Administrator` account.
4. Reboot `TARGET-PC` and log in as **`MYDFIR\jsmith`**.

## 5. Take Clean Snapshots
In VirtualBox Manager, take a snapshot of all four VMs (**Machine → Take Snapshot**) so you can always revert after running attacks or breaking configurations.
