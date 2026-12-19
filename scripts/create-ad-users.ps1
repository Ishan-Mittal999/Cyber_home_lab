
# Optional PowerShell script to create the IT & HR OUs and demo users on addc01.
# Run as Domain Administrator on Windows Server 2022 after promoting to DC.

Import-Module ActiveDirectory

$DomainDN = (Get-ADDomain).DistinguishedName
$Password = ConvertTo-SecureString "Summer2026!Lab" -AsPlainText -Force

# Create OUs
New-ADOrganizationalUnit -Name "IT" -Path $DomainDN -ErrorAction SilentlyContinue
New-ADOrganizationalUnit -Name "HR" -Path $DomainDN -ErrorAction SilentlyContinue

# Create Jenny Smith (IT)
New-ADUser -Name "Jenny Smith" `
    -GivenName "Jenny" `
    -Surname "Smith" `
    -SamAccountName "jsmith" `
    -UserPrincipalName "jsmith@mydfir.local" `
    -Path "OU=IT,$DomainDN" `
    -AccountPassword $Password `
    -Enabled $true `
    -ChangePasswordAtLogon $false

# Create Terry Smith (HR)
New-ADUser -Name "Terry Smith" `
    -GivenName "Terry" `
    -Surname "Smith" `
    -SamAccountName "tsmith" `
    -UserPrincipalName "tsmith@mydfir.local" `
    -Path "OU=HR,$DomainDN" `
    -AccountPassword $Password `
    -Enabled $true `
    -ChangePasswordAtLogon $false

Write-Host "Created OUs (IT, HR) and users (jsmith, tsmith)." -ForegroundColor Green
