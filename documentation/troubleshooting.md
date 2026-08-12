# Troubleshooting and Lessons Learned

## Overview

Building the Active Directory environment involved several configuration and troubleshooting challenges.

Rather than assuming that a configuration was correct because a GUI accepted a change or a command completed successfully, the project emphasized validating the actual system state and identifying the underlying cause when expected behavior did not occur.

---

## Issue 1 — CLIENT01 Could Not Properly Discover the Domain

### Problem

After configuring the Windows 11 workstation, `CLIENT01` could communicate with the Domain Controller by IP address, but Active Directory domain resolution and service discovery did not initially work correctly.

The workstation was using the local network router as its DNS server rather than the Domain Controller.

### Why It Happened

Active Directory relies heavily on DNS.

Domain clients use DNS not only to resolve ordinary hostnames but also to locate services such as Domain Controllers through Active Directory DNS records.

Because `CLIENT01` was querying the home router instead of the Active Directory DNS server, it could not properly discover `kevinlab.local` services.

### Resolution

`CLIENT01` was configured to use `SRV-DC01` as its preferred DNS server.

DNS information was then refreshed and domain resolution was retested.

Validation included:

* Resolving `kevinlab.local`
* Locating Active Directory service records
* Discovering the Domain Controller
* Successfully joining the workstation to the domain

### Lesson Learned

Successful network connectivity does not automatically mean Active Directory connectivity is correctly configured.

A workstation may be able to ping a server while still failing Active Directory discovery if DNS is incorrect.

---

## Issue 2 — Group Membership Did Not Persist as Expected

### Problem

During the initial Active Directory identity configuration, group membership configured through the graphical interface did not appear to persist as expected.

This created uncertainty about whether the user had actually been added to the intended security group.

### Resolution

PowerShell was used to explicitly configure and verify group membership.

The environment was then checked to confirm that the expected user-to-group relationship actually existed.

### Lesson Learned

Never assume a configuration succeeded solely because the graphical interface accepted the change.

System state should be independently verified.

This became an important principle throughout the rest of the project:

> Configure, verify, test.

---

## Issue 3 — Default Logging Did Not Provide Enough Security Visibility

### Problem

The default Windows logging configuration did not provide all of the telemetry required for the security investigations performed later in the project.

For example, additional configuration was required to obtain visibility into:

* Successful and failed authentication
* Process creation
* Process command lines
* Active Directory account changes
* Security group membership changes
* PowerShell script content

### Resolution

Security-focused Group Policy Objects were created for the workstation and Domain Controller environments.

Additional auditing and logging capabilities were enabled, including:

* Logon auditing
* Process creation auditing
* User Account Management auditing
* Security Group Management auditing
* Process command-line inclusion
* PowerShell Script Block Logging

The resulting telemetry was validated by intentionally generating known activity and confirming that the corresponding events were recorded.

### Lesson Learned

Security visibility must be deliberately designed.

A system may generate logs by default, but those logs do not necessarily provide enough detail to answer security investigation questions.

---

## Issue 4 — Understanding Where Evidence Should Exist

### Problem

During authentication and identity investigations, it became clear that `CLIENT01` and `SRV-DC01` did not always record identical events.

Initially, it would be easy to assume that all domain-related activity should appear in the same place.

### Resolution

The different roles of each machine were considered.

`CLIENT01` records activity occurring on the workstation, while `SRV-DC01` records activity associated with the Domain Controller and Active Directory services.

Evidence was therefore interpreted based on:

* Where an action occurred
* Which system processed the action
* Which audit policy was enabled
* Which Windows log contained the relevant telemetry

### Lesson Learned

Security investigations require understanding the architecture behind the logs.

An Event ID alone is not enough. The analyst must also understand:

* Which machine produced the event
* Why that machine produced it
* What role the machine plays in the environment

---

## Overall Lessons Learned

The project reinforced several broader troubleshooting principles:

1. **Verify system state instead of assuming success.**
2. **Understand the underlying technology before troubleshooting symptoms.**
3. **DNS is critical to Active Directory.**
4. **Authentication and authorization are separate problems.**
5. **Logs must be interpreted in the context of the system that generated them.**
6. **PowerShell is useful not only for administration but also for verification and repeatable analysis.**
7. **Security controls should be tested after implementation.**
8. **Hardening should preserve legitimate business functionality.**
9. **A working system is not automatically a secure system.**
10. **Troubleshooting is part of the project, not evidence that the project failed.**

## Conclusion

The troubleshooting process was one of the most valuable parts of the lab because it required moving beyond step-by-step configuration and understanding why the environment behaved the way it did.

The final result was not simply a working Active Directory environment, but an environment whose configuration, access controls, logging, and security posture had been repeatedly validated.
