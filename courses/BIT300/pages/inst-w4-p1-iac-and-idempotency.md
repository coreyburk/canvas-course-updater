---
template: instructor
title: Instructor Notes - Week 4 | Page 1 - Infrastructure as Code and Idempotency
week: Week 4 - Configuration Management
---

## Learning Objectives

- Explain how undocumented manual change produces configuration drift, and why drift is a control failure as well as an operations nuisance.
- Distinguish imperative configuration (step by step) from declarative configuration (describe the end state), and state the trade-off of each.
- Explain idempotency and decide whether a given task is idempotent by running it twice and reading the result.
- Argue, from measured data, where automation's setup cost pays back against a manual process.
- Run the Manual vs Automated group timing exercise so that every group produces comparable timing data.

## Key Teaching Points

- Manual change does not scale. Each server accumulates its own history, and that history lives in people's heads or in shell history nobody reads.
- Drift is the gap between what the documentation says a machine runs and what it actually runs. It grows silently, one undocumented change at a time.
- An undocumented change is an unapproved change. Teach drift as a control failure, which matters for the governance work in the final week.
- Imperative configuration records how to get somewhere. Declarative configuration records where the system should end up.
- Ansible's modules are mostly declarative, but a shell or command task is imperative. Teach that difference explicitly.
- Idempotent means that running the same definition again makes no new change when the system already matches it.
- Idempotency is a property of each task, not of the tool. A tool will run a non-idempotent command without complaint.
- Automation has an up-front cost in time and design. The lab lets students feel that cost and then see it pay back.
- Version-controlled definitions give infrastructure the review, history, and rollback that Git gives code.
- The "100 servers" and "server drift" questions frame this session. Return to them at the end.

## Lecture Content: Why Manual Configuration Fails at Scale

One administrator configuring one server by hand works well enough. The method starts to fail when the same work has to happen on ten machines, and fails badly on fifty. Each manual session introduces small differences: a package installed from a slightly different source, a file edited in one place and not another, a setting changed during an incident and never reverted. None of these is large on its own. Together they produce machines that look alike from a distance and behave differently under load.

Three failure modes show up again and again. The first is drift, where the running configuration moves away from what the team believes it is. The second is undocumented change, where the fix that worked during an outage lives only in one person's memory. The third is the snowflake server, a machine nobody dares rebuild because nobody knows how it was built. Documentation does not solve any of the three. A runbook written once goes stale on the next change.

Configuration management addresses this by making the definition of the system the thing people edit, and by letting a tool apply it. The definition is text, so it can be reviewed, versioned, and copied. The tool checks each machine against the definition and changes only what differs. That last part separates configuration management from a bash loop, and it is the part students most often miss.

> **Teaching note:** Ask each student to name the last time they changed a setting on a machine and did not write it down. Most can answer. Their answers are the drift starting point.

## Lecture Content: Imperative Versus Declarative

An imperative approach lists the steps in order: install this package, write this file, start this service, enable it at boot. Shell scripts are imperative. Imperative work is easy to read and fits one-off jobs. Its weakness is that each step assumes the state the previous run left behind. Run the script a second time and those assumptions may no longer hold.

A declarative approach states the end condition: this package is present, this file contains these lines, this service is running and enabled. The tool works out which steps reach that state from wherever the machine is now. Declarative work is safer to repeat and easier to review against a policy. Its weakness is that the steps are hidden, so a student who has never seen the underlying command can be surprised by what the tool does.

Ansible sits in the middle. A playbook is an ordered list of tasks, which feels imperative, but most tasks call modules that declare a state. Tasks that call a command or shell module are imperative in the full sense. Saying "Ansible is declarative" without qualification gives students a false sense of safety.

> **Teaching note:** Run the scripting-versus-declarative discussion with two versions of the same end state. Expected answer: the declarative version is the one to run twice, because it changes only what differs. Then show a shell task inside a playbook and ask whether it has the same property. It usually does not.

## Lecture Content: Idempotency With a Worked Example

Use a sample that is not from the lab. Suppose a sample configuration file needs one line that sets a home directory variable. An imperative approach appends the line with a shell redirect. Run it once and the file gains one line. Run it three times and the file gains three identical lines. The second and third runs changed the system, so the command is not idempotent.

The declarative version uses the lineinfile module with a path, a pattern that matches the existing line, and the desired line. The first run adds or replaces the line and reports a change. The second run finds the line correct and reports no change. Have students run both versions twice and read the PLAY RECAP each time. A changed count of zero on the second run is the evidence of idempotency.

Directory creation follows the same logic. A plain mkdir fails on the second run because the directory exists. An idempotent approach uses a module that declares the directory should exist, or the mkdir -p form. The second run should be boring.

> **Teaching note:** Students often equate "the playbook ran without errors" with "the playbook is idempotent." Make them run the same playbook twice and read the changed count before they answer any question about idempotency.

## Lecture Content: The Manual Versus Automated Lab

The Manual vs Automated lab is a graded group exercise. Its purpose is not to teach one tool. It makes the cost of a manual process visible, measured per phase, and compares it with the time to automate the same work. The scenario concerns manual handling of DHCP and MAC address entries across a phased deployment. Students should finish with a number they can defend, not an impression.

Most groups lose their timing data in the setup. Facilitate it in four steps. First, assign roles: an operator, a timer, a recorder, and a checker. Rotate the operator between phases so one student does not absorb all the work. Second, agree on a timing definition and write it on the board: a phase starts when the first command or entry is made and stops when the verification step passes. Third, have groups record time per phase, not only a total, because the phase data shows where the manual process slows down. Fourth, when groups finish at different speeds, have finished groups check another group's recording rather than starting the automation early. Early automation spoils the comparison.

Do not add errors or interruptions to the scenario unless the lab includes them. End with a debrief: where the break-even point falls, what changes at fifty servers, and who else could run the work once it is automated.

> **Teaching note:** The exercise produces a number, and students will want to argue about it. Ask them to state the assumptions behind it. A defensible estimate with stated assumptions earns more credit than a precise-looking figure with none.

## Classroom Exercises

**Exercise 1: The 100 servers question.** Ask how the class would configure 100 identical servers. Expected answers move through three stages: a loop of commands over SSH, the realization that the loop cannot tell whether a server already matches, and then a configuration tool. Finish by asking who keeps the script current when the standard changes. Draw out that the script is also a document, and it goes stale unless someone owns it.

**Exercise 2: Scripting versus declarative.** Show two versions of the same end state for a sample package and a sample file. Ask which one students would run twice without worry, and which one they would review for a policy audit. Expected answer: the declarative version is safe to repeat and its end state is easier to check. Then show a shell task inside a playbook and ask whether it has the same property.

**Exercise 3: Discussion 2 facilitation (Chapters 7-16).** The graded prompt for this week is:

*Brent is treated as the bottleneck because every urgent request routes through him. Is Brent the problem, or is the system that sends all the work to him? Tell us what you would change first, and explain what your answer says about where constraints come from.*

The discussion is graded on one initial post and two peer replies. Post the prompt at the start of the week. The initial post is due midweek and replies are due end of week. A strong post separates the person from the routing, names what would happen to the constraint if the work were automated, split, or made visible, and does not judge Brent's character. Students may draw on the Manual vs Automated timing as a measured example of a bottleneck. Do not add a new prompt.

## Lab Setup and Scaffolding

**Prerequisites from earlier weeks.** Each laptop needs the Linux Mint control node and the Ubuntu Server target from the Week 1 setup, with key-based SSH working from Mint to Ubuntu and snapshots taken before lab changes. Students need the Git repository from the Group Git lab for any playbooks they write. If key login from Week 1 is broken, fix it before the session starts.

**Manual vs Automated (graded group lab).** The most common trouble is unbalanced groups, where one student does all the typing. Set roles before timing starts. The second is inconsistent timing definitions across groups; write the definition on the board. The third is a group that cannot finish in the session. Plan for the phase data to be complete even if the automated comparison is not, and state the remaining work as homework.

**Ansible Setup and Ansible Playbooks.** These labs come next and depend on this week's concepts. Keep the idempotency demonstration available so students can compare it with their own runs. Do not run the lab's required steps for students.

**Environment.** Confirm the Mint and Ubuntu VMs can reach each other. If campus networking blocks the bridged setup, use the NAT Network fallback from the course plan.

## Dependencies and Interactions

This week depends on SSH key login and snapshots from Week 1, and on the Git workflow from Week 3, where students learned branches, commits, and .gitignore. Playbooks committed to the repository inherit those practices: review, history, and a rule that secret files stay out of the repository.

This week also sets up later work. The drift idea returns in the OpenTofu lab, where students detect and correct a manual change to a container. The governance lab at the end of the course treats an unrecorded change as evidence of a control gap.

Configuration management also affects security directly. A configuration tool applies the same mistake to every machine it touches, so the review step matters more, not less. The PLO3 security thread runs through SSH hardening and Ansible Vault on later pages.

## Security Considerations

- **Undocumented change is an unapproved change.** Present drift as a security problem. A manual change nobody recorded may have weakened a setting that a later audit would catch.
- **Automation repeats mistakes at scale.** A playbook with an insecure setting applies that setting to every host. Automated does not mean reviewed or secure.
- **Review the definition, not only the run.** A successful run proves the machine matches the definition. It does not prove the definition is safe. Branch protection and pull request review from Week 3 catch a bad definition before it runs.
- **Use sample data only.** Manual timing scenarios should use sample addresses and sample accounts, never real credentials or hostnames.

## Modern Context

Infrastructure as code is standard practice, and drift is still the problem it was in the early configuration-management years. What has changed is where definitions live and how often machines are rebuilt. Teams that rebuild from images rarely patch in place, which reduces drift but moves the risk into the image build. Teams that manage long-lived fleets still rely on configuration tools, which is the case Ansible addresses. Keep the teaching neutral about which pattern wins. The durable lesson is that a reviewed definition and a machine that matches it are both required.

## What's Current

- **Configuration management:** Agentless tools that connect over SSH, such as Ansible, remain common for existing fleets, alongside image-based and container-based approaches.
- **Declarative infrastructure:** Declarative definitions for machine configuration and for cloud or container infrastructure are the norm in current documentation and job postings.
- **Idempotency as a review criterion:** Teams commonly require tasks to report changes accurately and to support check-mode runs before approval.
- **Drift detection:** Plan-before-apply workflows and periodic drift checks are standard in infrastructure tools.
- **Immutable infrastructure:** Rebuilding from a versioned image instead of patching in place is an accepted alternative.
## Reference Links

- [Ansible documentation](https://docs.ansible.com/)
- [OpenSSH project](https://www.openssh.com/)
- [YAML specification home](https://yaml.org/)
- [Git documentation](https://git-scm.com/doc)
