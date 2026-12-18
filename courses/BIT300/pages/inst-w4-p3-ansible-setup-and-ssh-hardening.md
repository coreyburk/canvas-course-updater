---
template: instructor
title: Instructor Notes - Week 4 | Page 3 - Ansible Setup and SSH Hardening
week: Week 4 - Configuration Management
---

## Learning Objectives

- Describe the control node and managed node roles, and say which machine in the course plays each role.
- Explain what an inventory file and ansible.cfg each control, and read a small sample of each.
- Interpret an ad hoc ping and state what a successful result proves and does not prove.
- Explain why key-based access is used for Ansible and how the key pair is split between the two machines.
- Justify each SSH hardening setting the Ansible Setup lab requires, and troubleshoot a failed login without being handed the lab's answers.

## Key Teaching Points

- Ansible runs on a control node and changes managed nodes over SSH. The managed node needs SSH and Python, and no Ansible daemon.
- In this course, Linux Mint is the control node and the Ubuntu Server VM is the managed node. Keep those roles fixed in every explanation.
- The inventory lists the hosts Ansible may act on. A host missing from the inventory is invisible to Ansible, even if it is reachable.
- The configuration file sets project defaults, such as where the inventory lives and which user connects.
- An ad hoc ping proves that SSH, the account, the key, and Python on the target work together. It does not prove that any playbook is correct.
- Key-based access puts the private key on the control node and the public key on the managed node. The private key never leaves the control node.
- The lab removes password logins only after key login works, so the sequence matters.
- Every hardening change can lock out the account that made it. Keep a working session open and take a snapshot first.
- Troubleshoot in layers: network, address, SSH service, key and permissions, account, then the target's Python.

## Lecture Content: Control Node and Managed Node

Ansible is agentless. The control node holds the playbooks, the inventory, and the configuration. To run a task, it connects to each managed node over SSH, copies a small module to a temporary location, runs it, collects the result, and removes the temporary files. The managed node needs SSH and a Python interpreter. Nothing else is installed for Ansible itself.

This model explains most early questions. If the control node cannot reach the managed node, nothing else matters. If the node is reachable but Python is missing or the account cannot run privileged commands, the modules fail even though the login worked. Teach the layers in that order, because it is also the troubleshooting order.

Stress the direction of trust. The control node holds a key that opens every managed node in the inventory. That makes the control node the high-value target, and students should protect the Mint machine accordingly.

> **Teaching note:** Ask what the Ubuntu machine would need to run Ansible tasks against itself. The usual answer is "nothing new", which is the point of the agentless model. Then ask what happens if the Mint machine is compromised. The answer is every host in the inventory.

## Lecture Content: Inventory and ansible.cfg

The inventory names the hosts and optionally groups them. A small INI-style sample uses placeholder names and a documentation address range: a group, one host with its address, and the account Ansible should use. Show the sample and ask students to predict which host a command will contact. Most errors come from a name, address, or account that does not match between the inventory and the machine.

The ansible.cfg file sets project defaults, such as the inventory path and the remote user. Ansible looks for this file in a set order of locations, and a file in an unexpected place is ignored without warning.
Be explicit about host key checking. Like SSH itself, Ansible verifies that the host presents the key it expects. Turning that check off is a shortcut that removes a protection, and students should not copy that setting from forum answers. The correct fix for a changed host key is in the troubleshooting section below.

> **Teaching note:** Have students run the inventory listing command on the sample file before they use the real one. Reading the output for a sample is the fastest way to show what Ansible thinks the hosts are.

## Lecture Content: Ad Hoc Ping and Key-Based Access

An ad hoc command runs one module against a host or group from the command line, without a playbook. The ping module is the standard first test. A success is a useful milestone, but it is narrow. It says nothing about sudo rights, package state, or the correctness of any future playbook.

Key-based access works like this. On the control node, the student generates a key pair. The private key stays in the control node's SSH directory, protected by file permissions. The public key is copied to the managed node's account, where the SSH server checks each login attempt against it. Walk through the two file locations on screen and name each file separately so students do not copy the wrong one.

Ask what a passphrase adds. Expected answer: if the private key file is stolen, the thief still needs the passphrase, at the cost of typing it or caching it.

> **Teaching note:** Students often copy the private key by mistake. Have them read the first line of each file aloud. A public key starts with the key type; a private key has a header that marks it as private. Do not let anyone paste private key contents into a shared channel.

## Lecture Content: SSH Hardening, Setting by Setting

The Ansible Setup lab requires SSH hardening on the Ubuntu Server target. Explain each setting as a control with a reason. The lab specifies the values; these notes explain what each one protects against.

- **Password authentication off.** Removes the ability to guess the account password over the network. This is the setting linked to this week's attendance question.
- **Public key authentication on.** Confirms the key path is enabled, so turning off passwords does not turn off every login method.
- **Root login off.** Blocks direct remote login as root. Administrators use a named account and elevate with sudo, which leaves an audit trail.
- **Allow list for users.** Limits which accounts may log in over SSH at all.
- **Limit on authentication attempts.** Caps how many attempts one connection can make before it is dropped.
- **Forwarding off where not needed.** A server without a desktop has no use for graphical forwarding, and an attacker could abuse it.

Teach the process as well. Validate the configuration before reloading the SSH service, so a typo does not stop the service. Keep the original session open until a new session works. Check the SSH drop-in directory as well, because on Ubuntu a file there can override a setting in the main configuration file. A student who edits the main file and sees no change may be fighting a drop-in.
> **Teaching note:** Ask what the snapshot is for before hardening starts. Expected answer: recovery from a lockout. The snapshot step in the lab is not optional.

## Lecture Content: Troubleshooting Without Giving Answers

Teach a troubleshooting order rather than a list of fixes. Ask whether the managed node is reachable at the address in the inventory. Then check the SSH service and the connection. Then check the key: is the public key in the right account, and are the permissions on the SSH directory and key files correct? Then check the account and sudo rights. Last, check Python on the target.

Common failures and the questions that lead to the fix:

- **Permission denied for publickey.** Ask which account Ansible used, whether the public key is in that account, and whether the file permissions are too open.
- **Unreachable or timeout.** Ask whether the address changed, whether the VM moved to a different network mode, and whether a firewall or NAT rule is involved.
- **Host key verification failed.** Usually the managed node was rebuilt or restored from a snapshot and presents a different key. Ask the student to explain why the key changed before removing anything. Deliberately removing the stale entry is the fix. Turning off checking is the wrong fix.
- **A sudo password is required.** Ask what privilege escalation this task needs and how the password is supplied. Do not teach students to grant broad passwordless sudo to clear the error. Explain the trade-off.
- **Module failures on a reachable host.** Ask whether Python exists on the target at the path the tool expects.
- **Ansible command not found after install.** Ask how it was installed and where the executable lives.
> **Teaching note:** When a student asks for the answer, ask which layer they have checked. The layer model keeps help focused on diagnosis. Never edit a student's configuration file for them.

## Classroom Exercises

**Exercise 1: What does a successful ping prove?** Ask the class to list what a successful ping proves and what it does not. Expected answer: SSH connectivity, the account, the key, and Python on the target work. It does not prove sudo rights, package state, or that a playbook will succeed. Use the list to motivate the playbook checks on the next page.

**Exercise 2: What does each setting stop?** Put the hardening setting names on the board and ask students to pair each with the attack or habit it prevents. Expected answers: password guessing, use of the root account, unrestricted accounts, repeated guessing in one connection, and unneeded server features. Open with the attendance question on password authentication.

**Exercise 3: The lockout scenario.** Describe a student who turned off password login before testing the key and lost access. Ask what should have happened first and how to recover. Expected answer: test key login in a second session, keep the first session open, and use the snapshot if needed. The safe order of operations is part of the control.

## Lab Setup and Scaffolding

**Prerequisites.** The Week 1 Systems Setup must be complete. Key-based login from Mint to Ubuntu was introduced in Week 1, so Ansible Setup extends work students already did. Take and name a snapshot of the Ubuntu VM before any hardening step.

**Ansible Setup (graded lab, includes SSH hardening and a YAML quiz section).** This lab has the most trouble spots in the week, and a few lockouts should be expected. Make recovery from a snapshot routine, not a failure. The YAML quiz section depends on the YAML rules covered earlier this week. The ad hoc ping is the milestone that shows setup is working; students should reach it before changing hardening settings, and re-test after each change.

**Network.** If bridged networking is blocked on campus Wi-Fi, the NAT Network fallback applies, and the inventory address must match it.
## Dependencies and Interactions

This page depends on the SSH keys and snapshots from Week 1 and on the VM roles set up in the course's first week: Mint as control node and Ubuntu Server as managed node. It depends on the YAML habits covered earlier this week, because the inventory and configuration files are text that a student must read correctly.

It feeds the playbook work on the next page. A playbook runs only against hosts the inventory lists and an account the SSH setup allows, so problems here appear as playbook failures later. Resolve them here.

SSH hardening also prepares later security work. Key-based access, least privilege, and audit trails return in the pipeline security week, where credentials are scoped and short-lived. Removing a password and testing the key first is the same habit a team uses when rotating a credential.

## Security Considerations

- **Key-based access is the primary control here.** Passwords for the Ansible account are guessable over a network. Keys, with the private key protected by permissions and a passphrase, are the standard replacement.
- **Protect the private key on the control node.** Anyone who copies it can reach every host it opens. Keep it out of the repository, shared folders, and screenshots.
- **Do not disable host key checking.** Turning off verification to get past an error removes protection against a machine impersonating the target.
- **Least privilege for the Ansible account.** Broad passwordless sudo makes the account a full administrative key. Students will be tempted to grant it, so discuss the trade-off openly.
- **Lockout is an availability failure.** A hardening change that locks out the only administrator harms availability as much as an attack would. Test in a second session before closing the first.
- **Named accounts create an audit trail.** Disabling root login means each change can be tied to a person, which matters for the governance work later in the course.

## Modern Context

Key-based SSH with password authentication disabled is the long-standing baseline for server administration. What has changed is the recommended key type. Ed25519 keys are now the common choice for new keys, and RSA keys of adequate length remain acceptable. Agentless configuration over SSH remains common for existing servers, while many newer environments replace direct SSH with image rebuilds or managed access services. SSH key hygiene still matters in those environments, because the managed layer depends on keys and credentials too.

## What's Current

- **Ed25519 SSH keys:** Widely recommended for new keys, with RSA at adequate length still accepted.
- **Password authentication off:** Standard hardening baseline for server SSH access.
- **Ubuntu Server 24.04 LTS:** The course target for managed-node work.
- **Agentless configuration management:** Still the common way to manage existing fleets over SSH, alongside image-based approaches.
- **Managed access services:** Some teams replace direct SSH with managed access, but the underlying keys and credentials still need the same protection.
## Reference Links

- [Ansible documentation](https://docs.ansible.com/)
- [OpenSSH project](https://www.openssh.com/)
- [Ubuntu documentation](https://help.ubuntu.com/)
- [Git documentation](https://git-scm.com/doc)
