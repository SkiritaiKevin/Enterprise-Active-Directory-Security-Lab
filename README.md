# Enterprise-Active-Directory-Security-Lab
Enterprise Windows Active Directory lab covering AD DS, DNS, Group Policy, AGDLP access control, SMB/NTFS permissions, Windows security auditing, PowerShell telemetry, and security hardening.
# Enterprise Active Directory Security Lab

## Overview

This project documents the design, deployment, security configuration, monitoring, validation, and hardening of a small enterprise-style Microsoft Active Directory environment.

The lab was built in VMware using a Windows Server 2022 Domain Controller and a Windows 11 domain-joined workstation. The project progressed from basic infrastructure and identity administration into access control, centralized policy, Windows security auditing, PowerShell telemetry, security investigation, and system hardening.

The goal was not only to build a functional Active Directory environment, but to understand how enterprise identity, authentication, authorization, Windows security controls, and security telemetry interact in a real domain environment.

---

## Architecture

![Active Directory Lab Architecture](diagrams/ad-lab-architecture.png)

### Environment

**Domain**

* `kevinlab.local`

**Domain Controller**

* `SRV-DC01`
* Windows Server 2022
* Active Directory Domain Services
* DNS
* Group Policy
* SMB / File Services
* Windows Security Auditing

**Client**

* `CLIENT01`
* Windows 11
* Domain joined
* Managed through Group Policy
* Windows Security and PowerShell logging enabled

---

## Project Objectives

The project was designed to develop practical experience with:

* Active Directory Domain Services
* Enterprise DNS
* Domain Controller discovery
* Domain authentication
* Kerberos
* Organizational Units
* Users and security groups
* AGDLP authorization design
* NTFS permissions
* SMB share permissions
* Group Policy
* Windows security auditing
* Authentication investigation
* Active Directory identity-change monitoring
* Process creation telemetry
* PowerShell Script Block Logging
* Windows Firewall
* SMB security
* Privileged-access review
* Security hardening
* Security baselines
* Least privilege
* Configuration validation

---

## Active Directory Design

The Active Directory environment was organized into dedicated Organizational Units rather than placing all objects into default containers.

The environment included separate structures for:

* Users
* Computers
* Groups
* Servers
* Disabled objects

Departmental organization was created for:

* IT
* HR
* Finance
* Sales

Example test identities included:

* Kevin Admin — `kadmin`
* Alice HR — `ahr`
* Frank Finance — `ffinance`
* Sam Sales — `ssales`

This provided a realistic structure for testing enterprise authentication, authorization, Group Policy, and departmental access controls.

![Active Directory OU Structure](evidence/identity/03-active-directory-ou-structure.png)

---

## Identity and Access Management

Access to departmental resources was designed using the **AGDLP model**:

```text
Account
   ↓
Global Group
   ↓
Domain Local Group
   ↓
Permission
```

Example:

```text
Alice HR
   ↓
GG_HR_Users
   ↓
DL_HR_Share_Modify
   ↓
HR Share
```

This design avoids assigning resource permissions directly to individual users.

Instead, users are grouped according to organizational role, and those groups are mapped to resource-specific permission groups.

This provides a more scalable and manageable authorization structure.

![AGDLP Group Membership](evidence/identity/04-agdlp-group-membership.png)

---

## SMB and NTFS Authorization

Department resources were made available through SMB shares hosted on `SRV-DC01`.

Examples included:

* `\\SRV-DC01\HR`
* `\\SRV-DC01\Finance`
* `\\SRV-DC01\Sales`
* `\\SRV-DC01\IT`

Two permission layers were considered:

### SMB Share Permissions

Control access to a resource when it is accessed across the network.

### NTFS Permissions

Control access to the underlying Windows files and folders.

Effective network access depends on both permission layers.

---

## Authorization Validation

Access controls were validated using users from different departments.

Example tests:

| User          | Resource | Expected Result |
| ------------- | -------- | --------------- |
| Alice HR      | HR       | Allowed         |
| Alice HR      | Finance  | Denied          |
| Frank Finance | Finance  | Allowed         |
| Frank Finance | HR       | Denied          |

This demonstrated the difference between **authentication** and **authorization**.

A user may successfully authenticate to the domain while still being denied access to resources they are not authorized to use.

### Authorized Access

![Alice HR Authorized Access](evidence/permissions/05-hr-authorized-access.png)

### Unauthorized Access

![Alice Finance Access Denied](evidence/permissions/06-finance-access-denied.png)

---

## Windows 11 Domain Client

`CLIENT01` was configured as an enterprise workstation.

The client was configured to use the Domain Controller's DNS service so that Active Directory services and Domain Controller records could be discovered correctly.

Domain membership was validated after joining the workstation to `kevinlab.local`.

![CLIENT01 Domain Membership](evidence/domain/02-client-domain-membership.png)

The lab also validated:

* DNS resolution
* Active Directory SRV record discovery
* Domain Controller discovery
* Domain membership
* Computer secure channel
* Domain authentication
* Kerberos ticket activity
* Group Policy application

---

## Group Policy

Security configuration was centrally managed using Group Policy.

Separate policies were used for workstation and Domain Controller security requirements.

### Workstation Security Auditing

`GPO-Workstation-Security-Auditing`

Applied to the workstation environment and used to configure security telemetry such as:

* Process creation auditing
* Logon auditing
* Process command-line visibility
* PowerShell Script Block Logging

### Domain Controller Security Auditing

`GPO-DomainController-Security-Auditing`

Applied to Domain Controllers and used to audit Active Directory identity activity such as:

* User account management
* Security group management

Separating workstation and Domain Controller policies provided cleaner targeting of security controls.

---

## Windows Security Monitoring

The lab was expanded from configuration into security visibility and investigation.

Several Windows event types were generated and analyzed.

### Authentication

* **4624** — Successful logon
* **4625** — Failed logon

Controlled authentication activity was generated using a domain user and analyzed through Windows Security logs.

The investigation considered information such as:

* Account
* Domain
* Logon type
* Failure reason
* Workstation
* Timestamp

![Failed Authentication Event](evidence/auditing/07-failed-authentication-event.png)

---

## Active Directory Identity Change Monitoring

Domain Controller auditing was configured to detect changes to Active Directory identities and security-group membership.

A temporary account was created and used to generate a controlled account lifecycle.

The resulting events included:

* **4720** — User account created
* **4728** — Member added to a security-enabled Global Group
* **4729** — Member removed from a security-enabled Global Group
* **4726** — User account deleted

The investigation also introduced the distinction between:

**Actor / Subject**

The identity performing an action.

**Target / Member**

The identity or object affected by the action.

![Security Group Membership Audit](evidence/auditing/08-group-membership-audit.png)

---

## Process and PowerShell Visibility

Windows process creation auditing was configured using Event ID:

* **4688** — A new process was created

The lab was then expanded to include greater PowerShell visibility.

PowerShell Script Block Logging provided additional information about PowerShell content using:

* **4104** — PowerShell Script Block Logging

This demonstrated the difference between knowing that:

```text
powershell.exe started
```

and being able to analyze:

```text
what PowerShell actually processed
```

![PowerShell Script Block Logging](evidence/auditing/09-powershell-script-block-logging.png)

Windows events were inspected through both Event Viewer and PowerShell using `Get-WinEvent`.

---

## Security Hardening Assessment

After building monitoring capability, the environment was evaluated from a preventive security perspective.

The assessment considered:

* Privileged Active Directory groups
* Password policy
* Account lockout configuration
* Windows Firewall
* SMB protocol configuration
* SMB signing
* Least privilege
* Attack surface
* Configuration drift

The purpose was to move beyond:

> Can the environment function?

toward:

> Is the environment configured securely?

---

## Privileged Access

Highly privileged Active Directory groups were reviewed, including:

* Domain Admins
* Enterprise Admins
* Schema Admins
* Administrators

Membership was evaluated to ensure normal HR, Finance, and Sales users did not receive unnecessary administrative privileges.

This reinforced the principles of:

* Least privilege
* Privilege separation
* Administrative account protection

---

## Password Policy

The initial domain password policy used a minimum password length of seven characters.

This was identified as a security weakness during the hardening assessment.

The minimum password requirement was increased to:

```text
12 characters
```

Other password-policy controls were also reviewed, including:

* Password complexity
* Password history
* Password age
* Account lockout behavior

![Domain Password Policy](evidence/hardening/11-domain-password-policy.png)

---

## Windows Firewall

Windows Firewall configuration was reviewed on both:

* `SRV-DC01`
* `CLIENT01`

The assessment included:

* Domain profile
* Private profile
* Public profile
* Firewall status
* Inbound rules
* Outbound rules

The exercise reinforced why disabling the host firewall entirely is generally a poor troubleshooting practice because doing so increases unnecessary network exposure.

---

## SMB Security

Because the environment uses SMB for departmental file sharing, the protocol itself was also reviewed.

The final configuration confirmed:

* SMBv1 disabled
* SMBv2 enabled
* SMB signing enabled
* SMB signing required

SMB signing helps protect the integrity of SMB communication and provides protection against tampering and certain man-in-the-middle scenarios.

![SMB Security Configuration](evidence/hardening/10-smb-security-configuration.png)

---

## Security Concepts Demonstrated

This project provided practical experience with:

* Authentication
* Authorization
* Role-based access control
* Least privilege
* Privilege separation
* Defense in depth
* Centralized identity
* Centralized policy
* Security auditing
* Attack-surface reduction
* Security baselines
* Configuration drift
* Security telemetry
* Change validation

---

## Troubleshooting and Lessons Learned

### Active Directory DNS

`CLIENT01` initially used the local network router for DNS.

This prevented proper Active Directory domain and service discovery.

The client was reconfigured to use `SRV-DC01` as its DNS server, after which domain resolution and Active Directory service discovery were successfully validated.

**Lesson learned:** Active Directory is heavily dependent on correctly configured DNS.

---

### Group Membership

A group-membership change performed through the graphical interface did not appear to persist as expected.

PowerShell was used to explicitly modify and verify the group membership.

**Lesson learned:** Never assume configuration succeeded simply because the interface accepted the change. Verify the actual system state.

---

### Security Telemetry

Default logging did not provide every level of security visibility needed for the project.

Additional audit policies were required for authentication activity, process command lines, Active Directory changes, and PowerShell content.

**Lesson learned:** Security visibility must be intentionally designed and configured.

---

## Evidence

The repository contains curated evidence rather than screenshots of every configuration step.

Evidence is organized into:

```text
evidence/
├── domain/
├── identity/
├── permissions/
├── auditing/
└── hardening/
```

The evidence demonstrates major project outcomes such as:

* Working Active Directory domain
* Domain-joined workstation
* Organized identity structure
* AGDLP authorization
* Allowed and denied resource access
* Authentication auditing
* Identity-change auditing
* PowerShell telemetry
* SMB hardening
* Password-policy hardening

---

## Key Takeaways

The biggest lesson from this project was that Active Directory security is not one individual technology.

It connects:

```text
Identity
   ↓
Authentication
   ↓
Authorization
   ↓
Resources
   ↓
Policy
   ↓
Telemetry
   ↓
Investigation
   ↓
Hardening
```

Building the environment first made it possible to understand how later offensive and defensive security activities relate to the underlying enterprise infrastructure.

The project also reinforced the importance of validating security controls rather than assuming configuration changes worked as intended.

---

## Future Expansion

This environment will remain available as a cybersecurity range for future projects.

Planned future work may include:

* Sysmon
* SIEM integration
* Centralized log collection
* Detection engineering
* Active Directory attack simulation
* Kerberos security testing
* Password spraying in a controlled environment
* Kerberoasting
* BloodHound analysis
* Vulnerability assessment
* Penetration testing
* Incident response
* Purple-team exercises

These will be treated as separate security projects rather than extensions required for completion of this foundational Active Directory project.

---

## Project Status

**Completed — August 2026**

This project represents the first completed portfolio project in a broader cybersecurity professional development roadmap.
