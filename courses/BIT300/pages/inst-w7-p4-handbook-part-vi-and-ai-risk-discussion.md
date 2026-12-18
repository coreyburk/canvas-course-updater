---
template: instructor
title: Instructor Notes - Week 7 | Page 4 - Handbook Part VI Reading and the AI Risk Discussion
week: Week 7 - Security and the AI Pipeline Lab
---

## Learning Objectives

- Summarize the security and compliance themes in Part VI of The DevOps Handbook in the student's own words.
- Name the checks a reviewer must make before approving AI-generated code or pipeline changes.
- Explain why a human approval gate is an independent check and not a formality, using the course's approval design.
- Connect a classroom discussion of AI-generated changes to the approval step in the AI pipeline lab without supplying model answers.
- Describe how security work can be built into daily delivery rather than added as a separate review at the end.

## Key Teaching Points

- Part VI of The DevOps Handbook covers security and compliance. Its central idea is that security work belongs inside the delivery flow, not in a gate that only security staff pass through at the end.
- The Handbook treats security checks as automated tests and as shared work across development, operations, and security. Each group owns part of the control.
- Compliance evidence should be a by-product of normal work. A record created by the pipeline is stronger than a report written after the fact.
- AI-generated code is a proposal. It needs the same review as code written by a teammate, and it may need more attention to scope, because the author cannot explain its choices.
- A reviewer must check what the change does, what it touches beyond the request, and whether it weakens any control.
- An approval gate is a control only when the approver reads the change and is a different identity from the proposer.
- A clean-looking AI change can still remove a gate, widen a permission, or pin a tag to a moving target. Those are the checks students should learn to make.
- The discussion ties the reading to the lab: the same questions a reviewer asks in the discussion are the questions the approval gate exists to support.
- The discussion has no single right answer. Students should support each claim from the reading or from their own lab work.

## Lecture Content: Part VI Security Themes in Paraphrase

Part VI of The DevOps Handbook brings security and compliance into the same flow as the rest of delivery. The reading's argument, in plain terms, is that a team that waits until the end of a release to ask security questions will find problems late, when they are expensive to fix. The alternative is to put checks into the pipeline so that each change is tested for security as it is tested for function.

The reading also argues that security is not one team's job. Development writes the code and chooses the dependencies. Operations runs the systems and holds the access. Security defines the risks and checks the controls. The control works best when each group knows its part and the pipeline records what each one did.

The third theme is evidence. The reading describes compliance as a need for records of what was checked and approved. Where those records come from the work itself, they are more reliable than a report assembled for an audit. This connects the Security lab's evidence habits and the governance work in Week 10.

> **Teaching note:** Students often read security chapters as a list of forbidden actions. Redirect them to the question the reading asks: at which step does each check run, and who acts on its result? Students who can answer that have understood the chapter.

## Lecture Content: Security as Shared Work

Start the class with a simple question: when a change breaks a security control, whose problem is it? Expected answer: the team's, not one person's. Use that answer to introduce the reading's shared model. The developer who adds a dependency, the operator who grants a permission, and the approver who signs off on a deploy each hold part of the control.

Teach the handoff points. A handoff is where one group's work becomes another's responsibility, and it is where controls most often fail. A dependency added by a developer without a scan has passed a handoff with no check. A permission granted for a short task and never removed has passed a handoff with no review. Students should be able to name at least two handoffs in a pipeline they know.

Tie this to the course's own pipeline. The test stage, the scan, and the approval gate are each owned by a different person or role. If a student cannot say who would act on a failed scan, the control has no owner, and an unowned control is weak.

## Lecture Content: What a Reviewer Must Check Before Approving AI-Generated Code

This section is for discussion. The checklist below is a set of questions that a reviewer asks. It is not an answer key for the AI pipeline lab, and students should build their own version from the proposal they receive.

Scope. Does the change touch only what was requested, or does it change other stages, files, or settings? AI tools often make helpful extra edits. Each one is a change the reviewer must justify or remove.

Permissions. Did any permission widen? Did a token gain a scope, or did a job gain access to an environment it did not use before? A widened permission is the most common unsafe change in a pipeline proposal.

Secrets. Does the change add a literal value, a new environment variable carrying a secret, or a logged value? A secret in the diff is an exposure, even if the change is later reverted, because the diff is in history.

Pins and sources. Does any image or package now use a moving tag such as latest, or a source the team has not used before? A pin that moves under the team without notice is a control weakened quietly.

Gates and tests. Did the change remove, skip, or move an approval wait? Did a test step gain a setting that lets failures pass? A gate removed in a diff that looks like a refactor is the highest-risk change to catch.

Network and downloads. Does a script now download code or call a service at run time? Each such call adds a dependency the reviewer did not approve.

Logic. Does the YAML parse as the author intended? A wrong indent or condition can change which steps run. The reviewer reads the file as the pipeline will read it.

Identity. Who is the author, and who is the approver? If they are the same identity, the review does not count as an independent check.

> **Teaching note:** A common misconception is that AI output is correct because it is fluent and well formatted. The reviewer's job is to check the change against the rules, not the prose around it. Students who review the description and skip the diff have made the most common mistake in this lab.

## Lecture Content: Tying the Discussion to the Approval Gate

The approval gate in the lab is where a person decides whether a change can deploy. The discussion gives students the questions that person should ask. The gate gives the question a place in the pipeline.

Make the connection explicit. Ask students which of the checklist items the approver can see from the gate's screen, and which require opening the diff. Expected answer: the approver can see the run, the author, and the pending deploy, but not necessarily the full diff unless the platform shows it or the reviewer opens it. The point to draw out is that the gate is only as good as the review behind it. A gate that shows an approval button and no review is a formality.

Then ask about permission limits. If the AI session could approve its own proposal, the gate would check nothing. The lab's design separates the proposer and the approver, and the discussion should explain why the separation matters, not only that it exists.

Close the discussion by asking what the reviewer would write in the approval record. Expected answer: a short note naming the checks made, any change requested, and the identity that approved. The point to draw out is that the record is evidence in the Week 10 governance work, not only a click.

Do not give students a model answer for the lab's approval, the specific unsafe change they will find, or the wording of their permission note. Those are the graded work. The discussion can use a different sample change with its own answers, and the instructor should keep that sample separate from the lab file.

## Classroom Exercises

**Exercise 1: Review a fictional AI change.** Give students a short fictional pipeline diff written for this discussion, not the lab's file. Include one change that looks helpful and widens a permission, and one change that pins a tag to a moving target. Ask students to list what they would check, what they would reject, and what they would ask the proposer to fix. Expected answer: the widened permission is rejected unless a step needs it, the moving tag is replaced with a pin, and the reviewer asks for a note on each change. The point to draw out is that the helpful-looking change is the one most likely to get through unread.

**Exercise 2: Which control would have caught it.** Ask students to name a control for each of three incidents described in one line each, such as a secret in a diff, a gate removed in a refactor, and a dependency added with no scan. Expected answer: a secret scan on the diff, a required approval on the deploy environment that the proposer cannot change, and a scan on the image before publish. The point to draw out is that each risk has a control at a specific step, and a control at the wrong step catches nothing.

## Lab Setup and Scaffolding

Students should read the assigned Part VI material before the AI pipeline lab's approval step is introduced in class. The reading gives the shared-work and evidence vocabulary the approval step uses.

The discussion needs the sample diff prepared in advance. Keep it in the instructor folder, not in the lab repository, so students do not receive it as part of their lab copy.

Trouble spots. Students who have not read the material often answer with general security advice. Redirect them to the specific handoff or control in the question. Students who have read it may quote it too closely. Redirect them to a paraphrase, and remind them of the course's limit on quotation.

## Dependencies and Interactions

The discussion depends on the Security lab's least-privilege and secrets ideas, the pipeline's test stage, and the approval gate that the AI pipeline lab configures. It depends on the institution's data policy only in the sense that Track B students discuss the same review questions without tool access.

It feeds the Week 10 governance mapping lab and the AI decisions section of the decision memo. The approval record and the reviewer's note are the evidence those assignments use.

The follow-on course owns the deeper work on signing artifacts and securing cluster access. This discussion stays with the pipeline and the review.

## Security Considerations

The security risk in this discussion is that students treat AI output as trusted because it is fluent, and approve it without reading the diff. The control is the checklist and the separate approver. The discussion should make students state, for any change, which check they ran.

A second risk is a student who pastes a real secret or a real hostname into the discussion or a tool to ask for help. Treat that as an exposure and follow the rotation steps from the Security lab. Remind students at the start of the discussion that sample values only are allowed.

A third risk is over-trusting the reading. The Handbook describes a way of working, and a team still needs its own controls, owners, and records. Teach the reading as a set of ideas to apply, not as a checklist that makes a pipeline secure.

## Modern Context

The reading was written before AI coding tools were common in delivery pipelines, but its central ideas still apply. Security checks belong in the flow, owners must be named at each handoff, and evidence should come from the work. Those ideas now apply to AI-generated changes with more force, because a proposal can be large, fluent, and wrong in a way that is hard to see at a glance.

What has changed is the speed at which proposals arrive and the need for a reviewer who reads the diff rather than the description. What has not changed is the need for an independent approver and a record of what was checked.

Years matter here. Discussions of AI in software delivery became common from about 2023, and the practices are still settling. Avoid claims about specific AI tool behavior, because those features change quickly.

## What's Current

- **Security in delivery flow:** The Handbook's approach of putting security checks into the pipeline is now standard practice in mainstream DevOps teams.
- **AI-generated code review:** Teams now review AI proposals with the same discipline as human changes, with extra attention to scope and permissions. Practices are still changing.
- **Compliance evidence from pipelines:** Pipeline records of checks and approvals are increasingly accepted as evidence, when they are complete and tied to a specific change.

## Reference Links

- https://docs.github.com/
- https://www.nist.gov/cyberframework
- https://owasp.org/
- https://docs.docker.com/
- https://git-scm.com/doc
