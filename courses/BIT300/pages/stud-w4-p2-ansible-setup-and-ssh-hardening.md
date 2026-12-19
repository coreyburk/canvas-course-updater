---
template: page-f2
title: Week 4 | Page 2 - Ansible Setup and SSH Hardening
week: Week 4 - Configuration Management
---

## Learning Objectives

- Describe the roles of the control node and the managed nodes in an Ansible setup, and explain why Ansible needs no agent on the managed nodes.
- Write an inventory file with groups and host entries, and an ansible.cfg file that sets defaults for a project.
- Run ad hoc commands with the ping, command, and package modules, and read the output that each one returns.
- Create an Ed25519 key pair for automation and set up key-based access from a control node to a managed node.
- Harden an OpenSSH server by disabling password and root logins, test the configuration before reloading it, and keep a recovery path open while you make the change.

## Why This Matters

Configuration management starts with a control node that reaches each managed node over a secure connection and runs the same steps on every host. Before you can write a playbook, the control node must know which hosts exist, must be able to log in to them without a person typing a password, and must be configured so that its commands behave the same way each time. Ansible is the tool this course uses for that work, and Lab 4.3: Ansible Setup asks you to build that foundation on your own virtual machines.

The same connection is also the most valuable target on a server. A password that can be guessed, a root login that is open to the network, or a key that is copied to the wrong place gives an attacker a direct path to administrative control. Hardening the SSH service is therefore part of the setup work, not a separate task. The security decisions you make in this page determine who can run automation, and they are the first control in the PLO3 security thread that runs through the course.

The examples use made-up hosts named `example-app-01` and `example-app-02` at addresses in 192.0.2.0/24, a range reserved for documentation. Substitute your own lab addresses when you work in your VMs.

## Control Node and Managed Nodes

### Roles

An Ansible setup has two kinds of machine. The **control node** is the machine where you install Ansible and where you type commands or run playbooks. The **managed nodes** are the machines that Ansible configures. In this course, the Linux Mint workstation acts as the control node, and the Ubuntu Server virtual machines act as managed nodes.

Ansible connects to each managed node over SSH by default. It copies a small Python program to the managed node, runs it, and removes it when the task finishes. Because the work happens over SSH, you do not install a long-running agent on each managed node. This is one reason Ansible is simple to start with. The control node holds keys to every managed node, so it needs the strongest protection in the setup.

### What each side needs

The managed node needs three things: an SSH server, a login account that the control node can use, and Python 3, which the Ansible modules require. Ubuntu Server includes Python 3 in a default install. The control node needs the Ansible program, the inventory and configuration files, and the private key that matches the public key stored on each managed node.

Run Ansible as your normal user on the control node. Tasks that need administrator rights use the `become` keyword, covered in the playbook material.

## Inventory Files

An inventory is the list of hosts Ansible may manage, organized into groups. Ansible reads the inventory to decide where each task runs. The default inventory location is `/etc/ansible/hosts`, but most projects keep an inventory file in the project folder and pass it on the command line with `-i`.

An INI-style inventory is the simplest form:

```ini
[web]
example-app-01 ansible_host=192.0.2.20
example-app-02 ansible_host=192.0.2.21

[web:vars]
ansible_user=automation
```

The name in brackets is a group. The first column on each host line is the name that Ansible uses for the host, and `ansible_host` gives the address it connects to. The `[web:vars]` section sets a variable for every host in the group, here the login name that Ansible uses over SSH. A host can belong to more than one group.

The same inventory in YAML form is equivalent:

```yaml
all:
  children:
    web:
      hosts:
        example-app-01:
          ansible_host: 192.0.2.20
        example-app-02:
          ansible_host: 192.0.2.21
      vars:
        ansible_user: automation
```

Check what Ansible reads before you run anything against it. The command `ansible-inventory --list` prints the parsed inventory as JSON, and `ansible-inventory --graph` prints the group tree. If a host is missing from the graph, the inventory file has a syntax or group problem, and no playbook will reach that host.

## ansible.cfg

The ansible.cfg file sets defaults for a project, so you do not repeat options on every command. Ansible looks for the file in a fixed order. It uses the file named in the `ANSIBLE_CONFIG` environment variable if one is set, then `ansible.cfg` in the current folder, then `.ansible.cfg` in your home folder, and finally `/etc/ansible/ansible.cfg`. The first file found wins. Because the current folder is searched before your home folder, keep the project file in the folder you run Ansible from.

A minimal project file looks like this:

```ini
[defaults]
inventory = ./inventory.ini
remote_user = automation
host_key_checking = True
forks = 5

[privilege_escalation]
become = False
```

Setting `inventory` means you can run `ansible web -m ping` without the `-i` option. Setting `host_key_checking` to True keeps Ansible from connecting to a host whose SSH key has changed without warning, which matters for the security reasons covered below. Keep `become` set to False as the default, and request escalation only in the tasks that need it. Settings that hold secrets do not belong in this file.

## Ad Hoc Commands

An ad hoc command runs one module against a group of hosts without a playbook. Ad hoc commands are the fastest way to test a connection and to check a host, and they are the first step before you write a playbook. The general form is `ansible <group or pattern> -m <module> -a "<arguments>"`.

### The ping module

The ping module is not an ICMP ping. It connects to each host over SSH, runs a small Python check, and reports whether Ansible can use the host. A successful run looks like this:

```bash
ansible web -m ping
```

```
example-app-01 | SUCCESS => {
    "changed": false,
    "ping": "pong"
}
example-app-02 | SUCCESS => {
    "changed": false,
    "ping": "pong"
}
```

A host that cannot be reached reports UNREACHABLE with the SSH error. A host that connects but cannot run Python reports a different failure. Read the message text, because the cause is in it.

### The command module

The command module runs a single program on each host. It does not use a shell, so pipes, redirection, and environment variables do not work in it. The command module reports CHANGED on every run, because it cannot know whether the program altered anything.

```bash
ansible web -m command -a "uptime"
```

```
example-app-01 | CHANGED | rc=0 >>
 10:14:52 up 3 days,  4:21,  1 user,  load average: 0.00, 0.01, 0.05
```

The `rc=0` value is the exit code of the program. A nonzero code means the program failed, even if Ansible connected successfully.

### The package module

Package management needs administrator rights, so this command uses the `-b` option, which is the command-line form of `become`. The apt module manages packages on Ubuntu:

```bash
ansible web -b -m apt -a "name=htop state=present"
```

The first run reports CHANGED, because the package was installed. A second run reports SUCCESS with `"changed": false`, because the package is already present. That difference is the core of idempotency, a property that the playbook material explains in depth. Notice it now, because it is the reason repeated runs are safe.

## Key-Based Access for Ansible

Ansible needs a login that runs without a password prompt. Key-based access gives you that and also a stronger control than a password, because a private key is much harder to guess than a password. Use a dedicated key pair for automation, not your personal key, so it can be revoked on its own.

Generate an Ed25519 key pair on the control node:

```bash
ssh-keygen -t ed25519 -C "ansible-control-node" -f ~/.ssh/ansible_ed25519
```

The command writes two files. The file without an extension is the private key, and the file ending in `.pub` is the public key. Give the private key a passphrase when the tool asks for one. Then copy the public key to the managed node's login account:

```bash
ssh-copy-id -i ~/.ssh/ansible_ed25519.pub automation@192.0.2.20
```

Test the key directly with SSH before you involve Ansible. If `ssh` with the key works, `ansible ping` will work with the same key. If `ssh` asks for a password, the key did not install correctly, and Ansible will fail the same way.

Protect the private key. It should be mode 600, and the `.ssh` folder mode 700. Load it into an SSH agent so the passphrase is typed once per session. Never copy it into a project folder or commit it. The public key is safe to share.

## SSH Hardening

Hardening the SSH server means reducing what a remote login can do and how a login can be obtained. On an Ubuntu managed node, the server's settings live in `/etc/ssh/sshd_config`. Each setting takes effect after the SSH service reloads. The three settings that matter most for this course are below.

### Disabling password login

With `PasswordAuthentication no`, the server refuses password logins and accepts only keys. This removes the most common target for automated guessing attacks. Keyboard-interactive authentication is a separate method that can still prompt for a password through PAM. For the setting to be effective, set `KbdInteractiveAuthentication no` as well, and confirm the result with the effective configuration check described below.

### Disabling root login

With `PermitRootLogin no`, nobody can log in to the server directly as root over SSH. Administrators log in as a normal account and use sudo, so every privileged action is tied to a named user in the audit log. Keep at least one account in the sudo group that can still log in with a key before you disable root login. Otherwise you have no administrative login at all.

### Key types

The key type decides how strong the key is and how the server verifies it. Ed25519 is the current recommended choice for new keys. It is fast, has short keys, and is widely supported by current OpenSSH versions. RSA is still accepted, and a new RSA key should be at least 3072 bits. Older DSA keys are deprecated and should be removed.
### Testing the configuration before reloading

A typo in `sshd_config` can stop the SSH service from accepting any login. The safe procedure has four steps:

1. Make the change in the configuration file, and save a backup copy first.
2. Test the file for syntax errors with `sudo sshd -t`. A clean run prints nothing and returns to the prompt. Any error names the file and the line.
3. Show the effective settings with `sudo sshd -T`, and filter for the lines you changed, for example `sudo sshd -T | grep -i passwordauthentication`. The output shows the value the server will use, which can differ from the line you wrote if another file overrides it.
4. Reload the service with `sudo systemctl reload ssh`. A reload applies the new settings without ending existing connections. A restart would end them.

The SSH service is named `ssh` on Ubuntu and Linux Mint. On other distributions the name is `sshd`. Confirm the name on the lab machine with `systemctl status ssh` before you run the reload.

### The lockout risk and how to avoid it

The most serious mistake in SSH hardening is locking yourself out. If you disable password login before the key login works, or disable root login when no other administrative account exists, the only way back in is through the VM's console. The recovery procedure is slow, and a mistake there can take longer to fix than the original change.

Use these habits to avoid lockout:

- Take a snapshot of the managed node before you change its SSH configuration. A snapshot restores the file and the service without a console session.
- Keep your existing SSH session open while you make the change. This session is the rollback path, because the server does not drop it when you reload.
- Open a second session, with the key, and confirm that you can log in before you close the first one. Do not close the first session until the second one works.
- Keep the VirtualBox console available as a last resort. Know how to open it before you need it.

If the second session fails, do not close the first session. Read the error, correct the key or the setting, and test again. Closing the only working session is the event that turns a small typo into an outage.

## Applied: Hands-On Walkthrough

This walkthrough uses the made-up hosts from the examples above. It shows the order of work on a new managed node. Adapt the names and addresses to your own machines.

**Step 1: Confirm the control node.** On the control node, check that Ansible is installed and that its configuration is the one you expect:

```bash
ansible --version
ansible --version | grep "config file"
```

The second command prints the path of the configuration file that Ansible is using. If the path is not your project folder, check whether `ANSIBLE_CONFIG` is set in your environment.

**Step 2: Create the inventory and project configuration.** Create the `inventory.ini` file shown earlier, and an `ansible.cfg` file in the same folder. Run `ansible-inventory --graph` and confirm that both hosts appear under the `web` group.

**Step 3: Create and install the key.** Generate a dedicated Ed25519 key pair, and copy the public key to the automation account on `example-app-01`. Test with `ssh -i ~/.ssh/ansible_ed25519 automation@192.0.2.20`, and confirm that you reach a shell without a password prompt. Type `exit` to leave the session.

**Step 4: Test the connection with Ansible.** Run `ansible web -m ping`. Both hosts should return SUCCESS. If one does not, fix that host before you change anything else. Hardening a host that Ansible cannot reach gives you no way to verify the change.

**Step 5: Take a snapshot.** Snapshot the managed node and record the snapshot name in your notes.

**Step 6: Check the current effective settings.** On `example-app-01`, run `sudo sshd -T | grep -iE "passwordauthentication|permitrootlogin|pubkeyauthentication"`. Record the values. You now know the starting point and can show the change later.

**Step 7: Make the change and test it.** Edit the configuration so that password login and root login are disabled and public key login is enabled. Run `sudo sshd -t`. A clean result means the syntax is valid. Run `sudo sshd -T` again and confirm the new values.

**Step 8: Reload with the safety procedure.** Keep your first session open. Run `sudo systemctl reload ssh`. Open a second terminal and run the key test from Step 3. Confirm that the key login works and that sudo works for the account. Only then close the first session.

**Step 9: Confirm through Ansible.** Run `ansible web -m ping` again. A SUCCESS result shows that the automation path still works after the change. A failure here means the change broke the automation account, and the first session is still your rollback path.

## Security Considerations

The SSH service and the automation account are the two main points of control in this setup. Anyone who controls the control node controls every managed node that trusts its key. Protect the control node with the same care as an administrator workstation. Keep it patched, lock the screen, avoid running unrelated software on it, and keep the private key in a passphrase-protected file that only your user can read.

Give the automation account the smallest privileges its tasks need, and avoid unrestricted sudo.

Host key checking protects you from a machine that impersonates a managed node. When Ansible connects to a new host, it records that host's key. If the key later changes, Ansible should refuse to connect until you review the change. Setting `host_key_checking` to True and not turning it off to remove a warning is the secure default. Turning off the check to make an error go away removes the protection in the same step.

Hardening has limits. Disabling password login does not protect a stolen private key, and a key without a passphrase can be used by anyone who copies it. Relevant to PLO3, the goal is layered controls with evidence you can show: a protected key, a setting visible in `sshd -T`, and a login record you can review.

## Real-World Context

Configuration management tools such as Ansible, Puppet, and Chef have long relied on a control node and an SSH or agent connection to each managed machine. Ansible's agentless model is common in network and Linux administration, and it is still the usual starting point for teams that want automation without installing a daemon on every server.

Current guidance favors Ed25519 keys and a central record of who logged in, and DSA and short RSA keys are no longer accepted by default. What has not changed is the procedure: back up the configuration, test the syntax, keep a working session open, and reload rather than restart.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Disabling password login before testing the key login | If the key does not work, the only remaining path is the VM console, and the recovery takes longer than the change | Test the key login from a second session first, then disable password login and reload |
| Closing the working session after a reload | The reload changes the server for new connections only, so a broken setting can leave you with no login at all | Keep the original session open until a second login succeeds |
| Reloading or restarting without running `sshd -t` | A typo in the file can stop the service from accepting logins, and the error appears only after the change | Run `sudo sshd -t` after every edit, and fix any error it names before reloading |
| Copying the private key to a project folder or repository | The private key then exists in a second place, and a repository history keeps it even after deletion | Keep the private key in `~/.ssh` with mode 600, and commit only the public key or nothing |
| Turning off host key checking to clear a warning | The warning means a host key changed, which can be a sign of impersonation, and the check is the only protection against it | Investigate the change, confirm the new key with the host's administrator, then update the known hosts entry |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| `ansible ping` reports UNREACHABLE with a permission denied message | The public key is not on the managed node, the account name is wrong, or the key file permissions are too open | Test with plain `ssh -i` first. Check the account name in the inventory, and set mode 600 on the private key |
| `ansible ping` reports a Python or module error on a managed node | Python 3 is missing or the path to it differs from what Ansible expects | Run `python3 --version` on the managed node, then set `ansible_python_interpreter` in the inventory if the path differs |
| `sudo sshd -t` prints an error that names a line | A setting is misspelled, a value has the wrong format, or a line was added in the wrong place | Open the named file at the named line, correct the directive, and run `sshd -t` again |
| The effective setting in `sshd -T` differs from the line you wrote | Another file, such as a drop-in in the configuration folder, sets the same directive | Find the other file with a search of the SSH configuration folder, then set the value where you intend it to apply |
| The reload command fails with a unit not found message | The service name differs on this system | Run `systemctl status ssh` and then `systemctl status sshd`, and use the name that exists |

## Resources

- [Ansible Documentation](https://docs.ansible.com/): the official reference for inventories, ansible.cfg, ad hoc commands, and privilege escalation.
- [OpenSSH](https://www.openssh.com/): the project home for OpenSSH, including release notes for the server and client.
- [OWASP](https://owasp.org/): the Open Worldwide Application Security Project, for guidance on authentication and secure administrative access.
- [NIST](https://www.nist.gov/): the National Institute of Standards and Technology, the source of widely used security frameworks and guidance.
