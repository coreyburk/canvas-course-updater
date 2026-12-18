---
template: instructor
title: Instructor Notes - Week 4 | Page 2 - YAML for Automation
week: Week 4 - Configuration Management
---

## Learning Objectives

- Read and write YAML mappings, lists, and nested structures that an Ansible playbook uses.
- Identify the YAML rules that cause most automation failures: indentation, spacing, lists, quoting, and booleans.
- Diagnose a broken YAML file by reading the parser's error location and checking the structure around it.
- Explain how the YAML quiz inside the Ansible Setup lab checks the same rules this page teaches.

## Key Teaching Points

- YAML structure is defined by indentation. A wrong indent does not only look untidy; it changes what the file means.
- Indent with spaces only. Tab characters are not allowed for indentation in YAML, and many editors insert them without warning.
- A key and its value are separated by a colon followed by a space. A colon with no following space is a common silent error.
- A list item starts with a dash and a space, and every item in one list must start at the same indent.
- Quote any value that starts with a character YAML reserves, and any value that contains a colon followed by a space.
- Quote Ansible variable expressions. A value that begins with a brace is read as a mapping unless it is quoted.
- Booleans are a trap. Use true and false, because older YAML rules also read yes, no, on, and off as booleans.
- Quote file modes such as 0644. An unquoted leading zero can be read as an octal number, not as the text the student typed.
- A parser error gives a line number. The real mistake is often on the line above it, in the indentation of a parent key.
- YAML syntax is checked by a parser before Ansible does anything. A file that does not parse never reaches a host.

## Lecture Content: The Structure You Need to Read Playbooks

YAML represents data with three shapes. A mapping is a set of key and value pairs, written with a colon after each key. A list is an ordered set of items, each written after a dash. A nested structure places a mapping or list under a key, and indentation shows which items belong to which parent. Playbooks use all three. A play is a mapping. Its tasks are a list. Each task is a mapping that may hold a nested mapping of arguments for a module.

Teach these shapes with a small sample that has nothing to do with the lab, such as a made-up inventory of sample hosts with two groups and a list of packages for each group. Show the sample on screen and ask students to point to the parent of each item. Most errors in later work are a student pointing at the wrong parent. Once students can name the parent of any line, the rest of YAML follows.

Keep the sample short. Two levels of nesting is enough for this week. Students who meet a deeper structure in the lab can read it by applying the same question: what is this item's parent?

> **Teaching note:** Have students draw the nesting as boxes on paper before they read a file in an editor. Drawing the parent relationships exposes indentation mistakes that the editor's colored text hides.

## Lecture Content: The Rules That Cause Most Failures

**Spaces only.** YAML does not allow tab characters for indentation. Many editors and terminals insert tabs when a student presses the Tab key or pastes text from a web page. The parser reports an error that does not say "tab", so students search for the wrong problem. Set the editor to insert spaces, and check any pasted block for tab characters before running it.

**Key and value spacing.** A key, a colon, and then one space, then the value. A missing space after the colon may still parse in some cases, but it produces a different value or an error once the line is part of a larger structure. Teach the habit of always writing the space.

**Lists.** A dash and a space begin each item. Items in the same list must align. A common failure is a list item indented one level deeper than its siblings, which turns it into a child of the previous item.

**Quoting.** Plain text needs no quotes, but some values must be quoted. Values beginning with characters such as brace, bracket, asterisk, ampersand, exclamation mark, percent sign, at sign, or backtick need quotes. A value containing a colon followed by a space needs quotes. An Ansible variable expression needs quotes because it begins with a brace. Teach a single rule: when in doubt, quote a string. Quoting a string that did not need it does no harm.

**Booleans.** Use true and false. Some parsers that older tools use read yes, no, on, and off as booleans, so a value a student meant as text can become a logical true or false. Ansible documentation uses true and false, and students should copy that style.

**File modes.** A mode such as 0644 should be written as a quoted string. Unquoted, it can be read as a number in base eight, and the permissions applied may not be the ones the student intended.
> **Teaching note:** The rule students resist most is quoting, because the unquoted version usually works. Show a case where the unquoted version fails only after a variable is substituted, so they learn that "it works now" is not evidence the file is correct.

## Lecture Content: Broken-File Troubleshooting Exercise

Show a short broken YAML file on the screen. Write it yourself, using sample names, and keep it under about fifteen lines. Plant three or four errors that match the rules above: one tab, one missing space after a colon, one list item indented under the wrong parent, and one unquoted variable expression. Do not use a lab file for this, and do not show a file a student will submit.

Ask students to find the errors in pairs. Have them predict the line the parser will report before they run a check. Then run the parser or a linter and compare.
Do not rely on memorized error text, because the wording varies between tools and versions.

After the file is fixed, ask students which error was hardest to see and why. The usual answer is the one that parsed without complaint but produced the wrong value, such as a boolean or an octal mode. That is the failure to watch for in the lab.

## Lecture Content: The YAML Quiz Inside Ansible Setup

YAML is not a standalone lab in this course. Its syntax practice sits as a quiz section inside the Ansible Setup lab and is graded as part of that lab. The quiz is auto-graded and checks the rules on this page: structure, indentation, lists, quoting, and booleans. Its purpose is formative. It gives students a checkpoint before they write playbooks, and it catches syntax habits early, when the cost of a mistake is low.

Do not write quiz questions, answer choices, or answer keys in these notes or in any student-facing material. The quiz is built and reviewed separately in Canvas. As the instructor, read the quiz before the lab opens and confirm that every topic it covers is taught on this page. This week's attendance question on indentation covers the same concept students need for the quiz, so the attendance item and the quiz reinforce each other.

When students fail the quiz section, the useful response is to ask them to explain the rule they broke, not to tell them the answer. A student who can name the parent of a line and explain why a value was quoted will pass on a retry without guessing.

> **Teaching note:** Expect students to look for the answer in the lab instructions rather than in the reading. Point them to the structure exercise on this page as the place where the rules are practiced.

## Classroom Exercises

**Exercise 1: Name the parent.** Show a sample nested structure with five or six lines and ask students to name the parent of each item in turn. Expected answer: each item's parent is the nearest line above it with less indentation. Stop when students can do this without hesitation.

**Exercise 2: Fix the broken file.** Use the sample file from the troubleshooting section. Students work in pairs, predict the error line, run the check, and fix the file. Expected answer for the tab and the colon problems: the parser flags the line, but the real cause is the indentation of the parent key. Draw out the habit of checking the line above.

**Exercise 3: Same value, different meaning.** Show two lines that look nearly identical, one with a quoted value and one without, and ask what each produces after a variable is substituted. Expected answer: the unquoted expression is read as a structure rather than a string, and the substitution fails or produces the wrong value. The point to draw out is that YAML can parse a file and still mean something other than what the author intended.

## Lab Setup and Scaffolding

**Prerequisites.** Students need a text editor that inserts spaces, and a terminal on Linux Mint where they can run the parser or linter. They should have the Git repository from Week 3 open, because the Ansible Setup lab asks them to keep configuration files in it.

**Ansible Setup (graded lab, includes the YAML quiz section).** The most common trouble is a file that is indented with tabs. Check the editor settings first, before reading the file. The second trouble is a quiz retry where the student has not yet seen the parent rule. Use the exercises on this page rather than rewording the question.

**Ansible Playbooks (graded lab).** A playbook is YAML, so every failure on this page can appear there. Students who pass the quiz section can still make the same errors in a longer file. Remind them that a syntax check runs before the playbook runs, and that a clean check does not prove the playbook does what they intended.

**Trouble spots.** Copy and paste from a web page or a chat window often brings in curly quotes or tabs. Name that cause directly when it appears. Do not fix the student's file for them; show the characters that differ and let the student correct them.

## Dependencies and Interactions

YAML is the file format that carries the configuration-as-code idea from the first page of this week into practice. Idempotent tasks are only as reliable as the parsed values behind them, so a boolean or file mode read wrongly can change the outcome of a run.

The same discipline appears in later labs. GitHub Actions workflows are written in YAML, so a parsing mistake there blocks a pipeline in the same way it blocks a playbook. Jenkins pipeline files use a different syntax, but they reward the same habit of checking structure before a run. Teaching the rules once and reusing them is cheaper than reteaching them each week.

YAML also interacts with security. A file that holds credentials, or that is read by a tool with broad permissions, deserves the same review as code. The next page covers secrets handling in detail, and the quoting habits from this page carry over into variable files.

## Security Considerations

- **Do not put secrets in YAML files in plain text.** A YAML file is easy to read, copy, and commit. Credentials belong in an encrypted store, which the Ansible Vault section of Week 4 covers later.
- **Check the file you run.** A playbook that parses cleanly can still run a command that changes a security setting. Read the tasks, not only the syntax.
- **Boolean mistakes can disable a protection.** A flag that a student meant as true can be read as text or as false. For settings such as firewall or authentication options, this is a security problem, not a formatting one.
- **Permissions in YAML are real.** A file mode written wrong can make a private file readable by other accounts. Students should verify the mode on the target after a run.
- **Do not paste untrusted YAML.** Students sometimes copy example playbooks from forums or AI chat output. Review every line before running it on a lab host, and check it for secrets and unexpected commands.

## Modern Context

YAML is the common format for configuration files across current tools: configuration management, container orchestration, and continuous integration all use it. It is also known for its error-prone rules, and the same few mistakes appear across all of those tools. Teach the rules as portable skills rather than as an Ansible detail.

Several tools now check YAML and playbook style before a run, and many teams run those checks automatically in a pipeline. Students will see that practice in later weeks. The core rules have not changed much in years; what has changed is the expectation that a file is linted before it is merged.

## What's Current

- **YAML 1.1 and 1.2:** Parsers differ on booleans and some scalar forms. Quote values and use true and false to avoid the difference.
- **Ansible linting:** Automated linters for playbook style and common errors are standard in team workflows.
- **Parser error reporting:** Error messages point to the line where the parser noticed the problem, which may be below the real mistake.
- **Configuration as code in pipelines:** Structured files are checked in continuous integration before they are merged or run.
## Reference Links

- [Ansible documentation](https://docs.ansible.com/)
- [YAML specification home](https://yaml.org/)
- [Git documentation](https://git-scm.com/doc)
