---
template: page-f2
title: Week 7 | Page 2 - Reviewing AI-Generated Pipeline Changes and Approval Gates
week: Week 7 - Security
---

## Learning Objectives

- Describe how an AI tool can draft a pipeline change, and state what the drafting tool cannot know about your environment.
- Identify at least five error types that AI-drafted pipeline changes commonly contain, including permissions, unpinned versions, plain-text secrets, skipped tests, and ungated deploys.
- Review a proposed diff line by line and record each finding with the reason it matters.
- Explain what an approval gate is and how it stops a deploy until a named human approves.
- Describe what a permission limit looks like in practice, for the tool and for the pipeline identity.

## Why This Matters

An AI tool can write a pipeline file in seconds. It can add a test stage, change a deploy step, or reorganize jobs, and the result often looks correct. That speed is the risk. A reviewer who accepts a plausible-looking change without reading it can merge a broken test gate, a deploy with no approval, or a credential in plain text. The change still goes through the same pipeline as human work, so the review step is the control that matters.

Lab 7.2: AI Pipeline asks you to have an AI tool draft a change to a course pipeline file, find at least one error or unsafe change, fix it, and add a required approval gate before anything deploys. This page teaches the review method and the gate concept on a made-up file. It supports PLO2 (pipelines) and PLO3 (security), and builds on the Git review habits from earlier weeks.

## How an AI Tool Helps Draft a Pipeline Change

A coding tool that works in your repository can read the existing files, propose edits, run commands, and show a diff of what it changed. You describe the goal in plain language, such as "add a test stage that runs before the deploy job." The tool then produces a draft. Some tools make the edits directly in the working folder. Others produce text that you copy into the file. The lab uses a tool that edits files in a lab folder, so the diff is the thing you review.

Think of the tool as a fast junior contributor with no memory of your environment. It is good at the shape of a file: indentation, a standard job layout, common step names. It does not know which secrets exist, which branch is protected, or which team must approve a deploy. Any value it invents to fill a gap is a guess, and guesses in a pipeline can be harmful.

The tool's output is a proposal, and a person who has read it decides whether to merge it.

## Errors AI Drafts Commonly Contain

AI-drafted pipeline changes tend to fail in the same few ways. Learn the pattern, because the review step is much faster when you know what to look for.

### Wrong permissions

Drafts often grant broad permissions because a broad setting makes the example work. A line such as `permissions: write-all` gives every step write access to the repository and its packages. A test job needs read access only. The fix is to start from read-only and add a single write permission to the job that publishes, which is the same least-privilege habit covered in the security page for this week.

### Unpinned versions

A pinned version names one exact release. An unpinned version follows whatever is newest, which means the pipeline can change without anyone editing it. Common examples include an action referenced by a branch name instead of a version, a base image with the tag `latest`, and an install command that does not name a version. Pinning makes the result repeatable and makes a scan result comparable across runs. The fix is to name a version, and where the platform supports it, a full commit identifier for third-party actions.

### Secrets in plain text

The AI tool sometimes writes an example value directly into the file, because it is trying to show a working example. It may also write a token into a shell command. Any credential in the file, even a placeholder that looks like a real one, is a finding. The fix is a reference to a named secret in the platform's secret store.

### Skipped or weakened tests

A test stage can be defeated in small ways. A draft might add `|| true` to a test command, which makes the command succeed even when the tests fail. It might mark a test step as optional, move it after the deploy, or limit it to a branch that never receives changes. Read every test line and ask one question: if the tests fail, does the pipeline stop? If the answer is no, the stage is decorative.

### Deploy steps without gates

A draft may add a deploy job that runs automatically on every push to any branch. Nothing requires a review, a passing test, or an approval before the deploy starts. A deploy job should depend on the test job, run only from the protected branch, and wait at an approval gate, which is covered below.

### Other errors to watch for

- **Invented names.** The tool may reference a secret, host, environment, or file that does not exist in your repository. The run fails, or worse, it succeeds against the wrong target.
- **Changed behavior outside the request.** A tool asked to add one stage may also rename jobs, change triggers, or edit unrelated steps. Those changes are not in the request, so each one needs a reason.

## Reviewing a Diff Line by Line

A diff shows what changed: lines added, lines removed, and lines that stayed the same around them. Review the whole diff, not the summary the tool gives you. The summary describes what the tool intended, and the diff shows what it did.

Use this method for every AI-generated change:

1. **Read the request again.** Write down in one sentence what the change was supposed to do. Anything in the diff that does not serve that sentence needs a reason.
2. **Check the trigger.** Confirm when the pipeline runs and on which branches. A new trigger is a change in exposure.
3. **Check permissions.** Find every permission line and confirm each one is the smallest needed by the job it sits in.
4. **Check versions.** Find every image, action, and package reference. Confirm each one names a version.
5. **Check secrets.** Search the diff for anything that looks like a password, a token, a key, or an address. Every hit must be a secret reference, not a value.
6. **Check the order of the jobs.** Confirm that the test job runs before the deploy job, and that the deploy job depends on it.
7. **Check failure behavior.** Confirm that a failing test or a failing scan stops the pipeline.
8. **Check the gate.** Confirm that the deploy waits for an approval that a human must give.
9. **Save the unedited diff.** Record the tool's proposal before you change it, so the review itself can be shown later.

A line you cannot explain is a line you should not merge.

## Worked Review on a Made-Up Pipeline

The following file is a made-up pipeline for a service called `example-org/orders-api`. It was drafted by a tool. It is not the lab file, and its values are placeholders. It uses a documentation-only address range for the host.

```yaml
name: orders-pipeline
on: push

permissions: write-all

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@main
      - run: pip install pytest
      - run: pytest || true

  deploy:
    needs: test
    runs-on: ubuntu-latest
    env:
      DEPLOY_PASSWORD: EXAMPLE-NOT-A-REAL-SECRET
    steps:
      - run: ./deploy.sh --host 192.0.2.10
```

**Pass 1: Read the request.** The request was to add a test stage before deploy. The file does add one, so the basic shape is right. Keep that in mind as you look for problems. The shape does not guarantee the content.

**Pass 2: Check the trigger.** `on: push` runs the pipeline on every push to every branch. The deploy job then runs for every branch too. The trigger is the first finding. A deploy should run only from the protected branch.

**Pass 3: Check permissions.** `permissions: write-all` applies to every job. The test job reads code and runs tests, so it needs read access only. This is a finding in the test job and in the deploy job, and the fix starts with a read-only default.

**Pass 4: Check versions.** `actions/checkout@main` follows a moving branch. The next run may use different code than the last one. This is a finding. `pip install pytest` installs whatever version is newest. For a teaching pipeline, a pinned version is safer, and the fix is to name the version.

**Pass 5: Check secrets.** `DEPLOY_PASSWORD` has a value written into the file. Even though the value is a placeholder, the pattern is the error. The file shows how a real password would be stored, which is the wrong way. This is a high-priority finding. The fix is a secret reference, and the value should be treated as exposed if it was ever real.

**Pass 6: Check the order.** `needs: test` makes deploy wait for test. That part is correct, so no finding here.

**Pass 7: Check failure behavior.** `pytest || true` runs the tests and then succeeds regardless of the result. A failing test does not stop the pipeline, so the test stage cannot block a deploy. This is the most serious logic error in the file, because the deploy will still run after failed tests.

**Pass 8: Check the gate.** The deploy job has no approval step and no environment requirement. Nothing stops it from running once the test job succeeds. This is the gate finding, and it is covered in the next section.

**Pass 9: Record.** The findings are: write-all permissions, a floating action reference, an unpinned install, a plain-text secret, ignored test failures, a deploy from any branch, a hardcoded host, and no approval gate.

Here is the corrected pattern for the parts that matter most. The test job reads code, the test failure stops the pipeline, the secret is a reference, and the deploy runs only from the protected branch and waits for a gate:

```yaml
name: orders-pipeline
on:
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  test:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v4
      - run: pip install pytest==8.3.3
      - run: pytest

  deploy:
    needs: test
    runs-on: ubuntu-latest
    environment: production
    permissions:
      contents: read
    env:
      DEPLOY_PASSWORD: ${{ secrets.DEPLOY_PASSWORD }}
    steps:
      - run: ./deploy.sh --host ${{ vars.DEPLOY_HOST }}
```

Pin pytest to the version you tested with. Set the environment and its reviewers in the platform settings, not in the file.

Read the corrected file the same way you read the draft. Ask what each line does and whether it is needed. The corrected file is an example of the pattern on made-up data, not a model for your lab deliverable.

## Approval Gates

An approval gate is a required human decision that sits between a pipeline stage and the action that follows it. When the pipeline reaches the gate, it stops and waits. The deploy does not start until a named person approves it, and the approval is recorded. If nobody approves, the run stays paused or fails.

A gate differs from a review comment. A comment is advice a person may read; a gate is a control the platform enforces, and editing a file cannot skip it.

Two common forms appear in course tools:

- **Environment protection rules.** In GitHub Actions, a job that names an environment can require one or more reviewers before it runs. The reviewers are set in the repository settings, not in the pipeline file.
- **A manual approval step.** Jenkins has an `input` step that pauses a pipeline and shows a prompt. Only a user with permission to proceed can continue it.

A gate is effective only if its rule lives outside the file the tool edits, and if the approver did not write the change. Otherwise the tool can remove the gate in the same diff, or the author approves their own work.

The lab asks for a screenshot of the gate blocking a deploy. A correct gate shows the run paused at the approval point, with the deploy job not started.

## Permission Limits in Practice

A permission limit is a boundary on what an identity, human or automated, can change. In a pipeline, limits operate at several levels, and each level stops a different kind of mistake.

- **Tool scope.** The AI tool may read and write only the lab repository folder. It cannot see the student's home directory, SSH keys, or cloud credentials. A tool that cannot see a credential cannot send it anywhere.
- **Token scope.** The pipeline token has only the permissions each job needs. A test job has read access. A publishing job has write access only for the registry it publishes to.
- **Branch scope.** A protected branch requires a pull request, a review, and passing checks before a change lands. The AI tool may propose a change on a feature branch, but it cannot merge to the protected branch without a review.
- **Deploy scope.** The deploy identity can reach only the one target it deploys to. It cannot change other servers or read other secrets.
- **Approval scope.** The approver did not author the change, and the rule lives in the platform.

These limits are most useful together. A tool that cannot write to a protected branch, cannot see a deploy credential, and cannot approve its own change has little room to do lasting damage, even when its draft contains an error.

### The sandbox in plain words

The lab runs the AI tool inside a Docker container. A container is an isolated environment that runs a program with only the files you give it. In this lab, the container is given one folder: the lab repository. Nothing else on the lab machine is mounted into the container. That means the tool sees the repository files and nothing else. It does not see the SSH keys, the cloud credentials, or the rest of the home directory, because those files are not inside the container.

The sandbox limits what the tool can see. It does not stop a bad change inside the repository, so review still matters. The sandbox protects the rest of the machine; the review protects the pipeline. The lab handout gives the exact Docker setup and tool installation steps.

The container also has internet access, because the tool must reach its service. That is why no credential belongs inside it.

## The Data Rule

The data rule applies to every tool in this lab, and it applies to every chat you have with an AI tool for course work.

- Use **sample configuration only**. A sample pipeline, a sample deploy script, and a made-up host name are acceptable.
- Do not paste **student data** into a tool. That includes names, student numbers, grades, emails, and anything that identifies a person.
- Do not paste **institutional data** into a tool. That includes internal host names, network addresses, account names, and internal documents.
- Do not paste **real keys, tokens, or passwords** into a tool. If one appears in a file, remove it from the file before the tool sees the file, and rotate it.
- Use **placeholder values** such as `EXAMPLE-NOT-A-REAL-SECRET` and documentation address ranges in every example you share.

If you are unsure whether something is sample data, treat it as data you may not share. Ask the instructor before you paste it.

## Security Considerations

- **Review every AI-generated change as untrusted.** A draft is a proposal. It may contain errors, invented names, and unrequested changes, however confident its summary sounds.
- **Never accept a plain-text secret.** Replace the value with a reference, and treat any real value that appeared as exposed.
- **Protect the gate.** Keep approval rules in platform settings, and keep approval rights with people who did not author the change.
- **Keep the tool's reach small.** Give the tool one folder, no credentials, and no write access to protected branches.
- **Record the evidence.** Save the unedited diff, the commands the tool ran, and the gate screenshot. The record shows what was proposed, what was changed, and who decided.
- **Do not let a passing run stand in for a review.** A pipeline that passes may still contain a permission error, a skipped test, or a deploy from the wrong branch.

## Real-World Context

Teams now use AI tools to draft infrastructure code, tests, and pipeline files. The drafts are faster, but the review requirements are the same. Many projects require a human reviewer for any change to deploy configuration. Many organizations scope an AI tool's permissions the way they scope a junior engineer's: useful, but contained.

What has changed is the volume. A tool can produce many drafts in an afternoon, and a reviewer who skims the output will miss problems. What has not changed is the principle that a person must own the decision to deploy. Approval gates, least privilege, and a review of every diff are older controls than the tools themselves. They apply to AI drafts because the drafts are not trusted by default.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Reading the tool's summary and not the diff | The summary describes what the tool intended, and the diff shows what it changed | Read every changed line, and explain each one in your own words before you accept it |
| Accepting an override that forces success on a test command, such as a trailing `true` after the test call | The pipeline succeeds even when tests fail, so the test stage cannot block a deploy | Remove the override so a failing test stops the run, then confirm with a run that has a failing test |
| Letting the AI tool edit the approval rule in the same file it changes | The tool can remove or weaken the gate in the same diff, and no one reviews the removal | Keep the rule in the platform settings, and review any change to the gate separately |
| Approving your own change | The gate becomes a formality and no independent check happens | Have a different person approve, or record that the approval was given by the same author and say why that is a limit |
| Giving the tool a credential so it can test the deploy | The tool and its service can then reach a system it should never touch | Keep credentials out of the container and the repository, and test the deploy path with a placeholder target |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| The tool cannot see the repository files | The lab folder was not mounted into the container, or the path in the mount is wrong | Check the mount path on the host, then start the container again |
| The tool asks you to sign in every time | The login is not kept between container runs | Confirm the volume that stores the login is attached, and check the volume list |
| The approval gate does not pause the deploy | The job does not name the protected environment, or the reviewer rule is not set | Check the job's environment setting and the repository's protection rule in the platform settings |
| The pipeline fails after the AI change with an unknown secret or variable | The draft references a name that does not exist in the repository or platform | Create the secret or variable with the correct name in the platform settings, or correct the reference. Do not paste the value into the file |
| The pipeline runs on every branch | The trigger was not limited to the protected branch | Limit the trigger to the protected branch and confirm with a test push to a feature branch that the deploy does not start |

## Resources

- https://docs.github.com/ - GitHub documentation, including Actions environments, protection rules, and workflow permissions
- https://www.jenkins.io/doc/ - Jenkins documentation, including pipeline syntax and input steps
- https://docs.docker.com/ - Docker documentation, including container isolation and volume mounts
- https://git-scm.com/doc - Git documentation, including diffs and review workflows
- https://www.nist.gov/ - NIST, including guidance on secure software development practices
