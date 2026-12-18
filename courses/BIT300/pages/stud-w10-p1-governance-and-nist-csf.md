---
template: page-f2
title: Week 10 | Page 1 - Governance and the NIST CSF 2.0 Functions
week: Week 10 - Governance and Decision Making
---

## Learning Objectives

- Explain what governance means for a delivery pipeline, and name who approves each kind of change.
- Describe the evidence that a pipeline control produces, such as an approval record, a test result, an audit log, or a scan report.
- State what each of the six NIST CSF 2.0 functions (Govern, Identify, Protect, Detect, Respond, Recover) is for, in plain words.
- Map a single pipeline control to one CSF 2.0 function and explain the reason for that choice.
- Check whether a control is working by looking for evidence that someone else could find and read later.

## Why This Matters

A pipeline that builds and deploys software is also a path into production. Every gate in that path, from a code review requirement to a secret scan to a deploy approval, decides whether a change reaches users. Governance is the set of rules that says who may approve a change, what must be checked first, and how anyone can prove later that the rules were followed. Without that record, a team can say a control exists but cannot show that it ran.

This week's governance mapping lab asks you to take the gates you built in this course and describe each one in the terms a risk or audit reviewer uses: which NIST CSF 2.0 function it serves, what evidence it leaves, and where that evidence lives. The same vocabulary appears in the decision memo later this week, where risk and compliance are mapped to the same six functions. This page supports PLO5 (governance, risk, and compliance) and PLO3 (security controls), and it builds on the Git review habits and pipeline gates from earlier weeks.

## What Governance Means for a Delivery Pipeline

Governance answers three questions about each change: who is allowed to approve it, what has to be true before approval, and what record remains afterward. In a small team these answers may live in people's heads. In a pipeline they should live in settings, code, and logs, because those can be checked by someone who was not in the room.

### Who approves what

Different changes carry different risk, so they need different approvers. A documentation fix can usually be approved by one reviewer on the same team. A change to the authentication code, a change to a deploy credential, or a change that touches customer data usually needs a reviewer from outside the author's team, and sometimes a security owner as well. Write these rules down before the change happens. A rule that exists only after an incident is a lesson, not a control.

Two rules matter in almost every pipeline:

- **Separation of duties.** The person who writes a change should not be the only person who approves it, and the person who approves a production deploy should not be the author of that deploy.
- **Least privilege.** The pipeline identity, the tool, and each human role should have only the permissions the job needs. A test job reads code and writes a test report. It does not hold production credentials.

### Controls and the evidence they produce

A control is a rule enforced by the system, a person, or both. Evidence is the record that proves the control ran and what it found. The two are linked: a control whose evidence cannot be found is a control that nobody can verify.

| Control | Who or what enforces it | Evidence it produces |
|---|---|---|
| Required reviewer on a pull request | Repository branch protection setting, plus a named reviewer | An approval record on the pull request, with the reviewer name and time |
| Automated test stage | Pipeline job that stops on failure | A test report and a job log with a pass or fail result |
| Audit log of pipeline runs | Pipeline platform | A timestamped log of who started each run, which commit it used, and which steps ran |
| Dependency or secret scan | Scanning tool in a pipeline job | A scan report listing findings, the rule that matched, and the file or commit involved |
| Manual approval before deploy | Protected environment or approval step | A record of the approver, the approval time, and the change being approved |

## The Six NIST CSF 2.0 Functions

The NIST Cybersecurity Framework 2.0, published by the National Institute of Standards and Technology in 2024, organizes cybersecurity and risk activities into six functions. The functions are meant to be used together and at the same time, not as a sequence. Govern was added in version 2.0. It is placed at the center of the framework and informs the other five, covering the policies and decisions that shape them.

### Govern

Govern covers the policies, roles, risk tolerance, and oversight that tell everyone else what to do. For a pipeline, the Govern function is the written rule that a production deploy needs one approver outside the author's team, and the decision about who holds that approver role. Govern produces evidence such as a current policy document, a record of who owns each pipeline, and a review date on the rule.

### Identify

Identify covers knowing what you have and what risks it carries. For a pipeline, this means an inventory of the repositories, build tools, deploy targets, service accounts, and third-party packages the pipeline depends on. A dependency inventory or a list of which pipeline identities can reach production is Identify evidence.

### Protect

Protect covers safeguards that reduce the chance or impact of a bad outcome. Branch protection, least-privilege credentials, secret storage, and pinned tool versions are all Protect controls. Their evidence is a configuration setting or a file that a reviewer can read, for example a branch protection rule that blocks direct pushes to the main branch.

### Detect

Detect covers finding problems while they happen or soon after. A failing test, a secret scan that flags a token in a commit, a policy scan that finds an open network port in a plan, and an audit log that shows an unexpected deploy are all Detect controls. Their evidence is a report or log entry that names the finding.

### Respond

Respond covers what happens after a problem is detected: who is told, what is contained, and how the team decides what to do next. In a pipeline, this includes a rule that a failed deploy is rolled back, a procedure for revoking a leaked credential, and a record of who decided to stop a release. Evidence includes an incident note, a rollback record, and a credential revocation entry.

### Recover

Recover covers restoring normal operation and improving afterward. For a pipeline, this means a tested way to redeploy the last good version, backups of the configuration that defines the pipeline, and a review after an incident that changes a control. Evidence includes a restore test result and a post-incident record with the change it caused.

### The six functions at a glance

| Function | Question it answers | Pipeline example |
|---|---|---|
| Govern | Who decides the rules, and what risk is acceptable? | A written policy that production deploys need an approver outside the author's team |
| Identify | What do we have, and what could go wrong with it? | An inventory of pipeline service accounts and third-party actions |
| Protect | What safeguards stop a bad outcome before it happens? | Branch protection that blocks direct pushes, and pinned tool versions |
| Detect | How do we notice a problem? | A secret scan that fails the build when a token appears in a commit |
| Respond | What do we do once a problem is found? | A documented step to revoke a leaked token and pause deploys |
| Recover | How do we return to normal and improve? | A tested redeploy of the last known good image, and a review after the incident |

## Mapping a Control to a Function

Every gate in your pipeline serves at least one function. Choosing the one it serves most directly is a skill, and it is the step most students find hardest. Use this method:

1. **State the control in one sentence.** Write what the gate does, not what it is named. "The build stops if a test fails" is clearer than "pytest stage."
2. **Name the risk it addresses.** Ask what goes wrong if the control is missing. A missing test stage lets a broken change reach users.
3. **Ask what question the control answers when it runs.** A secret scan answers "does this change contain a credential?" A branch protection rule answers "was this change reviewed by someone other than its author?"
4. **Match the question to the function table above.** Pick the single function whose question is closest. Protect and Detect are often confused. A rule that blocks a change is Protect. A rule that reports a change after it runs is Detect.
5. **Note a second function in one sentence if one applies.** Many controls serve two functions. Name the second one and say why, but keep the primary choice clear.

Here is a worked mapping on a made-up control. A pipeline runs a scanner against every pull request and fails the build when it finds a password pattern in the code.

- Control: the build fails on a password pattern in changed files.
- Risk: a credential is committed and becomes visible to everyone with repository access.
- Question answered: does this change contain a credential?
- Primary function: Protect, because the failing build prevents the change from merging.
- Second function: Detect, because the scan report is how the finding becomes visible.

## What Evidence Looks Like When a Control Is Working

A control is working when three things are true: it ran, it produced a result, and the result is stored where a reviewer can find it. Evidence that only the author can read does not count, and a claim that a control runs without a record is not evidence at all.

A useful test is to imagine an auditor asking one question six months from now: "Show me that this change was approved and tested before it reached production." If you can answer with a record that names the approver, the test result, and the commit, the control is working. If the best answer is "we always do that," it is not yet governed.

Here is an example of the kind of record that answers the question. The values are invented for teaching.

```text
YYYY-MM-DDThh:mm:ssZ  scan-job  secret-scan  commit 4f9c21a  branch feature/export-csv
  result: FAILED
  rule: generic-password-assignment
  file: config/settings.py  line 18
  action: build stopped, merge blocked until finding is resolved
```

And an approval record for a production deploy:

```json
{
  "change": "orders-api release 2.4.1",
  "commit": "4f9c21a",
  "requested_by": "build-pipeline",
  "approver": "reviewer-b",
  "approver_is_author": false,
  "approved_at": "YYYY-MM-DDThh:mm:ssZ",
  "environment": "production"
}
```

Read a record like this by checking four things: whether it names a specific actor, whether the actor is different from the author where separation of duties applies, whether the time is recorded, and whether the change it refers to can be tied to a commit.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up pipeline for a small service called the inventory API. It is not the lab repository. Work through it with a pipeline you can see, such as your own repository from earlier weeks, and record your answers as you go.

**Step 1. List the gates.** The sample pipeline has four gates: a required reviewer on pull requests, a dependency scan, a unit test stage, and a manual approval before the production environment is updated.

**Step 2. Locate each gate.** For each gate, write the file or setting where it lives. The reviewer rule is a branch protection setting. The dependency scan is a job in the pipeline definition file. The test stage is another job in the same file. The production approval is an environment setting that names the required approvers.

**Step 3. Name the evidence.** For each gate, write one record that proves it ran. The reviewer rule leaves an approval record on the pull request. The dependency scan leaves a scan report. The test stage leaves a test report and a job log. The production approval leaves an approval record with the approver name and time.

**Step 4. Map each gate to one function.**

| Gate | Primary function | Reason |
|---|---|---|
| Required reviewer on pull requests | Protect | Blocks an unreviewed change from merging |
| Dependency scan | Identify | Reveals a known vulnerable package the team depends on |
| Unit test stage | Detect | Reports broken behavior before release |
| Manual production approval | Govern | Assigns who may decide to release to production |

Note that the dependency scan could also be argued as Protect, since a failing scan can block a merge. Choose one, state why, and name the second function in one sentence.

**Step 5. Find the gap.** Ask which function the four gates do not cover well. In this sample, Respond and Recover have no gate. If a bad release reaches production, nothing in the pipeline says how to roll back or who coordinates the response. A proposed control would be a documented rollback job that is tested every quarter, with a record of each test run as its evidence.

**Step 6. Check each record.** Open each evidence item and confirm you can find it, read it, and tie it to a commit. A record you cannot locate does not count for the lab.

## Security Considerations

Governance records are themselves a target. An attacker who can change an approval record or a log can hide an unapproved deploy, so store audit logs where pipeline users cannot edit them. Give the logging identity write-only access to the log store, and keep retention long enough to cover the period a review might ask about.

Watch for approval rules that people can bypass. A common weakness is an administrator who can merge their own change, or a rule that exempts a particular team without a written reason. Each exemption should have an owner, a reason, and an expiry date. An exemption with no end date becomes a permanent gap.

Do not record secrets as evidence. A scan report should name the file and the rule that matched, not paste the credential itself. A log that prints a token has created a second copy of the problem. Redact values before a record is stored or shared.

Finally, do not treat a control that is documented but not enforced as a control. A policy that says "deploys need approval" with no environment setting enforcing it is a Govern statement with no Protect behind it.

## Real-World Context

Most organizations that use the NIST CSF do so to talk about risk in shared terms. A risk manager, an engineering lead, and an executive can all point to the same six functions and understand what a gap means. Pipeline controls map naturally onto Protect and Detect, which is why many teams start there. Govern and Recover are often the weakest areas in practice, because they involve written policy and rehearsed recovery, which are slower to build than a test job.

Some things have changed. Pipelines now include third-party actions, packages, container images, and AI-assisted tools, so Identify has grown in importance. Automated approval and policy-as-code checks have also become common, which means evidence is often produced by the tool instead of written by a person. Some things have not changed. Separation of duties, least privilege, and a clear record of who approved what are the same ideas used in change control before automated pipelines existed. The ITIL change advisory board is a human form of the same approval step, and it is still used in many organizations for changes that carry high risk.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Mapping every gate to Protect | The function list is meant to show different purposes. A table full of one function hides gaps in Detect, Respond, and Recover | Ask the question each control answers, then pick the function whose question matches |
| Calling a documented rule a control | A policy with no enforcement cannot stop a bad change, and a reviewer cannot test it | Name the setting, job, or step that enforces the rule, and cite it |
| Naming evidence that nobody can find | An auditor cannot check a log that is not stored or retained | Name the exact location, such as the pull request approval list or the job log, and confirm you can open it |
| Listing a tool as evidence | The tool is not the record. A scanner name tells the reviewer nothing about a specific run | Name the run output, report, or log entry the tool produced for a specific commit |
| Writing the Respond or Recover row as a plan only | A plan that has never been tested is a claim, not evidence | Name a test run, a restore result, or a rollback record, or state the gap plainly |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| A gate fits two functions equally well | Many controls serve more than one purpose | Choose the function that matches the reason the control exists, then explain the second function in one sentence |
| Evidence disappears after a few days | Log retention on the pipeline platform is shorter than the review period | Export the record to a durable location, or state the retention limit as a gap |
| The approval record does not name a person | The approval was made by a shared account or a bot | Treat this as a finding. Name the gap and propose a control that requires a named approver |
| The scan report is too long to read | The tool reports every rule, including low-severity ones | Filter to the rules that matter for the control, and state the filter you used |
| You cannot tell whether a control ran | The job was skipped by a condition in the pipeline file | Check the job log for a skipped status, and record the condition that skipped it |

## Resources

- [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework) - the CSF 2.0 publication, functions, and guides
- [NIST](https://www.nist.gov/) - the publisher of the framework and its related guidance
- [GitHub Docs](https://docs.github.com/) - branch protection, required reviews, and audit logs
- [Git documentation](https://git-scm.com/doc) - history and commit references used as evidence
- [Docker Docs](https://docs.docker.com/) - image identifiers and build records
