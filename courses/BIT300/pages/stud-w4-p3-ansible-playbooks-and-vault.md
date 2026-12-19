---
template: page-f2
title: Week 4 | Page 3 - Playbooks, Idempotency, and Ansible Vault
week: Week 4 - Configuration Management
---

## Learning Objectives

- Describe the structure of a playbook, including the hosts, tasks, modules, and become keywords, and explain how a play maps to a group in the inventory.
- Classify a task as idempotent or non-idempotent, and make a command-based task safe to repeat with creates, removes, or changed_when.
- Run a playbook in check mode with diff output, and explain what check mode can and cannot prove about a real run.
- Use handlers to restart or reload a service only when a task has changed its configuration.
- Encrypt a variable file and a single string with Ansible Vault, handle the vault password without committing it, and explain why Vault is not a substitute for a secrets manager.

## Why This Matters

A playbook is the document that describes the state you want a set of servers to be in. Engineers run playbooks against the same hosts many times, so a playbook must be safe to run again and must show what it would change before it changes anything. Lab 4.4: Ansible Playbooks asks you to write and run playbooks on your own machines, and the same concepts appear in any tool that reads a declared state and applies it to infrastructure, including the provisioning tools that many teams use alongside Ansible.

Secrets appear in almost every playbook. A database password, an API token, or a private key must reach a managed node, and the file that describes that delivery must live in version control so that others can review it. Ansible Vault is the built-in way to encrypt those values. A vault is only as safe as the password that opens it, and a common real failure is committing that password next to the encrypted file.

The examples on this page use a made-up service named `exampleagent` on the hosts `example-app-01` and `example-app-02`, with the inventory and project layout built during Ansible setup. The addresses are in the documentation range 192.0.2.0/24. The walkthrough uses its own files and does not reproduce any graded lab task.

## Playbook Structure

### Plays, hosts, and tasks

A playbook is a YAML file that contains one or more plays. Each play names the hosts it applies to, and it lists the tasks to run on those hosts in order. The hosts keyword refers to a group or host name from the inventory, so the same playbook can run against a test group and a production group by changing only the inventory.

```yaml
---
- name: Configure the example agent on web servers
  hosts: web
  become: true
  vars:
    agent_port: 9100
  tasks:
    - name: Install the agent package
      ansible.builtin.apt:
        name: exampleagent
        state: present
        update_cache: true

    - name: Place the agent configuration file
      ansible.builtin.template:
        src: templates/exampleagent.conf.j2
        dest: /etc/exampleagent/exampleagent.conf
        mode: "0640"
      notify: Restart exampleagent

  handlers:
    - name: Restart exampleagent
      ansible.builtin.systemd:
        name: exampleagent
        state: restarted
```

Each task has a `name`, which the output prints, and one module. A module is a unit of work, such as installing a package, copying a file, or managing a service. Current playbooks use the fully qualified collection name, such as `ansible.builtin.apt`, so that the module is unambiguous. Short names still work for built-in modules, but the full name removes doubt about which collection provides the module.

Tasks run in order on every host in the play. When a task fails on one host, Ansible stops that host and continues with the others, so read the recap after each run.

### The become keyword

Most system changes need administrator rights. The `become: true` keyword tells Ansible to escalate privilege, which means sudo on Ubuntu, before running a task. You can set it at the play level, as above, or on a single task. Set it on the smallest scope that works. A play that becomes root for every task, including tasks that only read files, gives every line more power than it needs. The `become_user` keyword selects a target account other than root when a task should run as a service account.

The `become` setting is separate from the login account. The control node logs in as the automation account, and the escalation happens on the managed node after login. Escalation then depends on that account having sudo rights, which is why the automation account is designed with limited sudo rights in mind.

### Variables and templates

The `vars` block defines values that tasks use. A template renders a Jinja2 file, where double curly braces mark a variable that Ansible replaces with the value for each host. Keep secrets out of templates unless the value is encrypted, as covered later on this page.

## Idempotent and Non-Idempotent Tasks

An idempotent task produces the same end state no matter how many times you run it. The first run changes the host, and later runs find the host already in the desired state and change nothing. Idempotency is the property that makes a playbook safe to run again after a failure, on a new host, or on a schedule. If a playbook is not idempotent, each run changes the system further, and the result depends on how many times it ran.

Most well-designed modules are idempotent. The apt module with `state: present` installs a package only if it is missing. The copy and template modules compare the destination file with the source, and they change the file only when the contents differ. The lineinfile module adds a line only if the line is absent. The Ansible output shows this directly: the first run reports `changed` on the task, and the second run reports `ok` with no change.

Command and shell modules are different. They run a program, and Ansible cannot know whether that program already produced the result you want. A task that appends a line with a shell redirect will append it again on every run. The command module reports `changed` on every run by default, which is why the output of an unchanged host can still look busy.

You can make command tasks behave well in three ways. First, use a module instead, if one exists for the job. Second, use the `creates` argument, which skips the task when a named file exists, or `removes`, which skips it when a named file is missing. Third, use `changed_when` to decide when the task reports a change, based on the program's output or return code. Here is a command task that runs once, because it creates a marker file the first time:

```yaml
- name: Generate the initial agent token file
  ansible.builtin.command: /usr/local/bin/exampleagent-token --init
  args:
    creates: /var/lib/exampleagent/token.key
```

A task with `creates` is a safe default for setup steps that are meant to happen once. Check that the marker file is one the program actually writes, because a wrong path makes the task run on every pass.

## Check Mode and Diff

Check mode, which the command-line option `--check` turns on, runs the playbook in a simulation. Modules that support check mode report what they would change without changing anything. Tasks that do not support check mode are skipped, and their results are not predicted. The `--diff` option adds a comparison of the old and new contents for every file that would change. Use both together for a first review:

```bash
ansible-playbook -i inventory.ini site.yml --check --diff
```

A check mode run shows the file changes you expect, along with the skipped tasks, which you must check by hand. Check mode does not guarantee that the real run will succeed. A task can depend on the result of an earlier task that did not really run, and a command that is skipped in check mode leaves the question open. Treat a clean check run as evidence that the change is plausible, and treat a real run on a snapshot as the test of whether it works.

Pair check mode with a snapshot of the target node so a real run can be reversed.

## Handlers

A handler is a task that runs only when another task reports a change and notifies it. Handlers are the standard way to restart or reload a service after a configuration file changes. Without handlers, the playbook either restarts the service on every run, which causes needless interruptions, or never restarts it, which leaves the new configuration unused.

In the sample playbook above, the template task has `notify: Restart exampleagent`. If the file content changes, Ansible queues the handler named `Restart exampleagent`. The handler runs once at the end of the play, even when several tasks notified it. If the file did not change, the handler does not run. The name in `notify` must match the handler name exactly, and a typo produces a handler that never runs.

Handlers run at the end of the play by default. If a later task depends on the restarted service, use the `meta: flush_handlers` task to run the queued handlers at that point.
## Ansible Vault

### What Vault encrypts

Ansible Vault encrypts data with AES-256 so that the encrypted form can be stored in a repository. You can encrypt a whole file, such as a variables file, or a single string inside a normal YAML file. Encrypting a whole file is simple and hides every value in it. Encrypting one string is useful when most of a file is harmless and only one value is secret. The encrypted text begins with a header that marks it as vault data, and the file name stays visible, so do not put secrets in file names.

To create an encrypted variables file in a group folder, run:

```bash
ansible-vault create group_vars/web/vault.yml
```

The command asks for a vault password, then opens an editor for the contents. Save the file, and the stored copy is encrypted. Edit it later with `ansible-vault edit group_vars/web/vault.yml`, and view it with `ansible-vault view`. To encrypt one value inside a normal file, use `ansible-vault encrypt_string`, which prints a block that you paste into a variable file:

```bash
ansible-vault encrypt_string 'example-only-value' --name 'agent_api_token'
```

The output is a YAML entry that starts with `!vault` and contains the encrypted text. The plaintext value does not appear in the output, so that entry can be placed in the repository. The value in this example is a placeholder. Never type a real credential into a command line, because the shell history keeps it.
### How the vault password is handled

Vault is only as strong as its password. Anyone who knows the password can decrypt every file it protects, so the password must be stored differently from the encrypted data. You have three common options. You can type the password at run time with `--ask-vault-pass`, which is the safest for a person at a keyboard. You can point Ansible at a password file with `--vault-password-file`, or set the `ANSIBLE_VAULT_PASSWORD_FILE` environment variable. A password file must have restrictive permissions, such as mode 600, and must live outside the project folder. You can also use a script or a vault identifier that fetches the password from a password manager at run time, so that no password sits in a file at rest.

Do not put the password in `ansible.cfg`, in the inventory, in a playbook, or in a shell script that is committed. Add the password file name to `.gitignore` before you create it, following the rule from the Git work earlier in the course that ignore rules are written before the first commit. Check the repository before you push, using `git status` to confirm that the password file does not appear as a tracked or staged file.

### Rekeying

If the vault password is exposed, run `ansible-vault rekey` with a new password, then rotate the secrets inside, because anyone holding the old password could read the old values.

### Vault is not a secrets manager

Ansible Vault is convenient for keeping a small number of values in a project repository. It is not a complete secrets management system. It has no central store that every tool can read, no per-user access policy, no record of who decrypted a value and when, no automatic rotation, and no way to revoke one person's access without rekeying the whole vault for everyone. The decrypted values also exist in memory on the control node during a run, and on the managed node if a task writes them to a file.

A secrets manager is a service built for those needs. It issues credentials on request, records each access, rotates values on a schedule, and lets an administrator revoke access centrally. HashiCorp Vault, which is a different product from Ansible Vault, is an example of that category. Cloud providers offer their own managed secret stores. The boundary is the lesson: Vault protects a file in a repository, and a secrets manager protects a credential throughout its life.

When a playbook handles a secret at run time, use `no_log: true` on the task so that the value does not print in the output or in logs. Use it on any task that handles a password, token, or key, and check the output of a test run to confirm that the value is hidden.

## Applied: Hands-On Walkthrough

This walkthrough deploys a made-up configuration file for `exampleagent` and rotates a made-up token. Use a snapshot of a test host before you run any change.

**Step 1: Lay out the project.** Create a folder for the project, with an inventory and an `ansible.cfg` file built as described in the setup material, a `templates` folder, and a `group_vars/web` folder. Put the playbook in the project root as `site.yml`.

**Step 2: Write the template.** Create `templates/exampleagent.conf.j2` with a line such as `listen_port = {{ agent_port }}`. Keep the template free of secrets.

**Step 3: Check the syntax and the plan.** Run `ansible-playbook -i inventory.ini site.yml --syntax-check` to confirm the YAML and the structure, then run the check mode command from the check mode section with `--diff`. Read each skipped task and note it.

**Step 4: Run for real on a test host.** Run the playbook against `example-app-01` only, using `--limit example-app-01`. Read the recap at the end. A host with `changed=0` after the first run would mean the work was already done, so check the first run's output for the expected changes.

**Step 5: Run again to test idempotency.** Run the same command a second time. Every task that is idempotent should report `ok`, and the handler should not run. If a task reports `changed` on the second run, find out why. Usually the task is a command task without `creates`, or a template whose source changes on every run.

**Step 6: Test the handler.** Edit `agent_port` in the variables, run the playbook again, and confirm that the template task reports `changed` and the handler runs once. Then confirm that the service restarted by checking its status on the managed node with `systemctl status exampleagent`.

**Step 7: Encrypt a secret.** Create `group_vars/web/vault.yml` with `ansible-vault create`, and store a made-up token value in it. Create the password file outside the project folder with mode 600, and add its name to `.gitignore`. Run `git status` to confirm that the password file is not staged.

**Step 8: Use the secret safely.** Reference the encrypted variable from the playbook, and add `no_log: true` to the task that writes it to the managed node. Run the playbook with `--vault-password-file` pointing at the file outside the project. Confirm that the token value does not appear in the output.

## Security Considerations

A playbook is code that runs with administrative rights on every host in its inventory. Review changes the way you would review production code. Use `--check --diff` as a first pass, require a second reader for changes that affect privileged accounts, and keep the playbook under version control so each change has an author.

Keep secrets out of plain text in every location. The common leak points are the repository history, the command line and shell history, the process list on a shared machine, and the output of a task that prints its own arguments. Use Vault for stored secrets, use `no_log` for tasks that handle them, and avoid passing passwords as command-line arguments.

Protect the vault password as strictly as the secrets it opens. Anyone who can read the password file can read every encrypted value in the repository. Store the file outside the project, restrict its permissions, and never commit it. Relevant to PLO3, keep the password, the encrypted data, and the audit record separate, so that compromise of one does not give full access to the others.

Escalating rights for a task that does not need them widens the damage from a mistake or a compromised playbook, so set `become` at the smallest scope.

## Real-World Context

Configuration management tools such as Ansible, Puppet, and Chef all aim for a run that converges on the desired state and can be repeated. These concepts have been stable for years, and the check mode and handler patterns still match how teams review and restart services.

Secrets handling has changed. Teams now favor short-lived, dynamically issued credentials and access logs that show each retrieval. Ansible Vault remains useful for small projects, and larger organizations usually pair it with a managed secrets service. The core rules have not changed: keep secrets out of version control, keep the key separate from the data it protects, and review every change that affects a privileged account.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Committing the vault password file to the repository | Anyone with repository access can decrypt every vault file, and the password stays in the history after deletion | Store the password file outside the project, add its name to `.gitignore` before creating it, and check `git status` before each push |
| Using a shell or command task to make a change that a module can make | The command reports a change on every run and is not idempotent, so repeated runs keep changing the host | Use the matching module, or add `creates`, `removes`, or `changed_when` to the command task |
| Restarting a service in a task instead of a handler | The service restarts on every run, even when nothing changed, which causes needless downtime | Move the restart into a handler and notify it from the task that changes the configuration |
| Printing a secret in task output | Output is often copied into tickets, chat, or logs, and the secret is then exposed to everyone who reads them | Add `no_log: true` to tasks that handle secrets, and check a test run to confirm the value is hidden |
| Treating Ansible Vault as a complete secrets manager | Vault has no central audit, rotation, or revocation, so a leaked password exposes every value at once | Use Vault for repository-stored values in small projects, and use a managed secrets service where access must be audited and revoked |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| The run stops with a message that no vault secrets were found | The playbook loads a vault file but no password was supplied on the command line or through the environment | Add `--ask-vault-pass` or `--vault-password-file`, or set `ANSIBLE_VAULT_PASSWORD_FILE`, then run again |
| Decryption fails with a message about a wrong password | The password does not match the one used to encrypt the file, often after a rekey or a copy from another machine | Confirm which password encrypted the file, then use that password or rekey the file with the correct one |
| The playbook reports changed on every run | A command or shell task has no `creates`, `removes`, or `changed_when`, or a template source changes on each run | Find the task named in the recap, add the missing guard or replace the task with a module, and run twice to confirm |
| Check mode reports success but the real run fails | A skipped task or a task that depends on an earlier skipped result did not run in check mode | Read the skipped tasks in the check output, run the real playbook against a snapshot, and fix the failing task |
| A task prints the secret value in its output | The task does not have `no_log` set | Add `no_log: true` to the task, rerun on a test host, and rotate the value if it was printed to a shared log |

## Resources

- [Ansible Documentation](https://docs.ansible.com/): the official reference for playbooks, handlers, check mode, privilege escalation, and Ansible Vault.
- [OWASP](https://owasp.org/): the Open Worldwide Application Security Project, for guidance on secrets management and secure configuration.
- [NIST](https://www.nist.gov/): the National Institute of Standards and Technology, the source of widely used security frameworks and guidance on credentials.
