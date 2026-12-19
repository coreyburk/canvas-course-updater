---
template: page-f2
title: Week 3 | Page 2 - GitHub Collaboration and Pull Requests
week: Week 3 - Git and GitHub
---

## Learning Objectives

- Explain what a remote, a fork, and a shared branch are, and choose the right one for a team repository.
- Push a feature branch and open a pull request that gives a reviewer enough context to judge the change.
- Review a pull request by reading the diff, leaving specific comments, and choosing the correct review outcome.
- Describe what each common branch protection rule enforces and the failure it prevents.
- Explain how required reviews reduce security risk for a delivery pipeline and for the people who depend on it.

## Why This Matters

Most operations and development work is shared. A pipeline definition, a provisioning script, or a configuration file is read and changed by several people, and a single bad change can break a build, expose a service, or delete data. The pull request is the point where a team agrees that a change is correct before it reaches the branch everyone uses. Branch protection is the control that makes the agreement enforceable, rather than a habit people might skip under deadline pressure.

Lab 3.2: Group Git Collaboration requires each team member to contribute commits, create a branch, and get a change merged through a pull request that a teammate reviews. The workflow below applies to any repository. The sample names in this page are invented.

## Remotes, Forks, and Branches

### Remotes as concepts

A remote is a named address for another copy of a repository. Your local copy usually has one remote called origin, which points at the shared copy on the hosting platform. Some projects add a second remote, often called upstream, which points at the original project when you have made your own copy. Git does not treat any remote as more authoritative than another. Authority comes from the hosting platform's settings, such as who can push and which branch is protected.

The practical rule is simple. Your local branch is a working copy. The remote branch is the shared state. Work is visible to the team only after it reaches the remote.

### Forks

A fork is a copy of a repository that lives in another account, usually your own. Forks are the standard way to contribute to a project you do not have write access to. You push branches to your fork, then open a pull request from your fork into the original repository. The original owners decide whether to accept the change.

Team repositories usually work differently. Each member is a collaborator with write access, so people push feature branches directly to the shared repository and open pull requests from those branches into main.

### Branches in a shared repository

Use one branch per change, and keep each branch focused on one purpose. A branch named feature/refresh-interval or fix/empty-station-response tells a reviewer what to expect. Names such as test or new-stuff do not.

Keep branches short-lived. A branch that lives for weeks collects conflicts, drifts away from main, and becomes hard to review. Update it from main regularly, either by merging main into the branch or by rebasing it, and check the result before you push.

Never force-push to a branch someone else is using. A force push rewrites the remote history, and it can silently discard a teammate's commits. Protection rules, described later on this page, exist partly to block this.

## Opening a Pull Request

A pull request is a request to merge one branch into another, with a place for discussion, review, and automated checks. Open one after you push a branch.

**Push the branch first.**

```bash
git switch -c feature/refresh-interval
git add stations/poller.py
git commit -m "Make station refresh interval configurable"
git push -u origin feature/refresh-interval
```

**Open the pull request.** The hosting platform usually offers a button or link after a push. Otherwise, open the repository in the browser and choose the option to create a pull request from the branch. Confirm two fields before you submit:

- The base branch is main, or whichever branch the team merges into.
- The compare branch is your feature branch. The diff on the page should show only your intended changes.

**Write the description.** A reviewer should understand the change without reading the code first. A good description contains the following:

- A one-sentence summary of what changes.
- The reason for the change, or a link to the issue or requirement that prompted it.
- How you tested it, with the exact command you ran and the result.
- Anything the reviewer should look at closely, such as a new permission, a changed default, or a file that is risky to edit.
- Any follow-up work you chose not to include.

A pull request that says "updates" and contains forty changed files is difficult to review. Split the work into smaller branches when the changes address separate problems.

**Use draft status for unfinished work.** A draft can receive early comments but cannot be merged until you mark it ready.

**Let the checks run.** A failing automated check is information. Read the log, fix the cause, and push a new commit to the same branch.

**Choose a merge method when the review is complete.** Hosting platforms usually offer three options. A merge commit keeps every branch commit and joins the histories. A squash merge records the branch as one commit on main. A rebase merge replays the branch commits onto main with no merge commit. Teams pick one method and use it consistently.

## Reviewing a Pull Request

A review is a reading of the change, a set of comments that name specific problems or questions, and a decision. Reviewers should not act as a rubber stamp, and they should not act as a rewrite service that replaces the author's work with their own preferences.

### What to check

Read the Files changed view. Work through the change in this order:

1. **Scope.** Does the diff match the description? Unrelated edits, such as a reformatted file or a changed dependency version, should be called out or removed.
2. **Correctness.** Does the logic do what the description says? Look at the edge cases: empty input, a failed network call, a file that does not exist, a value at the limit.
3. **Security.** Does the change add a secret, weaken a permission, disable a check, widen a network rule, or run a command built from user input? Pipeline and infrastructure files deserve the same attention, because they run with access to deployment credentials.
4. **Operations.** Will the change break a running service on the next deploy? Does it log useful information without logging secrets? Does it still work when run a second time?
5. **Tests.** Is there a test for the new behavior? Does the test fail without the change?

### Leaving comments

Comment on a specific line by clicking the line number in the diff. Line comments attach the discussion to the exact place it concerns. Use a general comment on the whole pull request only for overall direction.

When you leave several comments, group them into a single review with one of three outcomes:

- **Comment** sends notes without a decision. Use it when you have questions or minor suggestions and do not want to block the merge.
- **Approve** records that you agree the change is ready, under the team's review standard.
- **Request changes** records that the change should not merge until the problems you named are addressed. The author fixes the issues and asks for another review.

Use request changes for real problems: a defect, a security issue, a missing test for behavior that matters, or a change that does not match the description. Do not use it for style preferences the project never agreed on.

### What good review comments look like

A comment is useful when the author can act on it without asking a follow-up question. The table below compares weak and strong comments on a made-up change to a web request function.

| Weak comment | Stronger comment | Why it is better |
|---|---|---|
| "This looks wrong." | "If the response is empty, the parse on this line raises an error. Can we return an empty list here instead?" | It names the failure and suggests a direction. |
| "Be more secure." | "The API key is logged on this line. Remove the value or mask it before the log call." | It names the exact risk and the fix. |
| "Name this better." | "The variable name x does not say what it holds. A name such as refresh_seconds would make the unit clear." | It explains the reason for the change. |
| "Nit: spacing." | "Nit, not blocking: the spacing differs from the rest of the file. Fine to leave if the formatter does not touch it." | It labels the importance so the author can prioritize. |
| "LGTM." | "Checked the timeout path and the retry limit. Both behave as the description says. Approving." | It shows what was actually checked. |

Write comments as questions when you are unsure. "Is this intended to run on every request, or only at startup?" is more useful than an assertion you cannot back up. Praise good decisions when you see them. A reviewer who only points out problems teaches the team to avoid review.

Do not approve a change you did not read, and do not leave a comment that says a line should change without saying why.

### Responding as the author

Address each comment with a code change, a short reason for disagreeing, or a question. Push fixes as new commits so the reviewer can see what changed, and resolve a thread once it is handled.

## Branch Protection

Branch protection is a set of rules that a hosting platform enforces on a named branch, usually main. The rules apply to everyone, including repository owners unless you allow exceptions. Protection stops changes from reaching the branch that bypass the team's agreed process. Hosting platforms have changed the names and locations of these settings over time, and some organizations manage them with repository rulesets instead of classic branch rules. The concepts below are the same either way.
### The rules and what each one prevents

| Rule | What it does | Failure it prevents |
|---|---|---|
| Require a pull request before merging | Blocks direct pushes to the protected branch. Every change arrives through a pull request | An author pushes an untested or unreviewed change straight to main |
| Require approvals | Sets a minimum number of approving reviews before merge | A single person merges their own work with no second reader |
| Dismiss stale approvals | Removes approvals when new commits are pushed after the review | An approval for one version of the code covers a different, unreviewed version |
| Require review from code owners | Requires an approval from people named in a CODEOWNERS file for the paths that changed | A change to a sensitive area, such as deployment settings, is approved by someone without authority over it |
| Require status checks to pass | Blocks merge until named automated checks succeed | A failing test or security scan is merged because nobody looked at the result |
| Require branches to be up to date | Requires the branch to include the latest main before merge | Two changes that each pass alone break each other when combined |
| Require conversation resolution | Blocks merge while review threads remain open | A concern raised in review is forgotten at the moment of merge |
| Require signed commits | Requires commits to carry a verified signature | A commit with a forged author name enters the history |
| Restrict who can push | Limits direct pushes to named users or teams | A compromised or careless account changes the branch directly |
| Include administrators | Applies the rules to repository administrators | An administrator bypasses the review process, often without anyone noticing |
| Block force pushes | Prevents rewriting the protected branch history | A teammate's commits are erased, or an earlier secret is hidden from the record |
| Block deletions | Prevents removing the protected branch | The main branch and its history are lost |

Not every team turns on every rule. The point is to understand what each rule protects against and to choose the set that matches the risk. A course repository that receives real deployments needs more protection than a scratch repository used for practice.

## Why Teams Require Reviews

Required reviews are a security control as well as a quality control. Four reasons explain why teams use them.

**Separation of duties.** The person who writes a change should not be the only person who approves it. When one account can write and approve, one mistake or one bad decision goes straight into production. A second reader is a simple way to split that responsibility, and it is the same idea auditors look for when they ask who can change a system and who checks the change.

**Compromised accounts.** Passwords get phished and tokens get copied. If a single stolen account can push directly to main, the attacker can change a build script to add a backdoor and wait for the next deployment. Required reviews, combined with restricted pushes and signed commits, force the attacker to get past more than one control, and they leave a visible record of the attempt.

**Insider mistakes and quiet changes.** Most damaging changes are accidents, such as a debug setting left on or a permission widened to make a test pass. A second reader catches many of them.

**Supply chain and pipeline integrity.** Build and deployment files run with access to other systems. A change to the pipeline definition can read a secret, push an image, or skip a test without anyone noticing if the change is not reviewed. Treat pipeline and infrastructure files as code with the same risk as the application, and review them with the same rules.

Required reviews are also an audit trail. Each approval records who reviewed which commit, and when.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up repository called pantry-tracker, which a small team uses to record food donations. It shows the general sequence. Your own team's repository will have different files and checks.

**Step 1. Author creates a branch and makes one focused change.**

```bash
git switch -c fix/negative-quantity
git add donations/validate.py
git commit -m "Reject negative donation quantities"
git push -u origin fix/negative-quantity
```

**Step 2. Author opens a pull request.** The description reads, in part: "Donations with a quantity below zero were accepted and stored. This change rejects them at the validation step. Tested with the command python -m pytest tests/test_validate.py, which passes, including a new case for quantity -1."

**Step 3. Automated checks run.** The test job reports a failure in an unrelated file. The author reads the log, finds a fixture that depends on the system clock, fixes it in a second commit, and pushes. The checks pass.

**Step 4. Reviewer reads the Files changed view.** The reviewer notices that the error message includes the rejected value. The reviewer leaves a line comment: "The rejected value is echoed back in the error. Is that value ever a personal identifier? If not, this is fine. If it could be, leave it out of the message."

**Step 5. Author responds.** The author replies that the field is a count and cannot hold personal data, adds a sentence to the description to say so, and resolves the thread.

**Step 6. Reviewer approves.** The reviewer submits a review with the outcome Approve. Because the branch is protected and requires one approval, the merge button is now available.

**Step 7. Merge and clean up.** The team merges using its chosen method. The author then updates the local copy.

```bash
git switch main
git pull
git branch -d fix/negative-quantity
```

The final state is a single, reviewed commit on main with an approval record attached to it.

## Security Considerations

- **Protect the main branch before the team starts working on it.** A protection rule added after an incident is easy to bypass during the incident. Remove collaborator access when someone leaves the team.
- **Review pipeline and configuration files closely.** A small change to a pipeline can expose a credential in a log or skip a test for every future change.
- **Do not paste secrets into pull request descriptions, comments, or review threads.** Pull request text is stored, searchable, and often copied into notifications. Use a placeholder and refer to where the secret is kept.
- **Approve only what you read.** An approval is a claim about the change. An approval you did not earn weakens the control for the whole team.
- **Protect against force pushes and deletions on shared branches.** These two actions can remove evidence of an earlier mistake, including a committed secret.

Required reviews and branch protection support PLO3 (security for servers, networks, and AI/ML), because they are the controls that keep unreviewed and unauthorized changes out of systems that run in production.

## Real-World Context

Hosted platforms built their pull request and protection features around a model that large engineering teams had used for years: a change is proposed, read by someone other than the author, checked by automation, and merged under a rule. Change-management standards ask for the same evidence: who approved the change, what was tested, and when it was deployed.

What changes between organizations is the strictness of the rules. Some teams require two approvals and a security scan; others require one approval and a passing test suite. What stays the same is the logic: the reviewer must be able to say what they checked, and the platform must record that they checked it.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Approving a pull request without reading the diff | The approval claims a review that did not happen, and the team trusts it | Read the Files changed view and leave at least one specific comment or a clear reason for approving |
| Pushing new commits after approval without asking for another review | The approved code is not the code that merges | Keep the approval rule that dismisses stale approvals, and request a new review after significant changes |
| Writing a pull request with no description | The reviewer must reverse-engineer the purpose from the code | Write a summary, the reason, the test you ran, and any risk areas |
| Force-pushing to a shared branch after review | Review comments lose their context, and teammates' commits can be lost | Push a new commit instead, or ask the team before any history rewrite |
| Leaving comments that say "wrong" with no reason | The author cannot act on the comment and the discussion stalls | Name the problem, the reason, and a suggested fix or question |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| Merge button is disabled with "review required" | The branch requires an approval that has not been given | Request a review from a teammate. Confirm the reviewer has access to the repository |
| Merge blocked by a required status check | A named automated check has not run or has failed | Open the check's log, fix the cause, and push a new commit |
| Branch is out of date with main | The protection rule requires the latest main before merge | Update the branch by merging main into it, or rebasing, then push and re-run checks |
| Approval disappeared after a push | Dismiss stale approvals is enabled and new commits were added | Ask the reviewer to review the new commits |
| Push to main rejected | Direct pushes are blocked by a pull request rule | Create a branch, push it, and open a pull request instead |
| Permission denied when pushing | Your account is not a collaborator, or the remote address points at a repository you cannot write to | Run git remote -v, confirm the address, and ask the owner to add you if you need access |
| Conflict message on the pull request page | Main changed in a file your branch also changed | Update your branch from main locally, open each conflicted file, remove the conflict markers and keep the correct content, stage the file, commit, and push |

## Resources

- GitHub documentation: https://docs.github.com/
- Git documentation: https://git-scm.com/doc
- OWASP, secure development and application security guidance: https://owasp.org/
