---
template: instructor
title: Instructor Notes - Week 7 | Page 2 - Facilitating the Security Lab
week: Week 7 - Security and the AI Pipeline Lab
---

## Learning Objectives

- Describe the Security lab's sequence of goals at a high level, and explain why the order matters.
- List the evidence a student must produce and explain what each item shows.
- Identify three common failures in the Security lab and state the teaching response to each.
- Check a student's evidence against the lab's goals without supplying the answers.
- Explain why the lab's evidence must never contain a live secret value.

## Key Teaching Points

- The Security lab is a graded lab that maps to outcome 5: apply security and governance controls to a delivery pipeline and document the evidence each control produces.
- The lab covers four controls: secrets management, least privilege, image scanning with Trivy, and an approval gate before deploy.
- The lab's exact steps are not yet written. This page gives the goals and their order. Every command, file name, and screenshot is set when the lab is written.
- The order matters. A student who fixes the image before removing an exposed secret has spent effort on the lower-risk item first.
- Evidence is the grade. A student who makes the control work but cannot show what it did has not met the outcome.
- A scan result is a before-and-after pair. A single report with no change record shows that a tool ran and nothing more.
- Every permission removal should be tested. If the job still passes without the permission, the permission was not needed.
- An approval gate is only a control if the pipeline cannot advance until a second identity approves.
- A secret in a previous commit is still exposed. Rotation is the fix, and the removal in a new commit is only the cleanup.
- Evidence must be redacted. A report, log, or screenshot that shows a live value is itself a new exposure.

## Lecture Content: The Lab Sequence at a High Level

The sequence below gives the goals in the order a student should reach them. The lab will state the steps.

Start with a baseline. The student runs the secret scan across the full history of the lab repository and runs the image scan on the image the pipeline publishes. Both results are saved before anything changes. Without a baseline, the after state has nothing to be compared with.

Next, handle the exposed secret. The student rotates the value, revokes the old one, updates the secret store, and then removes the value from the current files.

The lab must not ask students to publish or share a real credential to create the exposure.

Then narrow the permissions. The student reviews the permissions the pipeline's token and its deploy job carry, removes what no step uses, and reruns the pipeline to show the job still passes. Any step that fails after a removal shows which permission it needed.

Then remediate the image findings. The student pins the base image to a specific tag, updates what the findings require, rebuilds, and rescans. The after report is compared with the baseline, and the student explains each finding that remains with a reason: no fix yet, does not apply to the shipped image, or accepted with a recorded owner.

Last, add the approval gate. The student configures the deploy step to wait for an approval from an identity other than the one that triggered the run. The evidence is a screenshot of the run waiting at the gate, not a completed deploy.

## Lecture Content: The Evidence Each Goal Produces

Students should know in advance what they will hand in. Each goal produces one kind of evidence, and a missing item in any row means the outcome is not fully met.

For the secret goal: a rotation record that names the secret by its purpose, gives the date of rotation and of revocation, and states that the old value no longer works. The record must not contain the value itself. A full-history scan result that shows the finding and a second scan after cleanup is also part of this evidence.

For the permission goal: a diff of the permissions block before and after, with a short note on each removed permission naming the step that does not need it. A run log from after the change showing the job still passed.

For the image goal: the baseline scan report and the after report, each with the image tag and the scanner version. A short table of the findings that remain, each with a reason.

For the gate goal: a screenshot of the pipeline waiting for approval, a second screenshot or log line showing the approval, and a note stating which identity approved. The note matters because a gate approved by the same account that triggered the run is not an independent check.

Tell students that the evidence should be short and specific. A two-page narrative adds nothing that the reports do not already show, and it hides the items a grader needs to find.

> **Teaching note:** Students sometimes hand in a before report and an after report that differ only in the count, with no explanation of why the count changed. The before-and-after pair is evidence only when the student explains what changed and why.

## Lecture Content: Three Common Failures

**Scanner noise.** A base image with a long list of low-severity findings and no fixes can make students freeze or try to chase every item. The teaching response is to sort by severity and fix status, and to ask which findings touch the image that ships. A student who records a reasoned exclusion has done the job. A student who suppresses everything with no reason has weakened the control. Ask students to show how they decided, not only the final count.

**A fix that breaks the build.** Bumping a base image to a newer tag often changes an operating system package or a runtime version, and the test stage then fails. Students may blame the scanner or revert the change without reading the error. The teaching response is to read the failure, find the package or version that changed, and pin to a tag that passes the test stage. The test stage is doing its job here. A failing test that blocks the change is the pipeline working, and students should record it as part of the evidence.

**A secret left in a previous commit.** The most common version: a student deletes the value in the latest commit, reruns the scan on the current files, sees nothing, and reports the problem fixed. The current files were never the problem. The teaching response is to run the scan on the full history, show the finding, and then rotate. Students who rotate without being told to usually learn the lesson faster than students who are only told. Make the rotation record a required item so the step cannot be skipped.

Two further failures are worth naming. A student who widens a token permission to fix a permission error has solved the symptom by widening the risk. And a student who approves their own gate has built a gate that checks nothing. Both should be treated as outcome failures, not small mistakes.

## Lecture Content: Checking Evidence Without Giving Answers

The purpose of checking is to find gaps, not to tell a student the fix. Use questions that point at the goal and leave the method to the student.

Ask whether the report names the image tag and the scanner version. Ask whether the before and after reports can be compared, and whether the student can say what changed. Ask whether every remaining finding has a reason and an owner. Ask whether the rotation record shows the old value no longer works, without showing either value. Ask the student to show the step that failed when they tried the removed permission, and to explain why that permission was needed. Ask whether the gate screenshot shows a pending run, and who the approver was.

Do not name the specific permission, the specific finding, or the specific secret. Do not rewrite the student's file. If a student asks for the answer, reply that the goal is the evidence and offer to check the evidence they produce. That keeps the lab's grade meaningful and keeps the instructor out of the student's solution.

> **Teaching note:** A useful check is to read the evidence cold, as a reviewer would, and ask whether a second person could repeat the result from it. If the answer is no, the evidence is incomplete, whatever the pipeline shows.

## Classroom Exercises

**Exercise 1: Read a before and after pair.** Give students a fictional pair of scan reports for a different image, with a count that drops and one new finding. Ask what the student should explain. Expected answer: why the count dropped, whether the new finding is real or a change in what the scanner could read, and whether the new finding applies to the shipped image. The point to draw out is that the count alone is not evidence.

**Exercise 2: The rotation record.** Ask students to draft a rotation record for a fictional token without including any value. Expected answer: the purpose of the secret, the dates of issue, revocation, and update, the store where the new value lives, and a statement that the old value was tested as no longer working. The point to draw out is that a record without a value is still complete, and that a record with a value is a new leak.

**Exercise 3: Find the weak gate.** Show a fictional workflow where the deploy job waits for approval, and the approver is listed as the same account that opened the pull request. Ask what is wrong. Expected answer: the gate does not separate the proposer from the approver, so it checks nothing a second person would catch. The point is the difference between a gate that exists and a gate that stops a change.

## Lab Setup and Scaffolding

Students need the secret scan from earlier in the course, the pipeline with a test stage, the image pinning from the container work, and a working branch of the lab repository.

The lab uses a planted, revoked, or fictional value, and no real credential enters any repository.

The lab needs a published image for the scan to read, and the registry must be reachable from the hosted runner.

Trouble spots and fixes. A scanner fails when the database update cannot reach the network, so check connectivity before deciding the tool is broken. A workflow that fails with a permission error is usually missing one permission. Read the error and add only that permission, then record it. A gate that never appears usually has a setting on the wrong environment or the wrong branch.

Expect students to ask for the scanner's full command reference. Point them to the tool's own documentation at the top level and keep the lab focused on the judgment.

## Dependencies and Interactions

The Security lab depends on the repository and ignore-file work from earlier in the course, the pipeline and its test stage, and the image pinning. Its approval gate is the same control that the AI pipeline lab relies on, so students who understand the gate here will find that lab easier. The evidence habits feed the governance mapping lab in Week 10.

The lab touches the container host in one way. Any job that can reach the Docker daemon has root-equivalent access. Keep the docker group point in the lab's setup notes, so students do not add a user to the group to fix a build problem.

## Security Considerations

The lab's main risk is that a student exposes a real credential while doing the exercise. Prevent it with the rule that every secret in the lab is fictional or revoked, and with a check that the evidence contains no value. A student who pastes a token into a report or a chat to get help has created a new exposure, and that must be treated as a rotation event.

The second risk is that a gate is approved by the same identity that proposed the change. The lab must name the approver, and the approver must be a different identity. The third risk is a broad permission left in place after the lab. Students should revert the lab's permission changes on their lab copy once they hand in the evidence, so the broader setting does not carry into later weeks.

Mistakes that weaken security include suppressing scan findings without a reason, widening permissions to clear an error, and treating a clean scan as a pass on the whole image.

## Modern Context

The steps in this lab reflect current hosted CI practice: per-job permissions, secret stores, image scanning on the published artifact, and required approvals on deploy environments. What has changed is that the scan results are now easy to produce and the hard part is the decision about each finding. What has not changed is the expectation that a control leaves evidence a reviewer can check.

Hosted CI platforms rename their settings from time to time, so use the platform's current documentation for the exact names the lab refers to.

## What's Current

- **Least privilege in CI:** Per-job token permissions are the default recommendation. Older workflows often inherit broad defaults and need an explicit narrowing step.
- **Image scanning in pipelines:** Scanning the published artifact, not a local build, is the current expectation. Results need a triage record to be useful.
- **Approval gates:** Required reviewers on deployment environments are a standard control on hosted platforms. The approver must be independent of the change's author to count.
- **Secret rotation:** Rotation after exposure is the accepted response. Short-lived tokens reduce how often rotation is needed.

## Reference Links

- https://docs.docker.com/
- https://docs.github.com/
- https://www.nist.gov/cyberframework
- https://owasp.org/
- https://www.jenkins.io/doc/
