---
template: instructor
title: Instructor Notes - Week 3 | Page 4 - Facilitating the Group Git Lab
week: Week 3 - Git and GitHub
---

## Learning Objectives

- Form teams so every member has a real stake in the shared repository and the instructor can tell who did what.
- List the required evidence for the group lab and explain why each item is required.
- Verify the evidence from the GitHub interface with one fixed sequence of checks, recorded the same way for every team.
- Diagnose the three most common team problems (one member doing the work, a force-push accident, and unresolved merge conflicts) and choose an intervention for each.
- Apply the grading checklist consistently, and separate process failures from code quality concerns.

## Key Teaching Points

- Team setup decides most of the lab's outcome. Teams with clear roles and a shared repository early have time to fix problems. Teams that start late do not.
- Every member must commit their own work, create and merge a branch, and have a teammate review at least one of their pull requests. These are minimums.
- Verification is a fixed sequence of checks. Running the same checks for every team keeps grading consistent and makes disputes easier to settle.
- A force push to a shared branch can erase teammates' work. Branch protection should block it on main, and teams need a known recovery path if it happens anyway.
- A conflict left unresolved is a broken file. Check for conflict markers during verification.
- The grading checklist applies to process evidence first. Code quality is a separate concern and is not the basis for this lab's grade.
- Tell teams the rule for a member who stops contributing in the first session on the lab, before any problem arises.

## Lecture Content: Team Formation

Use the group set to form teams. Set the team size before creating groups, because size determines how many branches and reviews each member produces. Three or four members is a workable range. Smaller teams have fewer reviewers, and larger teams make individual contribution harder to see.

Assign one member to create the repository and add the other members and the instructor as collaborators. The owner manages the protection settings. Every member manages their own commits and reviews. Make this split explicit in the team's first message, because most team problems start with an unclear owner.

## Lecture Content: The Required Evidence

The lab requires evidence in three categories. Each has a check in the verification sequence below.

**Each member commits.** Every member has commits under their own account and Git identity. The commits should be real changes, not empty commits or placeholder files. Each member's commits should appear under their own name, not only in a merge made by someone else.

**Each member creates and merges a branch.** Every member creates a feature branch, pushes it, opens a pull request into main, and gets the change merged after review. A branch created but never merged does not meet the requirement. A branch merged without review does not meet the review requirement below.

**Another member reviews a pull request.** Each member's pull request is approved by a different team member before merge. The protection rule set up as described in the pull request part of these notes makes this review required.

## Lecture Content: How the Instructor Verifies the Evidence

Run the same sequence for every team and record the results in private grading notes.

1. **Check access.** The instructor's account should be a collaborator on the repository. If it is not, the setup is unfinished.
2. **Check main's protection.** The rule should require a pull request and at least one approval. Record the settings as they are. Protection turned off is a process failure even if the rest looks correct.
3. **Check commits by author.** Each member should appear with commits. Note any member with none, and any commit whose identity does not match the student's account.
4. **Check the pull request list.** Each member should appear as author of at least one merged pull request. Note open pull requests and pull requests closed without merge.
5. **Check each merged pull request's timeline.** The approval should come from a different member. Note any approved by the author, merged with no approval, or merged by an administrator without review.
6. **Check for unresolved conflicts.** Search the default branch for conflict markers, which begin with a run of less-than signs followed by the word HEAD. A marker on main means a conflict was committed.
7. **Check for rewritten history.** Look for signs that main was force-pushed, such as commits that disappeared or a history that no longer matches the pull requests. A rewritten main is a finding even if the work survived.

Keep the table private.

Verification shows process, not code quality. A merged and approved pull request can still contain a weak change. Raise code concerns in a separate note to the team and do not change the evidence grade because of them.

> **Teaching note:** When a check fails, ask the team to explain before drawing a conclusion. A missing approval can be a review dismissed after a new push, a reviewer who never got the notification, or a real bypass. The answer changes the response.

## Lecture Content: Common Team Problems and Interventions

**One member does all the work.** This is the most common problem, and the commit history shows it. Intervene early, well before the deadline. Ask the quieter members what they are responsible for, and give each a specific branch and a specific review. If a member still does not contribute after a clear assignment, record it and follow the course policy on individual contribution. Do not fill the gap with an easy task at the last minute, because that hides the process problem.

**Force-push accidents.** A member force-pushes main or a shared branch and overwrites teammates' commits. If protection blocks force pushes on main, the push is refused and nothing is lost. If it went through, the recovery path depends on what else holds the commits. A teammate's local clone may still have them, and the reflog on a machine that had them may recover them. Have the team check each clone for the lost commit, agree on restoring main from it, and turn on the force-push block before work continues. Teach `--force-with-lease` as the safer option in general, and state clearly that the lab requires no force push. The exact recovery steps depend on the Git version and each clone's state, so walk through them on the lab image before the lab opens.

**Merge conflicts left unresolved.** A team merges two branches, gets a conflict, and either commits the markers or abandons the merge. Markers in a committed file break it, and verification step 6 finds them. Ask the member who owns the file to resolve the conflict in their own clone, keep the intended change from both sides, and commit the resolution through a pull request so the review covers it. Teams should agree in advance who resolves conflicts in a shared configuration file.

## Lecture Content: The Grading Checklist

The checklist applies the required evidence as pass or not pass, the same way for every team. Before grading, compare it line for line with the grading checklist in the lab text. The lab text controls the grade. If its wording or items differ, update this list to match.

- Shared repository exists, with the instructor added as a collaborator.
- Main has a protection rule that requires a pull request.
- Main requires at least one approving review.
- Each member has commits under their own identity.
- Each member created at least one branch.
- Each member has at least one merged pull request.
- Each member's merged pull request has an approval from a different member.
- No conflict markers remain on the default branch.
- Main's history has not been rewritten by a force push, or the team has documented the recovery.
- The team has a short written note on ownership and review assignments.

Give each line a pass or not pass with a note for any failure. Do not give partial credit inside a line, because each line is already a minimum.

> **Teaching note:** A team that meets the checklist but approves its members' pull requests with one-word comments has met the process requirement. Note the concern for the team, but do not change the grade based on review depth, because the lab does not grade depth.

## Classroom Exercises

**Exercise 1: Run the verification sequence on a sample.** Give students a sample repository with a short history, a merged pull request approved by its author, and a conflict marker committed to a file. Ask them to run the seven checks in order and list findings. Expected findings: an author approval is not a valid review, and the conflict marker must be resolved. Students practice the sequence before verifying a real team.

**Exercise 2: The force-push response.** Describe a team where a member force-pushed main and erased a teammate's commit. Ask what the class would check first and what they would tell the team. Expected answer: find whether the commit still exists in another clone or in the reflog, agree with the team before restoring main, turn on the force-push block, and record what happened. The point is the order: find the work before anything else changes.

## Lab Setup and Scaffolding

**Prerequisites from earlier weeks.** Teams need the Git model, the branch and merge commands, and the pull request flow from the earlier parts of these notes. The `.gitignore` and secret-scan habits apply to the group repository from its first commit. 

**Group Git Collaboration (graded lab).** This is the team lab in the lab item "[L] Lab 3.2: Group Git Collaboration."

**Before students start.**
- Set the team size in the group set and create the groups.
- Check that branch protection is available on the repository type teams will use. Private repositories may need a paid plan. Decide before teams start, because changing it after work begins costs time.
- Compare the grading checklist in the lab text with the checklist in these notes.
- Give teams the force-push and conflict rules in the first session on the lab, so the rules are known before a problem happens.

**Timing.** Teams have repositories and protection in place midweek, so pull request review has time to happen. Final evidence is due at the end of the week.

**Trouble spots and fixes.** The team problems above cover the main risks. Two setup issues come up at the start. A student cannot be added as a collaborator because the username is wrong or the invitation was not accepted. Check the spelling and resend the invitation. A student's commits show a different name because the local Git identity was never set. Set it and push new commits, and note that older commits may stay unlinked.

## Dependencies and Interactions

The group lab depends on the GitHub setup in the earlier parts of these notes, the protection rules, the pull request flow, and the commit identity habits. It also depends on group sets and the instructor's access to each repository. If protection is set up wrong, the review evidence is wrong, and every later check that uses it is weakened.

The lab feeds later weeks. The protection rule and review record are the first pipeline controls, and week 5 adds automated checks to the same pull requests. The governance work in week 10 asks students to cite the approval record and the branch protection setting as evidence, so the records this lab produces must be kept and readable.

## Security Considerations

- **The review record is evidence.** A team that approves its own work, or bypasses review through a shared account or an administrator, has broken the control the lab teaches. Record each failure.
- **Shared accounts end accountability.** A shared login makes it impossible to say who committed or approved. Require a separate account for each member before verification.
- **Force pushes erase work and can hide tampering.** A rewritten main makes it hard to prove what was reviewed and merged. Block force pushes on main and record any rewrite.
- **Secrets in the team repository are the team's exposure.** A committed credential must be rotated and the history cleaned, following the response order in the secret hygiene part of these notes.
- **Collaborator access is ongoing access.** Ask teams to remove collaborators who leave, and remove the instructor's access when grading is complete.

## Modern Context

Team review on a shared repository is the default way most organizations build software. The practices in this lab, branch protection, required review, and an audit trail of commits and approvals, are the same practices large teams use, with more automation layered on. 

What has changed is the amount of automation. Many teams run tests and scans on each pull request and make the results a condition of merge. This course adds those checks in later weeks. 

## What's Current

- **Pull request review:** Peer review before merge is the standard team workflow, and the approval record is the usual evidence of review.
- **Branch protection:** Rules requiring review before merge are standard. Setting names and plan requirements change over time.
- **Automated checks on pull requests:** Teams commonly require tests and scans to pass before merge. The course adds these in later weeks.

## Reference Links

- https://docs.github.com/ - GitHub documentation for collaborators, branch protection, and pull request reviews.
- https://git-scm.com/doc - Git documentation for the team workflow commands, including the reflog and push options.
- https://education.github.com/ - GitHub Education, for student pack terms that may affect private repository plans.