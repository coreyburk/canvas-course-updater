---
template: page-f2
title: Week 4 | Page 1 - YAML Syntax for Automation
week: Week 4 - Configuration Management
---

## Learning Objectives

- Write key-value pairs, lists, and nested mappings in YAML, using the indentation rules that parsers enforce.
- Choose between plain, single-quoted, and double-quoted strings, and explain when quoting changes the value a parser reads.
- Explain how YAML 1.1 parsers read unquoted values such as yes, no, on, and off, and write booleans that mean what you intend.
- Validate a YAML file with a linter or parser before you run an automation tool against it.
- Find and fix the most common structural errors in a broken file by changing one thing at a time and re-checking.

## Why This Matters

Configuration management tools such as Ansible read their instructions from YAML files. A playbook, an inventory, and the variable files that a playbook loads are all YAML. The tool does not guess what you meant. It reads the structure exactly as the parser builds it. A missing space after a colon, a tab character where spaces belong, or an unquoted value that turns into a boolean can change what a task does, or stop the whole run before the first task starts.

This matters for operations work for two reasons. First, a single YAML file often controls many servers, so a mistake is repeated everywhere the file is used. Second, a mistake that parses without error but reads a value the wrong way is harder to find than a syntax error. The Week 4 Manual vs Automated lab and the Ansible labs depend on you reading YAML correctly, and the Ansible Setup lab includes a short YAML check that you complete on your own. This page teaches the rules on sample data. It does not show how to answer that check.

All examples use made-up names such as `example-web-01` and the documentation address range 192.0.2.0/24, which is reserved for examples and does not route to real machines.

## YAML Basics

### Key-value pairs

A YAML mapping is a set of keys, each with a value. The key and value are separated by a colon followed by a space. The colon with no space after it is a common mistake, and the parser treats the whole line as one string or reports an error, depending on the surrounding text.

```yaml
hostname: example-web-01
ip_address: 192.0.2.10
ssh_port: 22
```

When you load this file with a parser, the result is a dictionary with three entries. The value `22` is read as a number, and the other two values are strings. The type depends on what the parser sees, not on how the line looks to you, which is why the next sections matter.

### Lists

A YAML sequence is an ordered list. Each item starts with a dash followed by a space. A list belongs to a key, so it sits under that key, and its dashes are indented relative to the key:

```yaml
packages:
  - htop
  - curl
  - git
```

Lists can also be written in flow style on one line, using square brackets and commas: `packages: [htop, curl, git]`. Both forms produce the same data. Block style is easier to read and to diff in version control, so it is the usual choice for files that people edit by hand.

### Nested structures

Mappings and lists nest. Indentation shows which key a child belongs to. In the next example, `web` is a group of hosts, each host is a mapping, and each host has a list of ports:

```yaml
web:
  example-web-01:
    ip_address: 192.0.2.10
    open_ports:
      - 22
      - 80
  example-web-02:
    ip_address: 192.0.2.11
    open_ports:
      - 22
```

Read a nested file by following the indentation from the top. Each time the indentation increases, you have moved into the value of the key on the line above. Each time it returns to the same level as a key, you have moved to a sibling. Most parsing errors in nested files come from a line that is indented one level too far or one level too little.

### Strings and quoting

Most strings do not need quotes. A plain (unquoted) string ends at the end of the line, and a leading or trailing space is removed. Quotes become necessary in four situations:

- The value contains a colon followed by a space, such as a timestamp label or a URL with a port. The parser reads the second colon as a new key.
- The value starts with a character that YAML reserves, such as `*`, `&`, `!`, `%`, `@`, a backtick, or a square bracket or brace.
- The value looks like another type and you need it to stay a string. A file mode such as `0644` and a version such as `1.10` are examples.
- The value has a leading or trailing space that matters.

Single quotes take the text literally. The only escape is a doubled single quote for an apostrophe. Double quotes allow backslash escapes such as `\n` for a newline and `\"` for a quote character. The following example shows the same kind of value written three ways:

```yaml
label: Backup: nightly           # parse error: colon followed by a space
label: "Backup: nightly"         # double quotes keep it as one string
label: 'Backup: nightly'         # single quotes do the same here
motd: 'It''s the nightly job'    # doubled single quote inside single quotes
```

The first line is invalid as written. Quoting the value fixes it. Choose one quote style for a file and keep it consistent. Use double quotes when you need escape sequences, and single quotes when the text has many backslashes or double quotes.

### Booleans and other scalar types

YAML 1.1, which the Python YAML library used by Ansible follows, reads several words as booleans. The words `true`, `false`, `yes`, `no`, `on`, and `off` all become true or false values, in several capitalizations. This is convenient when you mean a boolean, and dangerous when you do not. A country code of `NO` for Norway can be read as the boolean false, and a version such as `1.10` can be read as the number 1.1.

The safe practice is to write the words you mean and to quote anything that is not a boolean. Use `true` and `false` for booleans, and quote version numbers, file modes, country codes, and anything else that could be misread:

```yaml
enabled: true
password_auth: false
country: "NO"
version: "1.10"
file_mode: "0640"
```

The `null` value can be written as `null`, `~`, or left empty after the colon. Leaving a key empty is valid, but it may not be what you want. If a key you expected to have a value appears empty, check whether you left out the value by accident.

Multi-line text has two forms. The literal form, which starts with a vertical bar, keeps line breaks. The folded form, which starts with a greater-than sign, joins lines with spaces. Use the literal form for scripts and configuration text that must keep their line breaks.

### Indentation rules

YAML uses indentation to express structure, and it has four rules that catch most beginners:

1. **Use spaces only.** A tab character is not allowed for indentation. Most editors can show tabs as a visible marker, and a linter reports them directly. Set your editor to insert spaces when you press the Tab key.
2. **Keep sibling keys aligned.** Keys at the same level must start at the same column.
3. **Indent children deeper than their parent.** A child must be more indented than the key that owns it.
4. **Be consistent.** Two spaces per level is the most common style in Ansible files. Four spaces also parse correctly, as long as the file stays consistent.

A list under a key may be indented or may sit at the same column as the key. Both forms are valid YAML, and Ansible accepts both. Pick one style and apply it to the whole file. Comments start with a number sign and run to the end of the line, and they are ignored by the parser.

Many YAML files begin with three dashes on their own line. This marks the start of a document and is optional in most tools. A file can contain more than one document, separated by three dashes, but a single playbook or inventory normally has one.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up file, `backup-settings.yml`, that describes a nightly job for a documentation server. The file has three problems. Work through them in order, changing one thing at a time, and re-run the check after each change. Treat the parser's message as a pointer to a line, not as a full explanation. The exact wording varies between tools.

Here is the file as it was written:

```yaml
---
backup_job:
  name: nightly-docs
  label: Backup: nightly docs
  retain_days: 14
  notify: yes
  sources:
  - /srv/docs
    - /srv/wiki
  destination: /mnt/backup/
```

**Step 1: Install a linter and run it.** On the Linux Mint control node, install yamllint with pip or the distribution package, then run it against the file. Check the install with `yamllint --version` first. Then run it:

```bash
yamllint backup-settings.yml
```

The linter reports a line number and a rule name for each problem. Start with the first error it lists, which is usually the one that stops the parser. Do not change several lines at once, because one mistake can hide or create others.

**Step 2: Fix the structural error.** The line `- /srv/wiki` is indented deeper than the line above it. The parser reads that line as a continuation of the earlier list item rather than a new list entry, and then finds a dash where it expected a key. The fix is to align both dashes under `sources:` at the same column:

```yaml
  sources:
    - /srv/docs
    - /srv/wiki
```

Run the check again. The structural error should be gone.

**Step 3: Quote the value with a colon.** The line `label: Backup: nightly docs` has a colon followed by a space inside the value. The parser reads the second colon as the start of a new key inside a plain scalar, which is not allowed. Wrap the value in double quotes:

```yaml
  label: "Backup: nightly docs"
```

Run the check again.

**Step 4: Fix the boolean.** The linter may not complain about `notify: yes`, because the syntax is valid. It is a meaning problem. A YAML 1.1 parser reads `yes` as the boolean true, which is what this file wants, but a reader who sees the word may expect a string. Change the value to `true` so every reader and every parser agrees. Then confirm the value the parser returns by loading the file in Python with the safe loader:

```bash
python3 -c "import yaml; print(yaml.safe_load(open('backup-settings.yml')))"
```

Expected output, shown with line breaks added for readability:

```
{'backup_job': {'name': 'nightly-docs', 'label': 'Backup: nightly docs',
'retain_days': 14, 'notify': True, 'sources': ['/srv/docs', '/srv/wiki'],
'destination': '/mnt/backup/'}}
```

Check the output against what you intended. The `sources` value should be a list of two strings, `retain_days` should be a number, and `notify` should be the boolean `True`. If any value has the wrong type, the file is still wrong even though it parses.

**Step 5: Record what you changed.** Write down each error, the line it was on, and the rule that caught it. This habit matters more than the individual fix. A repeated error is a signal that your editor or your typing pattern needs a change, such as turning on visible whitespace or using a snippet for list items.

## Security Considerations

YAML files in automation projects often hold configuration that is sensitive even when it looks harmless. A host name, an internal address, or a backup path tells an attacker where to look. Passwords, API tokens, and private keys written into a YAML file become part of the repository history the moment they are committed. Keep secrets out of plain YAML and store them in an encrypted form, such as Ansible Vault, which the Ansible Playbooks lab uses. Never commit a file that contains a real credential, even in a private repository, and even if you delete it in the next commit. The history keeps the old version.

Use safe loaders when a program reads YAML from a file it did not write. In Python, `yaml.safe_load` builds only plain data types. The unrestricted loaders can construct arbitrary Python objects from tags in the file, which turns a configuration file into a code-execution path. Ansible and most automation tools use safe loading, but any script you write yourself should follow the same rule.

Review changes to automation YAML the same way you review code. A one-character change, such as a `true` that became `false` in a firewall or SSH setting, can open a service to the network. Diff the file before you commit, and let the linter run in your workflow so that syntax problems are caught before a run and not during one. Relevant to PLO3, the security question is not only whether the file parses, but whether each value does what the file claims it does.

## Real-World Context

Engineers who manage servers with automation spend a large share of their time reading and editing YAML. Kubernetes manifests, GitHub Actions workflows, Docker Compose files, Ansible playbooks, and many CI pipeline definitions all use the same syntax. A person who understands the indentation rules and the boolean and quoting traps can move between those tools without relearning the basics.

What has changed over the past several years is the tooling around the file. Teams now run a linter in continuous integration on every change, and many use schema checks that catch wrong key names, not only wrong syntax. Editors show indentation and schema errors as you type. What has not changed is the underlying rule set: spaces for indentation, a colon followed by a space, and values that the parser may read as booleans or numbers unless quoted. The YAML 1.2 specification removed the boolean words `yes` and `no` from the core schema, but many tools, including Ansible through PyYAML, still read the YAML 1.1 rules. Write explicit `true` and `false`, and you avoid depending on which rule set a tool uses.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Using a tab character to indent a line | YAML does not allow tabs for indentation, so the parser stops at that line or misreads the structure | Set the editor to insert spaces, then convert any existing tabs. Run a linter to confirm |
| Leaving out the space after a colon | `key:value` is read as a single plain string, not a key with a value, so the key is missing from the data | Add one space after every colon that separates a key from its value |
| Writing `yes`, `no`, `on`, or `off` for text | The parser turns these words into booleans, so the value is no longer the text you meant | Quote the text, for example `"NO"`, or use `true` and `false` for real booleans |
| Leaving a version number or file mode unquoted | `1.10` becomes the number 1.1, and an unquoted `0644` can be read as a number in a form you did not intend | Quote version numbers and file modes, such as `"1.10"` and `"0644"` |
| Fixing several lines at once after an error | One mistake can hide others or create new ones, so the next error message does not match the change you just made | Fix one problem, run the linter again, and continue only when the report changes |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| The parser reports an error on a line that looks correct | The real problem is on an earlier line, such as an unclosed quote or a list indented one level too far | Check the lines above the reported line first, and look for a missing quote or an indentation change |
| The linter reports a tab character | A tab was typed or pasted into the file, often from a web page or a word processor | Replace tabs with spaces in your editor, then run the linter again |
| A value that looks like text comes back as a number or boolean | The value is unquoted and matches a YAML 1.1 scalar pattern | Quote the value, then load the file again and check the type of the returned data |
| A key appears with an empty value in the loaded data | The value is on the wrong line, indented under a different key, or missing after the colon | Compare the indentation of the key with its siblings, and move the value to the correct level |
| Ansible reports that a file is not a valid YAML document | The file starts with text other than a mapping or list, or has a stray character before the first key | Open the file in a plain text editor, delete any stray characters at the top, and confirm the first line is a key or a document marker |

## Resources

- [YAML Specification home](https://yaml.org/): the official site for the YAML language and its versions.
- [Ansible Documentation](https://docs.ansible.com/): the official reference for Ansible, including YAML syntax guidance for playbooks and inventories.
- [OWASP](https://owasp.org/): the Open Worldwide Application Security Project, for secure configuration and secrets handling.
