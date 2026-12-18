---
template: instructor
title: Instructor Notes - Week 7 | Page 3 - The AI Pipeline Lab and the Track A Sandbox
week: Week 7 - Security and the AI Pipeline Lab
---

## Learning Objectives

- Explain how the AI pipeline lab supports course outcome 5 and what students must evaluate before an AI-generated pipeline change is merged.
- Describe the Track A Docker sandbox in plain terms and state the security reason for each restriction.
- Name what the sandbox does not protect against, and the control that covers each gap.
- State when Track B applies and what changes for students who use it.
- Apply the data rule to a sample pipeline file and identify what must be replaced before the file goes to any tool.

## Key Teaching Points

- Outcome 5 is hands-on experience with varying DevOps applications and toolsets used within the enterprise. The AI pipeline lab is the Week 7 evidence for it: students evaluate an AI-generated pipeline change before merge and apply approval gates and permission limits.
- The task is the same on both tracks. A student asks an AI tool for a change, reviews the proposal, finds at least one error or unsafe change, fixes it, and adds a required approval gate before anything deploys.
- The tool's permissions are the first control. The approval gate is the second. Neither alone is enough.
- The Track A sandbox is a Docker container that mounts only the lab repository. Nothing else on the laptop is visible to it.
- The sandbox limits what the tool can see. It does not stop the tool from sending what it can see to its service.
- The tool can edit the pipeline file inside the repository, so the approval gate must be a setting outside the repository.
- An approval is a control only when it comes from an identity other than the one that asked for the change.
- The data rule applies on every track: no student or institutional data, and sample configurations only.
- Track B, the chatbot with a pasted sample file, is the fallback if the data policy does not approve the tool.

## Lecture Content: What the AI Pipeline Lab Shows

The lab has two halves. The first is evaluation: the student reads what an AI tool proposed, tests it, and decides whether it is safe to merge. The second is control: the student shows that the proposal could not reach production without approval, and that the tool held no more permission than the task needed.

The evaluation half is the reviewer's job. A proposal is not finished because it looks correct. The student checks it against the course's own rules: pinned versions, no secrets, a test stage that still runs, a deploy step that still waits for approval, and no widened permissions. The student should find at least one error or unsafe change. Do not tell students a problem exists. Ask them to show how they checked.

The control half is the sandbox and the gate. The student records the proposed diff unedited and the commands the tool ran. The gate screenshot shows the deploy waiting. Together these show that the tool proposed, a person reviewed, and nothing deployed without approval.

> **Teaching note:** Students often read "AI-generated" as a reason to be careful and "AI-approved" as a reason to relax. Both are wrong. The question is whether the reviewer read the change, and the approval record shows that.

## Lecture Content: The Track A Sandbox in Plain Terms

Track A runs Claude Code in a Docker container built from a small image with Node.js and the Claude Code command-line tool. The student starts the container with one folder mounted from the Mint VM, the lab repository, and nothing else.

Each restriction has a security reason:

- **One mounted folder.** Only the lab repository is shared in. SSH keys, cloud credentials, environment files, and the home directory stay unreadable to the tool. A tool cannot leak a key it cannot read.
- **No home directory.** Most laptop secrets live in the home directory, so keeping it out removes the largest source of accidental exposure.
- **Login kept in a Docker volume.** The Claude sign-in lives in a named volume, not in the lab folder. The student signs in once. The trade-off is covered below, because the login is still a credential inside the container.
- **No privileged mode.** Privileged mode gives the container much of the host's power, which defeats the isolation.
- **No Docker socket.** Anything with access to the socket can start containers with host mounts, which is root-equivalent on the host. This is the most important restriction in the design. Students must not add it to fix an error.
- **Non-root user.** The container runs as the image's non-root user. This limits what a process inside can change. It is a limit, not a boundary on its own.
- **Pinned base image.** A specific tag, not latest (node:22-bookworm-slim in the sandbox design), so the tool's environment does not change under the student without notice.
- **Removed after use.** The run command removes the container on exit, so no container state lingers. The repository stays on the host.
- **Deploy happens elsewhere.** The AI session does not deploy. The pipeline deploys after approval. The tool never holds the deploy credential, and the deploy target is unreachable from the container.

The sandbox setup includes a check: from inside the container, list the lab folder, list the SSH directory, and list the home area. The repository should appear and the keys should not. A student who sees keys must stop and tell the instructor.

> **Teaching note:** Do not present the sandbox as a boundary against a determined attacker. It is containment for mistakes and casual misuse. A container shares the host kernel, and container escapes are a real class of bug. Say so, so students do not treat the sandbox as a place to keep anything sensitive.

## Lecture Content: What the Sandbox Does Not Protect Against

**Network access.** The container has internet access because the tool must reach its service. The tool can send any text it reads from the lab folder to that service. The control is the data rule: no secret, no student data, and no real hostname goes into the lab folder.

**A credential the student gives the container.** The lab rules forbid it, and the session log is reviewed for it. A common path is cloning with a token in the URL, which writes the token into the repository's configuration file inside the mounted folder. The control is to clone with a plain HTTPS address and use the host's credential helper, and to check the configuration file before starting a session.

**The Claude login.** The login sits in a named volume the tool can use. The control is that the login is the student's own account and is not shared. The student signs out and removes the volume when the course ends.

**The tool editing the pipeline itself.** The sandbox controls where the tool can write, not what the pipeline file says. The tool can change the deploy step, remove the gate, or widen a permission inside the repository. The control is a required-reviewer setting on the deploy environment in the hosted platform, which the tool cannot edit from the lab folder. Students must understand that the gate is a platform setting, not a line in a file.

**The approver being the proposer.** If the student is both the repository owner and the approver, the approval records a click, not a review. An approval counts only when an identity other than the proposer gives it.

## Lecture Content: Approval Gates and Permission Limits

The approval gate is a wait on the deploy step. The pipeline reaches the step, stops, and waits until an approver acts. Configure it on the deploy environment so the wait applies whatever workflow file the tool changed.

Permission limits are the other half. The AI session has write access to the lab folder and nothing else. It holds no deploy credential and cannot approve its own change. A change to the pipeline goes through a pull request, and the proposal and the approval carry different identities.

Students write the permission note the deliverables ask for: what the AI was permitted to change, and what it was not. A useful note lists the files the tool could write, the credentials it could not reach, the actions it could not take alone, and the approval it needed before deploy. The grader checks that the note matches the evidence.

## Lecture Content: The Track B Fallback and the Data Rule

Track B is the chatbot fallback. It applies when the institution's data policy does not approve student use of a third-party AI tool. The task is the same. The student uses an interactive chatbot, pastes only the sample pipeline file, and receives a suggested change in text. The student applies the change by hand and logs each edit. The tool has no file access, so the sandbox section does not apply. The gate, the permission note, and the evidence deliverables stay the same. A student whose tool is not permitted uses Track B for the task.

The data rule applies on both tracks. No student or institutional data goes into any tool. The sample file must have no secrets, no real hostnames, no real IP addresses, and no account names from institutional systems. Before a file goes to a tool, the student replaces those items with placeholders and notes the replacement in the log. A student unsure whether a value is real treats it as real.

> **Teaching note:** Students sometimes paste a whole config file because it is faster. The data rule is the reason to stop them. A sample file with placeholders is enough for the lab, and the placeholder step is itself a useful habit.

## Classroom Exercises

**Exercise 1: Find the unsafe change.** Provide a fictional pipeline diff, not the lab's file. Include one change that widens a token permission, one that removes a required wait, and one that pins a tag to latest. Ask students to list each change, state why it is unsafe, and state what they would require before merge. Expected answer: each change is unsafe for a stated reason, the fix restores the narrower or safer setting, and the gate is checked after the fix. The point to draw out is that the reviewer reads the whole diff, not only the part the AI described.

## Lab Setup and Scaffolding

Students need the lab repository from earlier in the course, a working Docker engine on the Mint VM, a Claude account, and the secrets and permission ideas from the Security lab. The repository is cloned into the lab folder with a plain HTTPS address, not one with a token in it.

Trouble spots, taken from the sandbox troubleshooting steps. A permission error from docker usually means the user is not in the docker group. The fix is the group change taught earlier, not a privileged run. A login that repeats each time points to a missing volume in the run command. A container with no internet access points to the VM's network adapter setting. An empty repository inside the container points to a wrong path in the mount. If the container user cannot write to the mounted folder, check whether the host folder's owner has a different numeric ID, since an ownership fix may be needed.

The course plan allows Codex or AGY for students who already have access, but the sandbox design covers Claude Code only. Any other tool needs its own container design before the lab names it.

## Dependencies and Interactions

This lab depends on the Security lab's least-privilege and approval ideas, the pipeline with a test stage, the pinned image work, and the repository discipline from earlier in the course. It depends on the institution's data policy. Its permission note and approval record feed the AI decisions section of the Week 10 decision memo.

## Security Considerations

The main risks are a tool with more access than its task needs, a deploy path the tool can reach, a credential placed in the lab folder, an approval given by the proposer, and a student who adds the Docker socket or the privileged flag to fix an error. Each has a control: the mount rule, the no-socket rule, the data rule, the separate approver, and a check that the run command matches the setup steps exactly.

The sandbox limits what the tool can see. It does not limit what the tool sends to its service, and it does not stop the tool from changing the pipeline file. The data rule covers the first case and the gate covers the second. Teach both, and say which control covers which risk.

Mistakes that weaken security include copying a token into the repository's configuration, adding a home-directory mount to fix a missing file, running the container as root to avoid a permission error, and merging a proposal the student has not read line by line.

## Modern Context

AI coding tools now run commands, edit files, and call services for the developer. Teams adopt them quickly, and the risk is that a tool gets more access than the task needs. The design in this lab, limiting the mounted folder, separating the approver, and keeping the deploy credential out of reach, reflects current practice for agentic tools. What has not changed is the review habit: a reviewer still reads the change, and a gate still needs an independent approver.

## What's Current

- **Agentic coding tools:** Tools now read files, run commands, and edit repositories. Their permission settings change often, so permission claims about a tool should be checked against its current documentation.
- **Approval gates for automated change:** Required reviewers on deployment environments are a common control. The approver must be independent to count.
- **Data policies for AI tools:** Institutions set their own rules for student use, and the data policy decides which tools students may use.

## Reference Links

- https://docs.docker.com/
- https://docs.github.com/
- https://www.nist.gov/cyberframework
- https://owasp.org/
- https://git-scm.com/doc
