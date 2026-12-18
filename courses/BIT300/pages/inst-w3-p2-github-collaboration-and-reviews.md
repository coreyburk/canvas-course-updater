---
template: instructor
title: Instructor Notes - Week 3 | Page 2 - GitHub Collaboration, Pull Requests, and Branch Protection
week: Week 3 - Git and GitHub
---

## Learning Objectives

- Explain how a team repository, its remote, and each member's clone fit together, and set up collaborators, including the instructor as a verifier.
- Describe what a pull request records: commits, changed files, discussion, review states, and the merge.
- Configure branch protection on main to require a pull request and at least one approval before merge.
- Explain CODEOWNERS as a way to route review to the people responsible for part of the code.
- Verify a team's commits, branches, pull requests, and reviews from the GitHub interface, and recognize evidence that does not prove what it seems to.

## Key Teaching Points

- A team repository is one remote that every member clones. Each member works on a branch in their own clone and pushes that branch to the shared remote.
- A pull request is a request to merge one branch into another. It holds the commits, the diff, the discussion, the review states, and the record of who merged it.
- Branch protection is enforced by the hosting platform, not by good intentions. It can block direct pushes, require pull requests and approvals, and block force pushes.
- A person who opened a pull request cannot approve it on GitHub. A review only counts when someone other than the author gives it. The rule must enforce that, not the team's good faith.
- CODEOWNERS maps paths in the repository to owners. When a rule requires code owner review, a change to an owned path needs that owner's approval.
- A commit history shows who committed. It does not show who reviewed. Review is shown in the pull request timeline and its approval records.
- Commit author emails must match an email linked to the student's GitHub account, or the commits do not appear under the student's profile.
- Branch protection on a private repository may depend on the repository's plan.

## Lecture Content: Shared Repositories and the Remote

On a Mint clone, the remote is named origin and points to the GitHub copy. A team repository uses the same setup with several people pushing to the same origin.

The team lab creates one repository, owned by one member, and adds the other members as collaborators. Each member clones it, creates a branch, commits, and pushes the branch. Nobody needs to push directly to main, and once protection is on, that is blocked.

## Lecture Content: Pull Requests as the Unit of Review

A pull request is where a branch becomes a proposal. The student pushes a branch, opens a pull request into main, writes a title and description, and assigns a reviewer. The page shows the commits, the files changed, the conversation, and the checks.

The review flow runs in order. The author pushes a branch and opens the pull request. A teammate reads the changed files, comments where needed, and submits a review with one of three states: comment, approve, or request changes. The author responds and pushes more commits to the same branch, which updates the pull request. When the required approvals are present and checks pass, the change is merged.

GitHub offers three merge methods: a merge commit, a squash merge, and a rebase merge. The course does not require one. A squash merge collapses a branch's commits into one commit on main, so the individual student commits no longer appear on main. They still exist on the pull request page, and that is where the instructor verifies them.

## Lecture Content: Branch Protection and Required Reviews

Branch protection is set in the repository settings for main. The rules that matter this week are these:

- **Require a pull request before merging.** Blocks direct pushes to main.
- **Require approvals.** Sets the number of approving reviews needed. The group lab requires at least one approval from another team member.
- **Dismiss stale approvals when new commits are pushed.** Forces a new look when the author changes a branch after approval. This ties an approval to the exact change the reviewer read.
- **Require status checks to pass.** Blocks merge until named checks pass. Later weeks add checks, so this can stay off until a check exists.
- **Block force pushes and branch deletion.** Keeps main's history intact.
- **Include administrators.** Applies the rule to repository administrators. If this is off, an administrator can bypass the rule.

Explain the reason for each rule in plain terms. The rules make the process hard to skip. They do not make the code correct. A reviewer who approves a bad change has satisfied the rule and still let the change through, so the review is only as good as the reviewer's reading.

## Lecture Content: CODEOWNERS as a Concept

CODEOWNERS is a file in the repository that maps path patterns to owners. A team uses it to say who must review changes to, for example, the pipeline file or the security settings. GitHub reads it when a pull request is opened.

Teach the concept first: a change to a sensitive path needs review from the person responsible for that path. The syntax is secondary. The setting that makes code owner review required sits with the branch protection rules above.

## Lecture Content: How the Instructor Verifies Group Work

The instructor verifies from the GitHub interface, using the instructor's account added to each team repository as a collaborator. Record results in private grading notes, not in comments students can see.

**Commits by each member.** Open the commit history and filter by author, or use the contributors view in the repository insights. Each member should appear with commits of their own. A member who appears only in a merge made by someone else has not shown individual work. Check that author names and emails match each student's account. Unlinked commits are the first sign of an identity problem.

**Branches created and merged by each member.** Check the branch list and the pull request list. Each member should have created a branch that appears as a merged pull request into main. A created but unmerged branch does not meet the requirement.

**Reviews by another member.** Open each merged pull request and read the timeline. The approval should come from a teammate who is not the author. An author approval, or a merge with no approval, is a finding to raise with the team and record.

**Protection in place.** Check the protection settings on main. The rule should require a pull request and at least one approval. This checks the setup, not the behavior, and it matters because a team with protection turned off makes the review evidence meaningless.

Verification has limits. An approval can come from a teammate who did not read the change, and the commit history cannot separate good work from bad. The instructor confirms that the process happened and reads a sample of reviews. Code quality is not graded through the GitHub interface alone.

## Classroom Exercises

**Exercise 1: Read a pull request as a reviewer.** Put a sample pull request on screen with a short description, a few changed lines, and two review comments. Ask what the reviewer should check before approving. Expected answers: the change matches the description, the comments were addressed, the change does not add a credential or an ignored file, and the test steps work. The point is that approval is a statement about the change.

**Exercise 2: Predict what protection blocks.** Ask students to list what they would try on a protected main: a direct push, a force push, a merge without approval, and a branch delete. Expected answers: with the pull request and approval rules on, direct pushes and unapproved merges are blocked; with the force-push and deletion rules on, those actions are blocked. Ask which of these would have stopped a team's last accident.

**Exercise 3: Verify a small sample.** Give students a short list of commits and pull requests from a sample repository and ask which members did the work and which approvals are real. Expected answer: a merged pull request approved by its own author is not a real review, and an unlinked commit identity needs a follow-up.

## Lab Setup and Scaffolding

**Prerequisites from earlier weeks.** Teams need the Git model and commands from the first part of these notes. Each member needs a GitHub account with a linked email, able to push over the method the lab image supports (HTTPS with a token, or SSH). Each member needs a Git identity set on the Mint VM.

**Group Git Collaboration (graded lab).** The lab requires a shared repository, branch protection with a pull request and a review by another member, and merged work from each member. Team members set up the repository and invitations. The instructor's GitHub account must be added as a collaborator to each team repository.

**Setup checks for the instructor.**
- Branch protection on a private repository may require a paid plan. Decide before the lab opens which plan teams use, and do not let teams discover a gap after work has started.
- Set the team size in the group set before creating groups.
- Test whether a pull request author can approve their own pull request, and make sure students see the same behavior.

**Trouble spots and fixes.**
- A member's commits do not appear under their profile. The commit email is not linked to their account. Ask them to add the email to the account and push a new commit. Older commits may stay unlinked, and the instructor should note that.
- A pull request cannot merge because approval is missing. Either no one has approved yet, or the approval was dismissed after new commits. The timeline shows which.
- A teammate merged without review. Either the protection rule does not require approval, or administrators can bypass it. Check both settings, then raise the issue with the team.
- A student asks the instructor to approve their pull request. Decline. The instructor verifies the process and does not review team code. An instructor approval would not count as the peer review the lab requires.
- A team shares one account. Each member needs a separate account. A shared login makes the author and reviewer impossible to separate, so ask the team to split it before verification.

## Dependencies and Interactions

Pull requests and branch protection depend on the Git model in the first part of these notes. They also depend on GitHub account setup, which ties to the identity and credential habits from week 1 and the Git lab. This is the first point in the course where a second person checks a change before it reaches main. Later pipeline weeks attach automated checks to the same pull request flow, and the protection rule set here is where those checks will be required.

The verification method depends on a clean audit trail. Wrong commit identities and shared accounts break the record of who did what. The governance work in the final weeks relies on approval records as evidence.

## Security Considerations

- **Review is a control only with the right settings.** A review requirement that an administrator or an author can bypass is not a control. Teach the settings as enforcement and the review as the human check.
- **Protection stops the most common team mistake.** Under time pressure, students push a fix straight to the branch the team depends on. Protection makes that impossible.
- **Force pushes erase work.** Blocking them on main keeps history intact. Students who have not lost work often underestimate this risk.
- **Accounts must be personal.** A shared account breaks accountability and makes verification meaningless. Treat it as a process failure to correct.
- **Collaborator access is access.** Every collaborator can push to unprotected branches. Limit each team to its members and remove access when the team finishes.

## Modern Context

Pull requests and branch protection are the standard review workflow on the major Git hosting platforms. Feature names and settings change over time, so use the labels from the current interface in class.

The review model has not changed: a change is proposed, read by someone else, approved or changed, and merged under a rule. Many teams now add automated checks, required code owner review, and merge queues. Those are later topics. A rule requiring code owner approval is stronger than a general approval rule, and that difference matters for the governance work later in the course.

## What's Current

- **Pull requests:** The request, review, and merge model is the standard workflow on major platforms.
- **Branch protection rules:** Rules requiring pull requests, approvals, and checks before merge are standard. Setting names change over time.
- **CODEOWNERS:** Path-based code owner review routes review to owners of sensitive paths.
- **Dismissing stale approvals:** Requiring a new review after new commits is available on protected branches.

## Reference Links

- https://docs.github.com/ - GitHub documentation for pull requests, branch protection, CODEOWNERS, and collaborators.
- https://git-scm.com/doc - Git documentation for the commands behind the pull request workflow.
- https://education.github.com/ - GitHub Education, for student pack terms and eligibility.