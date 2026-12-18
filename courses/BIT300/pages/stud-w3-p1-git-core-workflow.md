---
template: page-f2
title: Week 3 | Page 1 - Git Core Workflow
week: Week 3 - Git and GitHub
---

## Learning Objectives

- Describe the four places where Git holds your work: the working tree, the staging area, the local repository, and the remote repository.
- Create a repository with git init, copy one with git clone, and record a commit with a clear message.
- Read the output of git status and git log, and state what each section tells you about the state of a repository.
- Create, switch between, and merge branches, and explain why changes are made on a branch rather than directly on main.
- Resolve a merge conflict by editing the conflict markers, staging the file, and committing the result.

## Why This Matters

Operations teams keep scripts, pipeline definitions, configuration files, and infrastructure code in version control. Git records who changed each file, when the change happened, and what the file looked like before. That record lets you find the change that broke a system and return to a known good version. The tools you will use in later weeks, including the automation and pipeline files you write yourself, all live in Git repositories. The group lab this week asks several people to change the same project without overwriting each other's work, and that depends entirely on the workflow in this page.

Git is also a security boundary. Whatever is committed and pushed is what a build, a deployment, or a teammate will receive. A stray file, a password typed into a config file, or an unreviewed change travels from your laptop to everyone else's copy. Checking what is staged before you commit is a basic control, not a formality. If you use SSH to reach your remote, the key pair you created in an earlier week is the credential that proves who you are.

The examples on this page use a made-up project called city-bike-tracker, which polls a bike-share station feed and stores the results. The commands and output are generic. Do not copy the sample names or addresses into your own work without changing them.

## The Four Places Git Keeps Your Work

Git does not have one copy of your project. It keeps the same files in four places, and each command moves changes from one place to the next. Understanding those places explains almost every Git error you will see.

| Place | What it holds | How files get there | Next step |
|---|---|---|---|
| Working tree | The files you see and edit in your editor | You save them | git add |
| Staging area (index) | The exact changes that the next commit will record | git add | git commit |
| Local repository | Every commit on your machine, with history | git commit | git push |
| Remote repository | The shared copy on a server such as GitHub | git push | git pull or git fetch on another machine |

### The working tree

The working tree is the folder on disk. When you edit a file, you change only the working tree. Git notices the change, but it does not record the change anywhere permanent until you stage it and commit it. This is why a file can be modified and still have no effect on history.

### The staging area

The staging area is a list of changes you have selected for the next commit. You add a file to it with git add. You can stage one file, a whole folder, or part of a file. Staging lets you split unrelated edits into separate commits, which makes history easier to read and review. A file can also be partly staged: the version you staged may differ from the version still sitting in the working tree.

### The local repository

A commit is a permanent record. Each commit holds a snapshot of the staged files, the author name and email, the date, a message, and a pointer to the commit before it. Git identifies each commit by a long hexadecimal hash. Commits form a chain, and that chain is the history you read with git log. Commits live in the hidden .git folder at the top of your project. Do not edit that folder by hand.

### The remote repository

A remote is another copy of the repository, usually on a hosting service. The default name for the main remote is origin. Pushing sends your local commits to the remote. Pulling brings commits from the remote into your local copy. Because every copy holds the full history, you can keep working when the network is down and synchronize later.

## Core Commands

### Setting your identity once

Git writes your name and email into every commit. Set them once per machine:

```bash
git config --global user.name "Sample Student"
git config --global user.email "sample@example.com"
```

This identity is a label. Any person can type any name into this setting, so the author field is not proof of who made a change. Teams that need stronger proof use commit signing and required reviews on protected branches.

### Creating a repository with init or clone

Use git init when you start a new project on your own machine:

```bash
mkdir city-bike-tracker
cd city-bike-tracker
git init -b main
```

The -b main option names the first branch main. Without it, older versions of Git name the first branch master. Output looks similar to this, though the exact wording varies by Git version:

```
Initialized empty Git repository in /home/student/city-bike-tracker/.git/
```

Use git clone when a repository already exists on a remote and you want a full local copy. Replace the placeholder with the address your host gives you:

```bash
git clone https://github.com/YOUR-ACCOUNT/city-bike-tracker.git
```

Clone creates a folder named after the repository, sets origin to the address you used, and checks out the default branch.

### Checking state with git status

git status is the command you run most often. It reports the branch you are on and the state of every file. Given a project with one edited tracked file and one new file, the output looks like this:

```
On branch main
Your branch is up to date with 'origin/main'.

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
        modified:   stations/fetch.py

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        stations/notes.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

Read the sections as follows:

- The first line names your current branch. Confirm it before you commit.
- Changes not staged for commit lists tracked files that differ from the last commit and have not been staged yet.
- Changes to be committed, which does not appear in this example, lists files already staged. Only these files go into the next commit.
- Untracked files are new files Git does not know about. Git never adds them automatically, which protects you from committing files you did not intend to share.

To see the exact edits, use git diff for unstaged changes and git diff --staged for staged changes. Review the second one before every commit.

### Staging and committing

Stage a specific file by name:

```bash
git add stations/fetch.py
```

Avoid git add . until you have checked git status. The dot stages every change in the folder, including files you created for testing, log files, or anything containing a secret. Naming each file keeps the commit exactly as large as you intended.

Commit the staged changes with a message:

```bash
git commit -m "Add timeout setting for station API calls"
```

A useful commit message has a short summary line, about 72 characters or fewer, written in the imperative mood. It says what the change does. If the reason is not obvious, add a blank line and a short paragraph that explains why. Messages such as "fixed stuff" or "update" make history useless to the next reader. If you run git commit without -m, Git opens your editor so you can write a longer message.

Remove a file from the staging area without losing your edits:

```bash
git restore --staged stations/fetch.py
```

### Reading git log

git log lists commits from newest to oldest. The default output is long, so most people use the one-line form:

```bash
git log --oneline --graph --all
```

Sample output:

```
* 8c41d0e (HEAD -> main, origin/main) Add timeout setting for station API calls
* 2a7f9b3 Create station fetch script
* f10e6c4 Initial commit
```

The hash at the start of each line identifies the commit. HEAD marks the commit your working tree is based on. origin/main shows where the remote main branch was the last time your machine talked to it. The graph column shows branching and merging as lines.

The full form shows authorship and dates:

```
commit 3f9a2c1e8b7d4a6f0c5e9b1a2d3f4e5a6b7c8d9e (HEAD -> main)
Author: Sample Student <sample@example.com>

    Add timeout setting for station API calls
```

Use git log to answer questions such as "which commit introduced this line" (git log -p on a file shows each change) and "who changed this file last" (git log -1 -- path shows the most recent commit that touched the path).

### Sending and receiving with push, fetch, and pull

Connect a new local repository to a remote once:

```bash
git remote add origin https://github.com/YOUR-ACCOUNT/city-bike-tracker.git
git push -u origin main
```

The -u flag links your local main to origin/main, so later pushes and pulls need no arguments. Run git remote -v to list the remotes a repository knows about.

Use git fetch to download commits from the remote without changing your working files. Use git pull to fetch and then merge the remote branch into your current branch. Fetching first and then reading the result with git log origin/main is the safer habit when you are unsure what someone else changed. Use git push only after you have confirmed the state with git status.

### Branches: create, switch, and merge

A branch is a movable label that points at a commit. New commits advance the branch you are on. Create a branch and switch to it in one step:

```bash
git switch -c feature/faster-refresh
```

Older tutorials use git checkout -b feature/faster-refresh, which does the same thing. The git switch command was added in Git 2.23. It handles branch changes only, while git checkout also restores files, which made it easy to misuse. Both forms work on current versions.

List branches with git branch. The current branch has an asterisk. Move between branches with git switch main. Switching changes the files in your working tree to match the branch you select, so commit or stash your edits first.

To combine a finished branch into main, switch to main and merge:

```bash
git switch main
git merge feature/faster-refresh
```

If main has not changed since you created the branch, Git performs a fast-forward merge. It simply moves main forward to the branch's last commit. If both branches have new commits, Git creates a merge commit that joins them. After a successful merge you can remove the label with git branch -d feature/faster-refresh. The commits remain in history.

Work on a branch, not directly on main. A branch lets you test and review a change before it affects the branch everyone else uses. If the change turns out to be wrong, you delete the branch or revert the merge. Nothing on main has to be rewritten to recover.

## Merge Conflicts

A conflict happens when two branches change the same lines of the same file, and Git cannot decide which version to keep. Git does not guess. It stops the merge, writes both versions into the file, and marks the spots with conflict markers. Git reports the conflict:

```
Auto-merging config/settings.txt
CONFLICT (content): Merge conflict in config/settings.txt
Automatic merge failed; fix conflicts and then commit the result.
```

The file then looks like this. Assume main changed the timeout to 30 and the feature branch changed it to 45:

```
api_base = https://example.com/stations
<<<<<<< HEAD
timeout_seconds = 30
=======
timeout_seconds = 45
>>>>>>> feature/longer-timeout
retry_count = 3
```

The marker lines mean the following:

- The line starting with `<<<<<<< HEAD` begins the version from your current branch.
- The line of equal signs separates the two versions.
- The line starting with `>>>>>>>` names the branch that is being merged in.

Fix a conflict in four steps.

1. Open the file and decide the correct final content. Sometimes that means keeping one side. Sometimes it means combining both, and sometimes it means writing something new. Do not pick a side without reading both.
2. Delete all three marker lines and the version you do not want. Leave exactly the lines you want to keep. Search the file for the string `<<<<<<<` before you go on. A leftover marker is a syntax error in most languages, and in a config file it can silently change behavior.
3. Stage the resolved file with git add config/settings.txt.
4. Commit the merge. Run git status first. Git reports "All conflicts fixed but you are still merging" when it is waiting for the commit. Then run git commit, which opens a prefilled merge message, or use git commit -m with your own message.

If you decide the merge was a mistake, cancel it with git merge --abort. Git restores the state from before the merge started.

Do not resolve a conflict by accepting one whole side without reading it. A conflict can sit next to a validation check, a permission setting, or a security control that one branch removed on purpose. Accepting the other side in a hurry can quietly remove that control.

## Applied: Hands-On Walkthrough

This walkthrough uses the city-bike-tracker project. Run each command in an empty folder on a machine where Git is installed. The output will differ slightly on your machine, and that is expected.

**Step 1. Create the repository and a first commit.**

```bash
mkdir city-bike-tracker
cd city-bike-tracker
git init -b main
printf "api_base = https://example.com/stations\n" > settings.txt
git add settings.txt
git commit -m "Add API base setting"
```

**Step 2. Confirm the history.**

```bash
git log --oneline
```

Expected: one line showing the commit message you wrote.

**Step 3. Create a feature branch and make a change.**

```bash
git switch -c feature/longer-timeout
printf "timeout_seconds = 45\n" >> settings.txt
git status
git diff
```

The status output lists settings.txt as modified, and the diff shows the added line. Nothing has been staged yet.

**Step 4. Commit the change on the branch.**

```bash
git add settings.txt
git diff --staged
git commit -m "Set request timeout to 45 seconds"
```

**Step 5. Change the same area on main.**

```bash
git switch main
printf "timeout_seconds = 30\n" >> settings.txt
git add settings.txt
git commit -m "Set request timeout to 30 seconds"
```

Both branches now changed the same line area. The merge will conflict.

**Step 6. Merge and resolve the conflict.**

```bash
git merge feature/longer-timeout
```

Git reports a conflict in settings.txt. Open the file, remove the markers, and keep one timeout value. For this exercise, keep 45 and remove the 30 line and the marker lines.

**Step 7. Finish the merge.**

```bash
git add settings.txt
git status
git commit -m "Merge longer timeout branch and keep 45 seconds"
git log --oneline --graph
```

The graph shows two lines of history joining at a merge commit. Then remove the finished label:

```bash
git branch -d feature/longer-timeout
```

**Step 8. Check that nothing is left behind.**

```bash
git status
```

The expected result is "nothing to commit, working tree clean." If it says otherwise, read the listed files and decide whether each one belongs in history before you commit anything else.

## Security Considerations

- **Review before every commit.** Run git status and git diff --staged, then commit. A file you did not mean to stage is much easier to catch here than after it has been pushed to a shared remote.
- **Treat every commit as permanent.** A later commit that deletes a password or key does not remove it from history. Anyone who clones the repository can still read the earlier commit with git log -p. If a secret reaches a commit, the secret must be changed, not just deleted from the file.
- **Do not trust the author field.** Git records whatever name the committer configured. It is useful for tracing and useless as proof of identity on its own.
- **Do not resolve conflicts blindly.** Read both sides before choosing. A removed validation check or access rule is a security defect that looks like an ordinary line change.
- **Use separate identities carefully.** Do not reuse a personal account on a shared lab machine. Remove stored credentials from shared computers when you finish.

These points support PLO3 (security for servers, networks, and AI/ML) because version control is where a change to a system first gets recorded. A record is only useful if it contains what you intended and nothing you did not.

## Real-World Context

Almost every operations and development team uses Git. The core model in this page has not changed in its basic form since Git was created. Commits, branches, and merges work the same way on a laptop, a build server, and a hosted platform. The practices around them have changed. Teams now expect commit messages that explain a change, short-lived branches, and a review before merging. Hosting platforms such as GitHub, GitLab, and Bitbucket add pull requests and access rules on top of Git, and self-hosted tools can do the same.

What changes from one organization to the next is the hosting and the policy. What stays the same is the command set and the idea that history is a record. An auditor, an incident responder, or a new team member reads that record to answer what changed, when, and by whom. A clean history with clear messages makes that work faster, and a messy one makes it nearly impossible.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Running git add . without checking status | Stages build output, logs, editor files, and sometimes secrets | Run git status, then add each intended file by name |
| Committing directly to main | Every change lands on the branch everyone uses, with no review point | Create a branch with git switch -c before editing |
| Writing vague messages such as "fixed stuff" | The history cannot explain why a change exists | Write a summary line in the imperative mood and add a reason if needed |
| Committing a file that still contains conflict markers | The file is broken, and the broken state is now recorded | Search for the string <<<<<<< before committing a merge |
| Using git commit -a without reviewing | Picks up every modified tracked file, including ones you did not intend to change | Stage files individually and read git diff --staged first |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| git: command not found | Git is not installed on this machine | Install it with your distribution's package manager, for example sudo apt install git on Ubuntu or Linux Mint |
| Author identity unknown | user.name or user.email is not set | Run git config --global user.name and git config --global user.email with your values |
| fatal: not a git repository | The command was run outside the project folder | Use pwd to check the location, change into the project folder, or run git init if the project is new |
| Push rejected with "fetch first" | The remote has commits your local copy does not have | Run git pull, resolve any conflict, then run git push again |
| Local changes would be overwritten by merge | Uncommitted edits touch a file the pull needs to change | Commit the edits, or run git stash, pull, and then git stash pop |
| refusing to merge unrelated histories | The two repositories were created separately and share no commits | Confirm that you have the right remote. Use --allow-unrelated-histories only when you know why the histories are unrelated |
| Changes do not show in git status | The folder is not the one you edited, or the file is ignored | Confirm the path with pwd and check ignore rules with git check-ignore -v path |

## Resources

- Git documentation: https://git-scm.com/doc
- GitHub documentation: https://docs.github.com/
- OWASP, general application and secure development guidance: https://owasp.org/
