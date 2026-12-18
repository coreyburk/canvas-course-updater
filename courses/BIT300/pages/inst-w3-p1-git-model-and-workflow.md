---
template: instructor
title: Instructor Notes - Week 3 | Page 1 - The Git Model and Daily Workflow
week: Week 3 - Git and GitHub
---

## Learning Objectives

- Describe the four places a change lives in Git (working tree, staging area, local repository, remote repository) and name the command that moves a change to the next place.
- Use the core commands (init, clone, add, commit, push, pull, branch, switch or checkout, merge, status, log) in a correct sequence.
- Explain why work happens on a feature branch and why main should stay in a releasable state.
- Resolve a merge conflict by reading the conflict markers and deciding which lines to keep.

## Key Teaching Points

- Git tracks changes in four places. Most week 3 confusion comes from students not knowing which place a change is in.
- `git status` answers "where is my change right now." Students should run it before and after every step.
- `git add` stages a change. It does not save anything to history. `git commit` saves the staged change to the local repository.
- `git push` sends local commits to the remote. `git pull` fetches remote commits and merges them into the current branch. Most rejected pushes are solved by pulling first and reading the output.
- A feature branch lets a team change code in isolation and review it before it reaches main.
- A conflict happens when two branches change the same lines. Git stops and asks a person to decide, because only people know what the line should say.
- A `.gitignore` must exist before the first commit. A file committed once stays in history even after it is deleted or ignored later.

## Lecture Content: The Four Places Work Lives

Start with a whiteboard pipeline and have students name each stop. The same change means something different at each one.

```text
Working tree   edit files on disk
     |         git add <file>
Staging area   changes chosen for the next commit
     |         git commit -m "message"
Local repo     commits saved on this machine
     |         git push
Remote repo    commits shared with the team (GitHub)
```

The working tree is the files students edit. Nothing about a change is recorded in history until it is staged and committed. The staging area lets a student choose which edits belong together in one commit, so a commit can hold one logical change even when the working tree holds several unrelated edits. That is why `git add` is a separate step.

The local repository is the full history on the student's machine. A commit is a snapshot with a message, an author, and a parent commit. The remote is another copy of the history, on GitHub in this course. The two copies stay in step only when the student pushes or pulls.

> **Teaching note:** Students often think `git add` saves their work. Ask what happens to a staged file that is never committed if the laptop is wiped. The commit never happened, so history does not have it. Repeat the question after a commit and a push to show the difference.

## Lecture Content: Core Commands and What Each One Changes

Present the commands in the order a student uses them on a new project. Use a sample project, not the group lab repository.

- `git init -b main` creates a repository and names the first branch main.
- `git clone <url>` copies a remote repository, with its full history, into a new folder.
- `git status` shows the branch, staged changes, unstaged changes, and untracked files. It changes nothing.
- `git add <file>` stages one file. `git add .` stages everything in the folder, which is the step most likely to stage a secret by accident. Teach students to read `git status` between the two steps.
- `git commit -m "message"` saves the staged changes as a commit. A useful message says what changed and why.
- `git switch -c <name>` creates and switches to a branch. `git switch <name>` moves to an existing branch. The older `git checkout -b` and `git checkout` do the same jobs and still appear in most tutorials.
- `git merge <branch>` brings another branch's commits into the current branch. A fast-forward merge moves the pointer when the current branch has no new commits. A merge commit records the join when both branches have new commits.
- `git push -u origin <branch>` pushes a new branch and sets the upstream, so later pushes and pulls need no extra arguments.

> **Teaching note:** Teach `switch` for moving between branches and `restore` for discarding edits, then mention that `checkout` still appears everywhere. The point is that students can read both.

## Lecture Content: Branch Strategy for the Team Lab

A branch strategy sets rules for what lives on main and what lives elsewhere. Present one simple rule set.

- Main holds code that could be run or deployed. Once the group lab's branch protection is on, nobody can push to main directly.
- A feature branch holds one change. Its name says what the change is, such as `add-setup-steps`, so a reviewer can tell from the name alone.
- A feature branch merges to main only after review and any required checks pass. Reviews and checks are covered in the pull request part of these notes.
- A merged branch can be deleted. Its commits stay in main's history.

## Lecture Content: The Merge Conflict Demonstration

This demonstration opens the week. It is short, it fails on purpose, and it gives students a real experience of the decision Git asks them to make.

Set up a sample repository with one file, such as `notes.txt`, holding three lines on main. Ask two volunteers to each branch from main. Each changes the same line, commits, and the class merges the first branch into main, then the second.

The second merge stops with a conflict. Git writes markers into the file. The text depends on the branch names, but the layout is the same:

```text
<<<<<<< HEAD
the line as it is on main
=======
the line as it was changed on the other branch
>>>>>>> other-branch
```

Walk through the resolution: delete the markers, keep the correct text or write a line that combines both changes, run `git add` on the file, and commit to finish the merge. Then ask what would have happened if both students had pushed to main without merging. The second push is rejected, and the pull that follows shows the same conflict.

Draw out two points. Git does not guess which change is right. And a file with markers still in it is not a finished merge. It can be committed by accident, and the group lab checks for that.

> **Teaching note:** Ask the class to predict which line will conflict before the merge runs. Students who predict correctly usually grasp the idea. Do not explain the merge algorithm.

## Classroom Exercises

**Exercise 1: Trace one change through the four places.** Ask a student to edit a sample file and say the command at each stop. Expected sequence: edit in the working tree, `git add`, `git commit`, `git push`. Ask what `git status` shows after each step. The point is that teammates cannot see the change until the push.

**Exercise 2: What belongs in a repository.** Put a password, an API token, a `.env` file, a compiled binary, an editor settings folder, and a source file on the screen. Ask students to sort them into "commit" and "do not commit" and say why. Expected answers: credentials, tokens, and `.env` files do not belong; build output and large binaries do not belong; editor settings are personal and usually ignored; source files do belong. Connect this to the `.gitignore` material in the secret-hygiene part of these notes, and stress that the decision happens before the first commit.

**Exercise 3: Conflict in front of the class.** Run the demonstration with two volunteers. Expected outcome: the markers appear, the class reads them, and the resolution is a deliberate choice. Ask which resolution the class would pick. There is no single right answer; the point is that a person decides.

## Lab Setup and Scaffolding

**Prerequisites from earlier weeks.** Students need the Linux Mint control VM from the Systems Setup lab, with SSH key access to the Ubuntu Server VM from week 1. Git must be installed on Mint (`sudo apt install git`), and students check the version. Each student needs a GitHub account and must set `git config --global user.name` and `git config --global user.email` on Mint. Students who skip the identity step produce commits with no author name, and the instructor cannot connect those commits to a student during verification.

**Git Exercises (graded practice).** This is the individual practice item for the week. Students practice branching, merging, and reading `git log` on a sample repository, not on the group lab repository.

**Group Git Collaboration (graded lab).** The lab item is titled "[L] Lab 3.2: Group Git Collaboration." The lab's structure is covered in the group lab part of these notes.

**Trouble spots and fixes.**
- Git asks for a password over HTTPS. GitHub does not accept account passwords for Git operations. Students need a personal access token or the browser login flow.
- A push is rejected as non-fast-forward. The remote has commits the local branch lacks. The fix is `git pull`, read the output, resolve any conflict, then push. Do not teach `--force` as the fix in this week.
- The default branch is master on some older setups. `git init -b main` avoids this.
- A student committed a file they did not mean to commit. `git rm --cached <file>` stops tracking it, and `.gitignore` prevents a repeat. Be direct that this does not remove the file from history. The secret-hygiene part covers that case.
- A conflict was resolved by deleting one side, and a teammate's change is gone. Ask the student to check `git log` and `git diff` on the merge commit and compare against the branch that was merged.

## Dependencies and Interactions

Git depends on the Mint control VM and the SSH key setup from week 1, which students may also use for Git over SSH. The pipeline thinking from week 2 explains why main must stay releasable. This week's habits feed later weeks: week 5 runs automated tests on each push, and week 6 keeps container and infrastructure definitions in the same repository. Every later lab stores its files in Git, so a mistake made now (a committed secret, a direct commit to main, a conflict left in a file) reaches the later labs.

Git also carries the security thread. The `.gitignore` file and the secret scan depend on the commit habits taught here. The branch protection in the group lab depends on students using branches and pull requests rather than direct pushes.

## Security Considerations

- **History is permanent.** A file committed and deleted later is still in history, and anyone who clones the repository can recover it. Teach this first, before the commands.
- **`git add .` is a risk.** It stages `.env` files and key files along with everything else. Students should read `git status` before every commit.
- **Identity mistakes weaken the audit trail.** A commit under someone else's name makes the record of who made a change wrong. In a classroom this is a small problem. In an organization it is a real one.
- **Conflict markers in committed files.** A file with markers can reach main if no check runs. The review step and later pipeline checks are the controls.
- **Force push rewrites shared history.** It can erase a teammate's commits. Teams agree that nobody force-pushes to a shared branch.

## Modern Context

Git is the standard version control tool across the industry. The core commands in this part have been stable for many years. Most of the change has been in the surrounding tools: hosting platforms, pull request workflows, and CI systems. `switch` and `restore` were added in newer releases to split jobs that `checkout` did both of. Students will still see `checkout` in older tutorials and repositories, so teach both.

Main replaced master as the default branch name on most hosting platforms, but older repositories and examples still use master. Students should check which branch a repository uses before assuming.

## What's Current

- **Core Git commands:** `add`, `commit`, `push`, `pull`, `merge`, and `branch` are stable. `switch` and `restore` are the newer, narrower alternatives to `checkout`.
- **Default branch name:** Main is the default on current hosting platforms. Older repositories often use master.
- **GitHub credentials for Git:** Account passwords are not accepted for Git over HTTPS. Students use personal access tokens or the browser login flow.

## Reference Links

- https://git-scm.com/doc - Official Git documentation, including the reference page for each command used this week.
- https://docs.github.com/ - GitHub documentation for repositories, branches, and pull requests.
- https://www.nist.gov/cyberframework - NIST Cybersecurity Framework home page, used by the later governance work.