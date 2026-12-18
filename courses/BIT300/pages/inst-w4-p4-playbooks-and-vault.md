---
template: instructor
title: Instructor Notes - Week 4 | Page 4 - Playbooks, Idempotent Tasks, and Ansible Vault
week: Week 4 - Configuration Management
---

## Learning Objectives

- Describe playbook structure: plays, hosts, tasks, modules, and the become setting.
- Classify tasks as idempotent or non-idempotent, and use check mode and change reporting to test a task before it runs.
- Explain how handlers restart or reload a service only when a task has changed something.
- Explain why secrets never belong in a plain playbook, and what Ansible Vault protects and what it does not.
- Describe how playbook work is committed to Git and reviewed before it is accepted.

## Key Teaching Points

- A playbook is a list of plays. Each play names the hosts it targets, and its tasks run in order against those hosts.
- A module declares a state, so a task that calls a module is usually idempotent. A task that calls command or shell is idempotent only if the student adds conditions.
- The become setting elevates privileges for a play or task. It should be explicit, not assumed.
- Check mode and diff output show what would change before a real run. They are a review aid, not a guarantee.
- Handlers run once, at the end of a play, and only when a notifying task reports a change.
- A secret in a plain file is exposed in Git history, in logs, and to anyone who can read the file. Treat any committed secret as already exposed.
- Ansible Vault encrypts files or single values so they can be stored in a repository. It protects data at rest. It does not manage access, rotation, or audit.
- The Vault password is itself a secret. Protecting the encrypted file while leaving the password beside it protects nothing.
- Playbook work is committed to Git and reviewed before it is accepted. The review is where a secret or an unsafe change is caught.

## Lecture Content: Playbook Structure

A playbook is a YAML file whose top level is a list of plays. Each play is a mapping. It names a target group from the inventory with the hosts setting, optionally sets become, and lists its tasks. Each task has a readable name, a module, and the module's arguments. The name is what appears in the output, so a clear name makes a failure easy to find.

Here is a sample play, deliberately unrelated to the lab. It targets a sample group, elevates privileges, and installs one sample package.

```yaml
---
- name: Sample host baseline
  hosts: sample_web
  become: true
  tasks:
    - name: Ensure the sample utility package is present
      ansible.builtin.apt:
        name: tree
        state: present
        update_cache: true
```

Ask students to name the hosts, the tasks, the module, and the argument that declares the state. Then remove become and ask what happens. Expected answer: the package install fails for a non-root account, which is why elevation must be explicit.
## Lecture Content: Idempotent and Non-Idempotent Tasks

An idempotent task brings the system to a declared state and reports no change when the state already matches. Package, file, copy, template, and service modules are built this way. A non-idempotent task runs its action every time. The command and shell modules are the usual cases. A command that appends to a file, creates a user, or restarts a service does so on every run.

Command and shell tasks can be made safer with conditions. A creates argument skips the command when a named file already exists, and changed_when controls whether a read-only check reports a change. These are workarounds. Prefer a module when one exists.

Check mode with diff shows what a run would change without changing anything. Use it as a review step. Then run the playbook twice on a sample host and read the change count on the second run. A second run that reports changes on a task that should be idempotent is the signal to find the non-idempotent step.

> **Teaching note:** Check mode does not prove a playbook is safe. Some tasks report changes only in a real run, and check mode cannot always predict command output. Ask what the second real run is for.

## Lecture Content: Handlers

A handler is a task that runs only when another task reports a change, and it runs once at the end of the play even if several tasks notify it. The common case is a service that must reload after its configuration file changes. The file task notifies the handler. If the file is already correct, nothing is notified and the service is left alone.

This matters for reliability and security. Restarting a service on every run causes avoidable downtime. Failing to reload after a security-relevant change leaves the old setting in effect. Handlers tie the restart to a real change, which is the behavior students should expect from a configuration tool.

Use a sample service name that is not from the lab. Show a file task with a notify line and the handler that restarts the service. Ask students to predict the second run. Expected answer: no notification, no restart.

> **Teaching note:** Students often put a restart as an ordinary task after the file task. That restarts the service on every run. Compare the two runs side by side.

## Lecture Content: Why Secrets Never Go in Plain Playbooks

A password, API key, or private key written into a plain playbook is exposed in several places. It sits in the file. It is stored in Git history, even after a later commit removes it, which is why the Week 3 secret scan and the rule about secret files matter. It may appear in task output unless the task suppresses output. It is copied to every clone of the repository.

Removing the secret in a later commit does not undo the exposure. The secret remains in history and must be treated as compromised. The correct response is rotation: create a new secret, revoke the old one, and rewrite history only if the team's process requires it.

Students also need to know the output side. A task that prints a value shows that value in the run log. Ansible provides a setting that suppresses output for a sensitive task.
> **Teaching note:** Run a short exercise with a sample repository that contains a plain password in an old commit. Ask students to find it in history, then ask how to fix it. The useful answer is rotation first, cleanup second.

## Lecture Content: Ansible Vault Concepts and Limits

Ansible Vault encrypts a file or a single value so it can be stored with the rest of the code. The common commands create an encrypted file, encrypt an existing file, view or edit an encrypted file, and encrypt a single string for a variable file. When a playbook runs, Ansible needs the Vault password, supplied interactively or from a password file. Current releases use AES-256 encryption.

Explain the limits as clearly as the features. Vault protects data at rest in the repository. It does not decide who may run a playbook, does not rotate secrets, and does not record who read a value. During a run, decrypted values exist in memory on the control node and may be sent to the target. Anyone holding the Vault password can decrypt every file it protects, so that password must live outside the repository.

Encrypted files also change code review. A Git diff of an encrypted file shows an opaque block, so a reviewer cannot read the change. Teams handle this by keeping secrets in a separate encrypted file, reviewing plain variable names in an unencrypted file, or using an external secret manager. Students should be able to name these limits.
> **Teaching note:** The most common mistake is to encrypt the file and then commit the Vault password file next to it. Ask what the encryption protects in that case. The answer is nothing, because the key sits beside the lock.

## Lecture Content: Playbook Work in Git and Review

The Playbooks lab asks students to commit their playbooks to the Git repository from Week 3. Treat each commit as the unit of review. A commit should contain one coherent change with a message that says what it does, so a reviewer can read the diff and see what a run will change.

Before committing, students check that no plain secret appears in any file, that the Vault password file is excluded by .gitignore, and that the playbook passes check mode with no changes reported on a second run for idempotent tasks.

In class, read one or two commits together. Ask what the change does, whether each task is idempotent, whether a secret is exposed, and whether become is explicit. Students who review each other's commits catch more problems than an instructor reading every submission alone.

> **Teaching note:** Do not comment on the contents of a student's Vault password. Check the .gitignore and the commit list, and ask the student to show that the password file is excluded.

## Classroom Exercises

**Exercise 1: Run it twice.** Give students a short sample playbook with one command task and one module task. Ask them to run it twice and predict which task reports a change on the second run. Expected answer: the command task reports a change every time and the module task reports none. Draw out which task to rewrite.

**Exercise 2: Find the secret.** Show a sample playbook with a plain password in one task and ask how many places the password now appears. Expected answers include the file, Git history, the run output, and every clone. Then ask what to do first. Expected order: rotate the password, then fix the file and the history.

**Exercise 3: Review a commit.** Show a sample commit that adds a password file to the repository and ask students to list every problem. Expected answers include the plain secret, the missing .gitignore entry, the unclear commit message, and the command task without a condition. Use the list to build the review checklist students apply to their own commits.

## Lab Setup and Scaffolding

**Prerequisites.** Students must have the Ansible Setup lab working, with a successful ad hoc ping from Mint to Ubuntu Server. They need the Git repository from Week 3 and a .gitignore that excludes the Vault password file before the first commit.

**Ansible Playbooks (graded lab, uses Ansible Vault for secrets).** The most common trouble is a Vault password that was lost or stored in the repository. Ask where the password is stored and check the .gitignore together. The second is a task that reports changes on every run; use the second-run exercise and point to the task type rather than naming the fix. The third is a playbook that fails only because become is missing. Ask the student where elevation is set.

**Trouble spots.** Students may paste an example from a chat window that contains a plain secret. Stop them before they commit, and walk through rotation if the secret was already committed. Keep any demonstration on sample values only.
## Dependencies and Interactions

This page depends on the Git workflow from Week 3, including branches, commits, .gitignore, and the secret scan. It depends on the SSH setup from the previous page, because a playbook runs only against hosts the inventory lists and an account the hardening allows. It depends on the YAML rules covered earlier this week, because a playbook with a broken value will not run.

It also prepares later work. The Jenkins and GitHub Actions labs in Week 5 pull code from a repository and need the same discipline about secrets in files. The security week extends the rule to pipeline credentials, which should be scoped and kept out of repository files. The governance work in the final week treats a reviewed commit as evidence that a change was approved.

Idempotency also ties back to the drift lesson on the first page: only an idempotent playbook can be trusted to run on a schedule and correct drift.

## Security Considerations

- **Never store secrets in a plain playbook or variable file.** Once committed, a secret must be treated as exposed, even after it is removed.
- **Rotate before cleanup.** Revoke and replace a committed secret first. Rewriting history alone does not restore security, because clones and forks may already hold the old value.
- **Protect the Vault password.** Keep it outside the repository, with restrictive permissions on the control node.
- **Suppress output for sensitive tasks.** A value printed in a run log is stored where others can read it.
- **Explicit become is a control.** Elevation should be visible in the playbook so a reviewer can see which tasks run as root.
- **Vault is not access control.** Anyone with the password can decrypt the values. Limit who holds it, and note that Vault does not record who read a value.
- **Review every change before it runs.** Playbooks change real machines. Check mode and a reviewed commit catch a bad change before it reaches a host.

## Modern Context

Playbooks remain a common way to configure existing servers. Teams increasingly use an external secret manager, fetched at run time, instead of encrypting values into the repository. Vault remains a legitimate option for small teams and for learning the concept.

Review of configuration code is also now expected, with linters and check mode run before a change merges. Keep the lesson about reasons: a secret that reaches history is exposed, and a change that reaches a host without review is unapproved.

## What's Current

- **Ansible Vault:** Encrypts files and values for storage in a repository, with the limits described above.
- **External secret managers:** Widely used to supply secrets at run time, keeping them out of repositories.
- **Secret scanning in repositories:** Commit-time and history scanning catches many committed secrets, but it does not replace rotation after an exposure.
- **Check mode and diff review:** Standard practice for previewing configuration changes before they run.
- **Playbook review in pull requests:** Configuration code is reviewed like application code before it merges.
## Reference Links

- [Ansible documentation](https://docs.ansible.com/)
- [Git documentation](https://git-scm.com/doc)
- [OpenSSH project](https://www.openssh.com/)
- [YAML specification home](https://yaml.org/)
