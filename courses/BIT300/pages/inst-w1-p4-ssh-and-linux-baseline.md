---
template: instructor
title: Instructor Notes - Week 1 | Page 4 - SSH Keys and the Linux Baseline
week: Week 1 - Foundations and Setup
---

## Learning Objectives

- Explain how key-based SSH login proves identity without sending a reusable secret across the network.
- Explain why the private key must stay private and why key file permissions matter.
- Justify disabling password logins on the target, and state the order that avoids a lockout.
- Distinguish an SSH key from the sudo password, and explain what each one protects.
- Identify the mistakes that cause a lockout and the signs that one is about to happen.

## Key Teaching Points

- An SSH key pair has two halves. The private key stays on the control node. The public key goes on the target. Only the holder of the private key can log in.
- The public key is safe to share. Anyone who holds the private key can log in as the matching account, so the private key is the credential.
- Key permissions are part of the security model. SSH refuses to use a private key that other users can read.
- Password logins are guessed by automated tools at scale. Disabling them removes that attack path on the target.
- Test key login in a second session before disabling passwords. Keep the first session and the VM console open.
- Key login does not replace the sudo password. Sudo asks for the account's own password by default, which is a separate check.
- Root should not be used for daily administration. Administrators use their own account and escalate with sudo, which logs each command.
- Ubuntu reads configuration from the main SSH file and from drop-in files. Check the effective setting, not only the file you edited.

## Lecture Content: How Key-Based Login Works

Start with a problem students know: a password is a shared secret. Both the client and the server must know it, and the client sends it across the network. A password can be guessed, reused, or captured, and it works from anywhere once known.

A key pair changes the question. The server holds a public key. The client holds the matching private key. When a student connects, the server sends a challenge that only the private key can answer. The private key never leaves the control node, and the server confirms possession without learning the secret. This is why key login is stronger than password login: there is no guessable value on the server to steal, and a copied public key gives an attacker nothing.

The private key can also be protected with a passphrase. A passphrase protects the key file if the laptop is stolen. It is not the same as the account password, and students often confuse the two. Explain that the passphrase unlocks the key on the control node, while the account password is a separate credential on the target.

Recent OpenSSH releases default to Ed25519 keys, which are short and fast and have no known practical weaknesses at the key sizes used. Hardware security keys with FIDO2 support are a later option.
> **Teaching note:** The most common conceptual error is "the public key is the password, so I need to protect it." It is not secret, and it should not be. Protect the private key, and make sure the public key is in the right place.

## Lecture Content: Key File Permissions

SSH is strict about who can read a private key. On Linux, the private key file should be readable and writable only by its owner. The directory that holds the keys should be restricted the same way. The authorized keys file on the target should also be limited to its owner. If another local user can read the private key, that user can log in as the key's owner.

OpenSSH refuses to use a private key that is too open and prints a warning that the key is unprotected. Windows OpenSSH enforces the same rule. Students who copy a key from a Windows folder into the Linux home directory often get the wrong permissions, because the copy carries the source file's access rules.

Teach permissions as a question of who can read the secret, not as a memorized number. Ask: who else on this machine could read this file? If the answer is anyone, the permission is wrong.

> **Teaching note:** Students who fix a permission warning by making the key fully open "so it works" have learned the wrong lesson. The warning is the security control doing its job. Make them explain the warning in their own words before they change anything.

## Lecture Content: Why Disable Password Logins on the Target

Password logins on an internet-facing or campus-facing SSH server attract constant automated guessing. The attacks do not need to know the user. They try common accounts and common passwords at scale. Disabling password authentication removes the guessing path entirely. A key cannot be guessed in the same way.

The setting belongs in the SSH server configuration on the target. Set it only after key login has been tested and works. Restarting the SSH service applies the change, and a failed restart can leave the server unreachable. The first session stays open while the change is tested from a second session.

Teach the concept of effective configuration. Ubuntu's SSH server reads the main configuration file and the files in its drop-in directory. When the same setting appears more than once, OpenSSH uses the first value it reads. A cloud-init or vendor drop-in that enables passwords can therefore override the edit a student made in the main file. The check is to ask the server for its effective settings, not to trust the file.
> **Teaching note:** Students who edit the main file, restart, and see no change are often hitting a drop-in. Teach them to check the effective value. This is also a good moment to show that a configuration file is not the same as the running configuration.

## Lecture Content: Root, Sudo, and the Baseline Account

The baseline on the target should be one ordinary administrative account with key login. That account escalates to root with sudo when it needs to. The distinction matters for three reasons. Sudo records which account ran each privileged command, so the audit trail names a person. A stolen root login gives full control immediately, while a stolen ordinary account must also pass the sudo check. And the sudo password is a second factor of sorts: it is required even when the SSH key is correct.

The Ubuntu installer places the first account in the group that allows sudo, and that membership is the control. Passwordless sudo removes the second check. Ask students what the sudo prompt protects against. Expected answer: an unattended session, or a key used by someone other than its owner.

Root login over SSH should be disabled or limited to keys, because a direct root login removes the record of who acted.
> **Teaching note:** Students confuse "key login works" with "I am fully logged in as an administrator." The key gets them an ordinary shell. Sudo is the second step. Ask a student to run a command that needs root and explain which check it passed.

## Lecture Content: Common Mistakes and How to Spot a Lockout

The following mistakes account for most SSH lockouts in this lab. Name them in class before the lab, then watch for them during it.

- **Disabling passwords before testing the key.** This is the single most common lockout. The student closes the only working session, and no login path remains.
- **Copying the private key instead of the public key to the target.** The target receives a secret it should never hold, and the login still fails because the wrong half is installed.
- **Wrong account name.** The key is installed for one account, and the student logs in as another. The error message is generic, so the student blames the key.
- **Wrong permissions on the key or the key directory.** Covered above. The warning comes from the client, so students may not connect it to the file.
- **Editing the client configuration instead of the server configuration.** The client settings and the server settings are in different files. The server change is the one that matters on the target.
- **Restarting the service without a test.** A typo in the server configuration can stop the service from starting. Students who restart and close their session have no path back.
- **Address changed after a snapshot restore.** The VM came back with a different address, so the old address fails. This looks like a key problem and is not.
- **Host key warning after a rebuild.** The target's identity changed, and the student deletes the old entry without checking. This is a security signal. Explain it before the student clears it.

**Spotting a lockout before it happens.** Ask three questions before any change to the target. Is there a working key login in the current session? Is there a second session that already works? Does the VirtualBox console for the target work as a recovery path? If any answer is no, stop and fix that first. A snapshot before the change is the other recovery path, and it should exist.

If a student is already locked out, the safe recovery is the VM console or a snapshot restore, not a change made from memory. Do not let a student reset credentials on the target by an improvised route without a snapshot in place.

> **Teaching note:** Make the three questions a checklist students repeat before the password-disabling step. A habit taught early prevents the lockout that costs an hour later.

## Classroom Exercises

**Exercise 1: Permission diagnosis.** Show a listing of a sample private key with group and other read access, next to a sample key with owner-only access. Use generic sample names, not the lab's file. Ask which key is at risk and why. Expected answer: the first key, because other local users can read it.
**Exercise 2: Lockout drill.** Ask students to predict what happens if they disable password logins on a target before testing key login, then to name the recovery path. Expected answer: the change may lock out every remote login, and the recovery is the VirtualBox console or a snapshot taken earlier. Have them write down the three questions from the lockout section.

**Exercise 3: Sudo question.** Ask: "If key login works, why does sudo still ask for a password?" Expected answer: the SSH key proves the login. The sudo password is a separate check for the privileged command.
## Lab Setup and Scaffolding

**Prerequisites:** the two VMs from the Systems Setup lab, a working VM-to-VM network path, and a snapshot before any change to the target. These are the only prerequisites for this page's material.

**Lab scaffolding:**
- Keep one SSH session open on the target from the first key login until the second session has been tested.
- Keep the VirtualBox console of the target available. It is the recovery path that does not depend on SSH.
- On Ubuntu Server, the SSH service name is ssh. Check the service status after each restart, and read the error if it fails to start.
- Ask students to check the effective server settings, not only the file they edited.
- Do not allow students to share private keys with a partner for troubleshooting. A partner who needs your key is a partner who has your access.

The trouble spots from the mistakes section are the main expected failures. Watch the permissions warning first, the key-to-account mismatch second, and the password-disabling order third.

## Dependencies and Interactions

- Ansible (Week 4) reaches its targets over SSH with keys, and its setup lab hardens SSH further. This page supplies the concepts.
- Docker on the target is controlled over SSH from Mint (Week 6). The OpenTofu lab uses the same key access.
- The Jenkins lab (Week 5) and the GitHub Actions lab need deploy credentials. The static key pattern is taught as the older approach, and short-lived credentials are the newer one. Students compare them in the later lab.
- A key compromise in any week spreads to every system the key reaches. This page is where students first learn that a key is a credential.

## Security Considerations

- **Key compromise.** Anyone with the private key and access to the control node can log in as the key's owner. Protect the key with file permissions and a passphrase, and do not copy it to shared storage or a repository.
- **Repositories and screenshots.** Private keys and secrets must never appear in Git, a Canvas submission, or a screenshot. This ties to PLO3 and to the secret-scanning lesson in Week 3.
- **Host key warnings.** A changed host identity can mean a rebuild or an attack. Students should check the reason before accepting the new identity.
- **Sudo and audit.** Sudo logs the account and the command. Passwordless sudo removes that second check. Explain the tradeoff and keep the password requirement unless the lab says otherwise.
- **Root login.** Direct root login over SSH removes the audit trail. Keep it disabled or key-only.
- This page ties to PLO2 for systems administration and PLO3 for credential and access control. Cite program outcomes by number only.

## Modern Context

Key-based SSH is still the standard for remote administration of Linux servers. The changes are in key types and key storage: Ed25519 is the modern default, hardware-backed FIDO2 keys suit high-assurance use, and many organizations issue short-lived SSH certificates so a leaked key expires on its own.

What has not changed is the core model. The private key is the credential, the public key is the lock, permissions protect the secret, and disabling password logins removes a guessing path. Students who understand that model can read any provider's documentation.
## What's Current

- **Ed25519 keys:** the default key type in recent OpenSSH releases, short and fast. The course uses it in the lab.
- **FIDO2 hardware keys in SSH:** supported in current OpenSSH releases. Mention as an option, not a requirement.
- **SSH certificates:** short-lived signed keys used by many organizations. Introduce as a concept in later weeks, not as a Week 1 lab task.
- **Ubuntu 26.04 LTS SSH defaults:** the target release. It reads drop-in configuration files, so check effective settings rather than a single file.

## Reference Links

- https://www.openssh.com/
- https://ubuntu.com/
- https://www.sudo.ws/
- https://git-scm.com/doc
