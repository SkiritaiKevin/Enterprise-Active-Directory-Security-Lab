# Security Hardening Assessment

## Purpose

After the Active Directory environment was fully operational, a structured
security assessment was performed to identify unnecessary risk and improve
the environment's security posture.

The assessment focused on privileged access, authentication policy, host
firewall configuration, SMB security, and general attack-surface reduction.

---

## Assessment Summary

| Security Area | Initial State | Security Consideration | Action | Final State |
|---|---|---|---|---|
| Privileged AD Groups | Default privileged memberships reviewed | Excessive privileged membership could provide broad control over the domain or forest | Reviewed Domain Admins, Enterprise Admins, Schema Admins, and Administrators for unnecessary users | Validated |
| Minimum Password Length | 7 characters | Shorter passwords increase exposure to password guessing and brute-force attacks | Increased minimum password length to 12 characters | Hardened |
| Password Complexity | Enabled | Helps prevent simple and predictable password choices | No additional change required | Enabled |
| Password History | 24 passwords remembered | Helps reduce immediate password reuse | No additional change required | Enabled |
| Account Lockout | Threshold initially 0 | No lockout allows repeated authentication attempts but aggressive lockout policies can also create denial-of-service concerns | Reviewed as a security tradeoff | Reviewed |
| Windows Firewall | Enabled | Disabling host firewall protection unnecessarily increases network exposure | Verified firewall state on SRV-DC01 and CLIENT01 | Enabled |
| SMBv1 | Disabled | SMBv1 is a legacy protocol and creates unnecessary attack surface | No remediation required | Disabled |
| SMBv2/3 | Enabled | Modern SMB functionality is required for departmental file sharing | Retained | Enabled |
| SMB Signing | Enabled and required | Signing provides integrity protection for SMB communication | Verified configuration | Required |
| Windows Auditing | Initially limited | Insufficient telemetry reduces investigative visibility | Added workstation and Domain Controller auditing policies | Enabled |
| PowerShell Logging | Initially limited | Process creation alone may not reveal PowerShell content | Enabled PowerShell Script Block Logging and enhanced process visibility | Enabled |

---

## Privileged Access Review

Highly privileged Active Directory groups were reviewed, including:

- Domain Admins
- Enterprise Admins
- Schema Admins
- Administrators

The review focused on whether each membership was necessary and whether
ordinary departmental users possessed inappropriate administrative access.

Normal HR, Finance, and Sales users were not members of these privileged
groups.

### Security Principles

This review reinforced:

- Least privilege
- Privilege separation
- Administrative account protection
- Reduction of unnecessary privileged access

---

## Authentication Policy Review

The original domain policy used a minimum password length of seven characters.

This was identified as an area for improvement because shorter passwords can
increase exposure to password guessing attacks.

The minimum password length was increased to:

**12 characters**

Other controls reviewed included:

- Password complexity
- Password history
- Minimum password age
- Maximum password age
- Account lockout threshold
- Lockout duration
- Lockout counter reset behavior

The assessment also demonstrated that authentication controls involve
tradeoffs. For example, an extremely aggressive account lockout threshold may
reduce password-guessing opportunities while also making account lockout
abuse easier.

---

## Windows Firewall Review

Windows Firewall was reviewed on both:

- SRV-DC01
- CLIENT01

The review included:

- Domain profile
- Private profile
- Public profile
- Firewall enablement
- Inbound traffic
- Outbound traffic

The firewall remained enabled.

A key lesson from the assessment was that completely disabling Windows
Firewall for troubleshooting can expose services that would otherwise be
restricted.

---

## SMB Security Review

The SMB configuration on SRV-DC01 was evaluated because departmental file
shares depend on SMB.

The final configuration confirmed:

- SMBv1 disabled
- SMBv2 enabled
- SMB signing enabled
- SMB signing required

This allowed the lab to retain required file-sharing functionality while
avoiding the unnecessary use of the legacy SMBv1 protocol.

---

## Security Baseline Thinking

The project introduced the concept of comparing:

Expected Secure Configuration

vs.

Actual Configuration

Differences between the two may represent weaknesses, configuration drift, or
accepted operational requirements.

The assessment also reinforced that hardening should not consist of blindly
enabling every possible security control.

Changes should be evaluated based on:

1. Security benefit
2. Operational impact
3. Potential compatibility issues
4. Rollback considerations
5. Verification after implementation

---

## Validation

Security changes were validated to ensure the environment remained functional.

Final validation included:

- Domain services remained operational
- CLIENT01 remained domain joined
- Domain authentication continued functioning
- Authorized departmental access continued functioning
- Unauthorized departmental access remained denied
- SMB services remained functional
- Security auditing remained operational

---

## Conclusion

The environment progressed from a functional Active Directory implementation
into a hardened and monitored enterprise-style lab.

The assessment demonstrated the difference between simply configuring a
system and evaluating whether that system is operating with an appropriate
security posture.