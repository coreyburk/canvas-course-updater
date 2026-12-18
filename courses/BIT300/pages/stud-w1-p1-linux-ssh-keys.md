---
template: page-f2
title: Week 1 | Page 1 - Linux Basics and SSH Key Login
week: Week 1 - Foundations and Setup
---

## Learning Objectives

- Explain the difference between a regular user account and an administrator account on Ubuntu Server, and use sudo to run a single command with administrator rights.
- Read the owner, group, and permission fields in ls -l output and change file permissions with chmod.
- Describe what a public key and a private key are for, and identify the one file you must never share.
- Generate an Ed25519 key pair and copy the public key to a target server.
- Log in over SSH with a key, test the login, and diagnose the permission errors that stop a key login from working.

## Why This Matters

Every server in this course is a Linux machine that you reach over the network with SSH. A password for that login can be guessed, reused, or captured, and automation tools such as Ansible also need a login that runs without someone typing a password at a prompt. Key-based login is the standard that operations teams use for this, and it is the first security control you set up on your own lab machines.

The Week 1 Systems Setup lab requires your virtual machines to accept SSH key logins. Before you change anything, you need to know which account you are logged in as, how Linux decides who may read a file, and where your keys live. If you skip these basics, the most common failure is a key that works on paper but is refused because a file has the wrong permissions.

This page uses sample names and addresses. The address 192.0.2.10 is from a documentation range reserved for examples. In your own lab, substitute the address your Ubuntu Server VM reports with ip addr.

## Linux Accounts and Privileges

### Users, groups, and who you are

Linux identifies every process and every file by a user and a group. A user is an account with a name and a numeric ID. A group is a named set of users that can share access to a file or a service. You can check your identity at any time:

```bash
whoami
id
```

Sample output on a freshly built Ubuntu Server VM:

```
alice
uid=1001(alice) gid=1001(alice) groups=1001(alice),27(sudo)
```

The number 27 is the sudo group. Membership in that group is what lets an account use sudo on Ubuntu. Ubuntu Server also creates a first account during installation. Use that account to create the others, so you do not have to work as root.

To create a new account and give it administrator rights, you run two commands:

```bash
sudo adduser alice
sudo usermod -aG sudo alice
```

The -aG flags on usermod mean append to the group list. If you leave out the a, the command replaces the user's entire group list with sudo, and the account loses every other group membership it had. This is one of the most common account mistakes, and it fails quietly.

### sudo: temporary administrator rights

sudo runs one command with administrator (root) rights. It asks for your own password, not the root password, and it records the command in the system log. Run a single command with sudo, rather than opening a root shell and staying in it.

```bash
sudo whoami
sudo -l
```

Sample output:

```
root
User alice may run the following commands on ubuntu-server:
    (ALL : ALL) ALL
```

The first line shows that the command ran with root identity. The second line lists what the current account is allowed to run with sudo. If you need to change sudo rules, use sudo visudo, which checks the syntax before saving. A syntax error in the sudoers file can lock every account out of administrator rights, so never edit that file with a plain text editor.

## File Permissions and ls -l

### Reading the permission string

Every file and directory has three sets of permissions: one for the owner, one for the group, and one for everyone else. Run ls -l to see them:

```bash
ls -l /home/alice
```

Sample output:

```
total 16
drwxr-xr-x 2 alice alice 4096 Dec  8 10:12 Documents
-rw-r--r-- 1 alice alice  220 Dec  8 10:12 notes.txt
drwx------ 2 alice alice 4096 Dec  8 10:14 .ssh
```

Each line reads from left to right:

- The first character is the file type. A d means directory. A hyphen means a regular file.
- The next nine characters are three groups of three: owner, group, and others. An r means read, a w means write, and an x means execute, or enter, for a directory.
- The number after the permissions is the link count. For directories, it is usually a small number.
- The next two names are the owner and the group.
- The size, the date, and the file name follow.

In the .ssh line above, drwx------ means the owner can read, write, and enter the directory, and the group and others have no access at all. That is the setting SSH expects for a directory that holds keys.

### Numeric modes

Each permission has a number: read is 4, write is 2, and execute is 1. You add them within each group. Permission numbers appear in chmod commands, and you will see them in documentation and in error messages.

| Mode | Owner | Group | Others | Typical use |
|---|---|---|---|---|
| 600 | read and write | none | none | Private key files and other secrets |
| 644 | read and write | read | read | Normal files that others may read, such as public keys |
| 700 | read, write, enter | none | none | Your .ssh directory and other private directories |
| 755 | read, write, enter | read, enter | read, enter | Programs and directories that others must enter |

Change a mode with chmod:

```bash
chmod 600 notes.txt
chmod 700 ~/.ssh
```

Use the smallest permission that lets the job work. A file that holds a private key should be readable only by its owner. A file that other people need to read, such as a public key, can be readable by everyone but writable only by the owner.

## SSH Key Pairs

### What a key pair is

An SSH key pair is two files that are mathematically linked. You create them together on your client machine, which in this course is the Linux Mint VM. The two files do different jobs:

- **The private key** proves that you are you. It stays on the client. Anyone who has a copy of this file can log in as you wherever the matching public key is installed. Never copy it to a server, paste it into a chat or email, commit it to Git, or upload it to a web page.
- **The public key** is safe to share. It can be placed on any number of servers. It can verify a signature that only the private key can produce, but it cannot be used to recreate the private key.

By default, the files live in the .ssh directory in your home folder. The private key is named id_ed25519 and the public key is named id_ed25519.pub. The .pub suffix is your signal that the file can be shared.

A public key is one line of text with three parts: the key type, a long encoded string, and an optional comment. A sample line, shortened for display, looks like this:

```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAI...(shortened)... alice@mint-lab
```

### Why keys beat passwords

Key-based login is stronger than password login for four reasons:

1. The private key never crosses the network. The server sends a challenge, and your client proves possession of the key by signing it.
2. There is no short secret for an attacker to guess. A password of ordinary length can be attacked by trying millions of guesses. A key is far too long to guess.
3. Keys can be removed one at a time. If a laptop is lost, you remove that laptop's public key from each server. A shared password would have to be changed everywhere.
4. Once keys work, password login can be turned off entirely. That removes the most common target for automated login attacks.

Ed25519 is the key type this course uses. It is short, fast, and supported by current OpenSSH versions. Give the key a passphrase. A passphrase encrypts the private key on disk, so a stolen copy is not enough on its own.

### Generating the key pair

Run the key generator on the client machine:

```bash
ssh-keygen -t ed25519 -C "alice@mint-lab"
```

The -C option adds a comment, which helps you recognize the key later. The program asks where to save the key. Press Enter to accept the default in your .ssh directory. It then asks for a passphrase. Type one you will remember, and type it again to confirm.

When the command finishes, it prints a fingerprint and a short picture of the key. Those are for comparing keys, and you do not need to memorize them. Check the files you created:

```bash
ls -l ~/.ssh
```

Sample output:

```
-rw------- 1 alice alice  411 Dec 10 09:14 id_ed25519
-rw-r--r-- 1 alice alice   99 Dec 10 09:14 id_ed25519.pub
```

The private key has mode 600, which is correct. If your private key shows rw-r--r-- or anything else that gives group or others access, fix it before you go further. The Troubleshooting table at the end of this page explains why SSH refuses a key with loose permissions.

### Copying the public key to the target

The target is the server you want to log in to. Copy the public key into that account's authorized keys file. The simplest method is ssh-copy-id, which creates the directory and file for you, sets the permissions, and avoids duplicate entries:

```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub alice@192.0.2.10
```

The first time you run it, the server still accepts your password, so it asks for alice's password once. It also shows a message about the server's host key. Compare the fingerprint it shows with the one on the server, if your instructor has provided one, then answer yes. Do not type yes to a host key warning you do not understand.

If ssh-copy-id is not available, you can append the key manually. The commands below create the directory with the right permissions, add the key, and tighten the file:

```bash
cat ~/.ssh/id_ed25519.pub | ssh alice@192.0.2.10 'mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys'
```

Manual appends do not check for duplicates. If you run the command twice, the same key appears twice. That is harmless, but it makes the file harder to audit.

### Testing the login

Test with the explicit key file before you rely on any shortcut:

```bash
ssh -i ~/.ssh/id_ed25519 alice@192.0.2.10
```

If the key has a passphrase, the client prompts for it. A successful login shows the server's welcome banner and a prompt that names the account and the host, such as alice@ubuntu-server:~$. Type exit to leave the session.

To avoid retyping the passphrase, load the key into the SSH agent for the length of your session:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

You can also give the server a short name in ~/.ssh/config so that you do not need the full command each time:

```
Host sample-server
    HostName 192.0.2.10
    User alice
    IdentityFile ~/.ssh/id_ed25519
```

With that entry, ssh sample-server logs in with the right user and key.

## Hardening: Turning Off Password Login

Password login should be turned off only after key login works. Keep your current session open while you make the change, so you have a way back in if something goes wrong.

Ubuntu Server 24.04 reads extra SSH settings from files in /etc/ssh/sshd_config.d/. The setting that turns off password login is PasswordAuthentication. A drop-in file for it looks like this, with a file name you choose:

```
PasswordAuthentication no
```

After you save the file, check the syntax before you restart the service:

```bash
sudo sshd -t
sudo systemctl restart ssh
```

The sshd -t command prints nothing when the configuration is valid. If it prints an error, fix the error before you restart. Then open a second terminal and test a fresh key login. Only close the original session after the new login works.

## Applied: Hands-On Walkthrough

This walkthrough uses a sample account named carol on a sample server at 192.0.2.20. It follows the same steps you use in the lab, on different names.

**Step 1. Confirm your identity on the server.** Log in to the server as an account with sudo. Run whoami and sudo -l to confirm you have administrator rights.

**Step 2. Create the sample account.** Run sudo adduser carol and set a temporary password. You will remove password login later, so the password only needs to last for this exercise.

**Step 3. Generate a key on the client.** On the client, run ssh-keygen -t ed25519 -C "carol@sample-client". Accept the default file name and enter a passphrase.

**Step 4. Copy the public key.** Run ssh-copy-id -i ~/.ssh/id_ed25519.pub carol@192.0.2.20 and enter carol's password when asked.

**Step 5. Check the server-side permissions.** On the server, run the commands below. Your output should show the same modes as the sample.

```bash
ls -ld /home/carol/.ssh
ls -l /home/carol/.ssh/authorized_keys
```

```
drwx------ 2 carol carol 4096 Dec 10 09:40 /home/carol/.ssh
-rw------- 1 carol carol  99 Dec 10 09:40 /home/carol/.ssh/authorized_keys
```

**Step 6. Test the key login.** From the client, run ssh -i ~/.ssh/id_ed25519 carol@192.0.2.20. You should reach the prompt without typing the account password.

**Step 7. Turn off password login.** On the server, create the drop-in file described above, run sudo sshd -t, and restart the ssh service. Keep the first session open.

**Step 8. Confirm from a new terminal.** Open a second terminal on the client and log in again with the key. Then try a password login with the -o PreferredAuthentications=password option. It should be refused. A refusal is the result you want.

```bash
ssh -o PreferredAuthentications=password -o PubkeyAuthentication=no carol@192.0.2.20
```

Expected result: the server responds with Permission denied and does not ask for a password.

## Security Considerations

Key-based login is the main control in this page, and it fails in predictable ways when students skip the details. Watch for these points.

- **Protect the private key.** Keep it at mode 600 on the client, use a passphrase, and never copy it to a server or to a repository. Students often copy the wrong file to the server. Check the file name before you run any copy command.
- **Keep the .ssh directory private.** A group-writable or world-writable .ssh directory or authorized_keys file causes sshd to ignore your key. This is a deliberate safety check, not a bug.
- **Confirm host keys.** The first time you connect to a server, SSH asks you to accept its fingerprint. Accepting a fingerprint you did not verify is how a man-in-the-middle attack succeeds. Answer yes only when the fingerprint matches the one your instructor or the VM console shows.
- **Do not commit keys or configs with secrets.** Course repositories are on GitHub. Add patterns such as id_* and *.pem to .gitignore before your first commit, and check git status before every push.
- **Keep a working session when you change SSH.** A typo in sshd_config can lock you out. Test in a second session before closing the first.
- **Remove access you no longer need.** When a laptop, VM, or account is retired, remove its public key from every server it reached.

This page supports PLO3 by building the control that protects server access. Secure administrative access is a basic expectation for any systems role.

## Real-World Context

Operations teams manage thousands of servers with key-based access, and they rarely use a shared password for administrators. In larger environments, public keys are often distributed by configuration management or by a central identity service instead of being copied by hand. Automation accounts, such as the one a configuration tool uses, also rely on keys.

What changes: the scale and the tools that place keys and enforce policy. Many organizations now issue short-lived credentials, and some require hardware-backed keys for administrators.

What stays the same: the private key stays private, the public key is safe to share, file modes are enforced by the operating system, and an open session is the safest place to test a change to SSH. The steps you practice here are the same steps a team follows when it moves to a managed system.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Copying the private key to the server | Anyone with a copy of the private key can log in as you | Copy only the .pub file. Keep id_ed25519 on the client. |
| Leaving the private key at the default permissions | SSH refuses a key that other users can read, and the error looks like a password prompt | Run chmod 600 on the private key and chmod 700 on ~/.ssh |
| Running usermod -G sudo without -a | The command replaces the user's other group memberships | Use sudo usermod -aG sudo username |
| Turning off password login before testing a key | If the key does not work, you have no way back in | Test a key login in a second session first, then turn off passwords |
| Editing sudoers with a plain text editor | A syntax error can remove everyone's sudo rights | Use sudo visudo, which checks syntax before saving |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| Permissions 0644 for the private key are too open, and the key is ignored | The private key is readable by group or others | Run chmod 600 ~/.ssh/id_ed25519 on the client, then try again |
| Permission denied (publickey) | The server does not have this public key, the user name is wrong, or the wrong key is being offered | Check the user name. Run ssh -v for the client view. Confirm the .pub line appears in the server's authorized_keys. |
| The server still asks for a password even though the key is installed | The server ignores the key because .ssh or authorized_keys is writable by group or others | On the server, run chmod 700 ~/.ssh and chmod 600 ~/.ssh/authorized_keys. Confirm the owner is the account you log in as. |
| Host key verification failed | The known_hosts file holds an old fingerprint for that address, often after a VM was rebuilt | Confirm the new fingerprint is expected, then run ssh-keygen -R 192.0.2.10 and reconnect |
| Command not found for ssh-copy-id | The OpenSSH client tools are missing | Install the OpenSSH client package with sudo apt install openssh-client, then retry |
| Connection timed out | The network path is broken, not the key | Check the VM's address with ip addr, confirm the target is running, and check the network mode before you change any SSH settings |
| user is not in the sudoers file | The account is not in the sudo group | Log in as an account that already has sudo, run sudo usermod -aG sudo username, then log out and back in |

## Resources

- https://www.openssh.com/
- https://ubuntu.com/
- https://www.linuxmint.com/
