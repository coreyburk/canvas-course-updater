---
template: instructor
title: Instructor Notes - Week 10 | Page 1 - Governance, NIST CSF 2.0, and the Governance Mapping Lab
week: Week 10 - Governance and the Decision Memo
---

## Learning Objectives

- Define governance for a delivery pipeline in terms of who approves which change, which automated check runs first, and what record each control leaves.
- State the six NIST CSF 2.0 functions (Govern, Identify, Protect, Detect, Respond, Recover) in plain words and separate them with a pipeline example.
- Name each gate in the course pipeline, the week it was built, and the evidence it produces.
- Facilitate the governance mapping lab so students work from their own repositories.
- Grade the lab against its four rubric criteria without adding criteria of your own.

## Key Teaching Points

- Governance here means three things: who may approve a change, which automated check must pass first, and what record proves both happened. A control with no record cannot be checked later.
- Every gate built in this course is a control. Branch protection, the secret scan, the pytest stage, the policy scan on the infrastructure plan, the image scan, and the approval gate on AI-proposed changes each stop a change until a condition is met.
- Each control leaves a different kind of evidence: a review record, a scan report, a test result, a plan output, or an approval entry.
- The six NIST CSF 2.0 functions describe what an organization does about cybersecurity risk. They are questions, not tools.
- Govern is the function students most often confuse with Protect. A policy that says who approves production changes is Govern. A branch rule that enforces it is Protect.
- Respond and Recover are different. Respond covers acting on a confirmed incident, such as isolating a host. Recover covers restoring normal operations afterward.
- A gate can serve more than one function. The lab asks for one function in the table and a second in one sentence.
- A gap is a finding, not a failure. Students with a well-argued gap have a real result to report.
- The lab grade depends on each student's own repository. Two students with different gate lists can both earn full credit.

## Lecture Content: What Governance Means for a Delivery Pipeline

Begin with a plain question: who is allowed to change production, and how would anyone know? In a pipeline the answer is a chain. A developer proposes a change. A reviewer who is not the author approves it. A test stage confirms the code behaves. A policy check confirms the planned infrastructure change matches written rules. A person approves any change an AI tool proposed. Governance is the design of that chain and the records it writes as it runs.

Separate three terms that students blur. A control is a rule or check that limits what can happen. A gate is a control that stops a change from advancing until its condition is met. Evidence is the record the control leaves, such as a log line, a report file, a setting, or an approval entry. Students often name a tool and call it a control. The better question is what the tool blocks and what it writes down when it does.

Walk the course pipeline from commit to deploy and ask who approves at each point and what proof remains.

> **Teaching note:** Ask who could approve their own change in the current setup. If a student can merge without a second person, the branch protection setting from the Git weeks is not doing what the student believes. Check that setting on one repository in the session.

## Lecture Content: The Six NIST CSF 2.0 Functions

The NIST Cybersecurity Framework 2.0 groups cybersecurity outcomes into six functions. Teach them as questions an organization asks.

- **Govern** asks how the organization sets strategy, policy, roles, and oversight. Approval policy and change-control rules sit here.
- **Identify** asks what the organization has and what risks apply to it. Asset inventories, software bills of materials, and risk assessments sit here.
- **Protect** asks what safeguards limit the chance or impact of a problem. Access control, secret storage, least privilege, pinned images, and branch protection sit here.
- **Detect** asks how the organization finds a problem while it happens or soon after. Secret scans, failed-login alerts, monitoring checks, and drift detection sit here.
- **Respond** asks what the organization does once a problem is confirmed. Containment, communication, and the incident procedure sit here.
- **Recover** asks how the organization restores normal operations and learns from the event. Rollback, restore from backup, and the post-incident review sit here.

The same pipeline event can touch several functions, which is why the lab allows a second function in one sentence.

> **Teaching note:** The attendance questions for this week ask students which function covers organizational context and oversight, and which covers restoring normal operations after an incident. Students who answer Respond for the second have confused the two. The rollback from the Week 8 deployment work separates them: the rollback restores service, which is Recover.

## Lecture Content: The Gate Inventory

The lab asks each student to list the gates in their own repository at the end of week 9. The table below is the instructor's reference for what the course pipeline built and when. Use it to check that the gates exist as built. Students should check their own files, not copy this table.

| Gate | Built in | What it checks or controls | Evidence it leaves |
|---|---|---|---|
| Branch protection and pull request review | Week 3 | Requires a second person's review before merge | Review record on the pull request; protection setting |
| Secret scan (gitleaks) | Week 3 | Finds committed credentials | Scan report; run log |
| pytest test stage | Week 5 | Fails the pipeline when sample tests fail | Test report in the run |
| Hosted CI workflow with GHCR publish | Week 5 | Builds and tests on a GitHub-hosted runner before publishing | Workflow run log; image tag in the registry |
| Policy scan on the OpenTofu plan | Week 6 | Checks the planned change against written rules | Scan report listing failed rules |
| Image scan (Trivy) | Week 7 | Reports known vulnerabilities in the published image | Scan report with severity and fix status |
| Approval gate on AI-proposed changes | Week 7 | Blocks deploy until a named person approves | Approval record with approver and time |

The Week 6 lab names Checkov or tfsec as the policy scan tool.

Two items from the earlier plan are not inventory items. The self-hosted runner on the Mint machine was removed from the course, and the deploy to the Ubuntu Server target moved to the follow-on course. A student who lists either one has built a different pipeline, and the instructor should ask that student to check the repository.

## Lecture Content: Facilitating the Governance Mapping Lab

The lab is one class session plus homework. Students work alone, and the deliverable is a single file, `governance/mapping.md`, in their lab repository. Open the session by walking the live pipeline on the instructor's example repository. Show a pull request that cannot merge without a review, a failing test that stops a run, and a scan report. Ask the class what each one proves and who could check it a month later.

Use the session for the inventory and the function table. Students open their own repository, list each gate with its file or setting, and fill in the build week. Circulate and check that each row points to a real file or setting. A common problem is a gate listed from memory. Ask the student to open the file and read the line that does the blocking.

Move the change-control example and the gap paragraph to homework. The change-control example describes one situation from the assigned Phoenix reading in the student's own words, in 100 words or fewer. The instructor selects the scenario in advance. A student who copies the book's wording has not met the requirement, so ask that student to close the book and write from notes.

Many students name Respond or Recover as their gap, because the course has a monitoring week and a deployment week but no written incident procedure. Accept any function that a student argues well, as long as the proposed control would produce evidence a reviewer could check. Do not supply a control for the student.

## Lecture Content: Grading the Lab Against Its Own Criteria

Grade with the four criteria in the lab instructions and no others. The instructions give the full-credit condition for each row. Decide whether each row is full, partial, or missing against that condition, and use whole-number scores.

- **Gate inventory matches the lab repository.** Full credit requires every listed gate to exist in the student's repository with a file or setting named. A gate that is not in the repository is a partial for this row.
- **CSF function mapping.** Each gate maps to one function with a sound reason. The lab instructions say a wrong function name is a partial. A reason that does not fit the function is also a partial.
- **Evidence named and locatable.** Each gate has a specific evidence item and a place to find it. "The logs" is a partial. A named report or approval record is full.
- **Change-control example and gap.** Full credit requires the example in the student's own words and linked to a gate, and a gap that names a real function with a control that would produce evidence. Copied text is missing for the example part.

Record the reason for each partial in a short note on the grading sheet. Do not add criteria such as writing style. The 100-word limit in the lab instructions applies to the change-control example only.

## Classroom Exercises

**Exercise 1: Who can approve this change?** Put a scenario on the board. A developer opens a pull request that changes the deploy step and is the only reviewer on the repository. Ask who should approve it and what record would show the approval. Expected answer: a second person who is not the author, and a review record on the pull request. Draw out that a self-approval passes every automated check and still leaves no independent control.

**Exercise 2: Sort the functions.** Give pairs six short function descriptions written as questions, and four pipeline events: a failed secret scan, a required review, a rollback to the last good image, and a written policy that names who approves production changes. Expected answer: Detect, Protect, Recover, and Govern, in that order. Pairs who place the review under Govern should say whether they mean the policy or its enforcement.

## Lab Setup and Scaffolding

The governance mapping lab is a graded lab that maps to outcome 5. Students need these gates in their own repositories: branch protection and a reviewed pull request from Week 3, the gitleaks scan from Week 3, the pytest stage and hosted workflow from Week 5, the policy scan from Week 6, and the image scan and AI approval gate from Week 7. A student who did not finish one of those labs cannot list that gate. The student should say so in the inventory, and the missing row is a partial, not an invented gate.

Expected trouble spots and fixes. Students describe a gate as "security checks" with no file or setting; the fix is to open the file and copy the setting name. Students confuse the report with the control; the fix is the Key Teaching Points distinction. Students ask whether the self-hosted runner counts as a gate; answer no, because the runner was removed from the course.

## Dependencies and Interactions

Governance depends on the pipeline work of the earlier weeks. Every gate in the inventory has to exist before a student can map it. The change-control example depends on the assigned Phoenix reading.

The lab feeds the decision memo in the same week, because the memo's risk section uses the same six functions. The Week 9 monitoring work supplies Detect evidence, and the Week 7 approval gate supplies a Govern example students can cite.

## Security Considerations

The main risk in governance is a control that looks present and records nothing. A required review with no audit trail, a scan that writes to a log nobody reads, and an approval that the proposer can give to its own change all pass on paper and fail in practice. The mitigations are an independent approver, a stored report, and a named approval record.

Mistakes that weaken security include disabling a gate to unblock a failing build, adding a bypass for one user without a written reason, and accepting an approval from a shared account. Each one removes the evidence that the control existed. Teach students to record any exception with a reason and a named owner, so the exception is itself evidence.

The lab is also a PLO3 touchpoint, because the controls it asks students to map protect secrets, dependencies, images, and the approval path.

## Modern Context

Software delivery now expects a change to carry proof of review, test results, and scan results, and customers and regulators often ask for the same records. The change-control idea predates DevOps. What has changed is that the records come from the pipeline itself rather than from a form someone filled in.

The NIST Cybersecurity Framework 2.0, released in 2024, added Govern to the five functions of the original framework. Students who find older material will see five functions and no Govern. Tell them to use the six functions in this course and to state the version they used.

## What's Current

- **Cybersecurity framework:** NIST CSF 2.0 adds Govern to the original five functions. Organizations are still adopting it, and older documents remain in use.
- **Policy as code:** Scanning infrastructure plans against written rules before apply is common. The tools change; the rule-plus-report idea is stable.
- **Short-lived credentials:** Per-run tokens for CI access to cloud accounts are the current pattern. Static keys remain in older projects.
- **Approval records in hosted CI:** Hosted platforms record who approved a deployment and when.

## Reference Links

- https://www.nist.gov/cyberframework (NIST CSF 2.0 functions and guidance)
- https://docs.github.com/ (branch protection, pull request reviews, and workflow logs)
- https://www.jenkins.io/doc/ (pipeline stages and test reporting)
- https://opentofu.org/docs/ (plan output used by the policy scan)
- https://dora.dev/ (delivery measures that sit beside the governance evidence)
