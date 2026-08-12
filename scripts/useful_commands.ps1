# Domain information
Get-ADDomain

# Verify a domain-joined workstation
Get-CimInstance Win32_ComputerSystem |
    Select-Object Name, Domain, PartOfDomain

# Verify the computer secure channel
Test-ComputerSecureChannel -Verbose

# Review Active Directory group membership
Get-ADGroupMember GG_HR_Users
Get-ADGroupMember DL_HR_Share_Modify

# Review SMB server security
Get-SmbServerConfiguration |
    Select-Object EnableSMB1Protocol,
                  EnableSMB2Protocol,
                  EnableSecuritySignature,
                  RequireSecuritySignature

# Review the domain password policy
Get-ADDefaultDomainPasswordPolicy

# Query authentication events
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    ID      = 4624,4625
} -MaxEvents 10

# Query AD identity-change events
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    ID      = 4720,4726,4728,4729
} -MaxEvents 30