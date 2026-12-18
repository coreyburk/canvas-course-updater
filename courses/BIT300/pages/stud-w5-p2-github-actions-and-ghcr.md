---
template: page-f2
title: Week 5 | Page 2 - GitHub Actions and the Container Registry
week: Week 5 - CI/CD
---

## Learning Objectives

- Read a GitHub Actions workflow file and identify its name, trigger, jobs, runner, steps, and reusable actions.
- Explain what a hosted runner is, and what it means that each job starts on a fresh machine.
- Construct a GitHub Container Registry image name and explain each of its parts.
- Compare a mutable tag such as `latest` with a tag built from a commit identifier, and choose the scheme that fits a release.
- Describe how a workflow authenticates to the registry with the built-in token, and set the token permissions to the least the job needs.

## Why This Matters

A hosted CI workflow repeats the build and test steps on a clean machine every time a change is pushed. The record is visible to everyone, and it removes the differences between a laptop and the environment that tests the code. When the tests pass, the workflow can publish a container image to a registry, where other systems pull it by name and tag. The GitHub Actions lab asks you to build a workflow that runs on a hosted runner and publishes an image to the GitHub Container Registry.

The publish step holds the most risk. It has credentials that can write to a registry, and an image published under a trusted name reaches every system that pulls it. Permissions, tags, and secret handling matter as much as the workflow syntax.

## Workflow File Anatomy

GitHub Actions reads workflow files from the `.github/workflows` folder of a repository. Each file is YAML and defines one workflow. A workflow runs when a trigger fires, and it contains one or more jobs. Each job runs on a runner and contains steps. YAML uses indentation for structure and does not accept tabs, so keep each level indented by the same number of spaces. A bad indent can stop the workflow from appearing in the Actions tab at all.

### Top-level keys

- **name** is the display name in the Actions tab. It does not change how the workflow runs.
- **on** lists the events that start the workflow. A `push` trigger can be limited to certain branches, a `pull_request` trigger runs for pull requests, and a `workflow_dispatch` trigger adds a button to start a run by hand.
- **permissions** sets the access that the built-in token has during the run, covered below.
- **jobs** is a map of job identifiers. Each job has its own runner and steps.

A small teaching example shows the layout. It only prints a line:

```yaml
name: example-greeting

on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: read

jobs:
  greet:
    runs-on: ubuntu-latest
    steps:
      - name: Print a greeting
        run: echo "Hello from a hosted runner"
```

### Jobs, runners, and steps

`runs-on` names the kind of runner that executes a job. The label `ubuntu-latest` selects a GitHub-hosted runner with the current Ubuntu image that GitHub offers under that label. Jobs run in parallel by default, unless a `needs` key makes one job wait for another.

Steps run in order on the same runner. Each step is either a `run` step, which executes a shell command, or a `uses` step, which runs a reusable action. A `uses` value has the form `owner/name@version`, and the version selects the release. Give each step a `name` so the log shows what it did.

### Reusable actions

An action is a packaged unit of work that a workflow calls with `uses`. The checkout action, which copies the repository into the runner, is the most common. The version you pin controls what code runs in your job, so review third-party actions before you rely on them. The strictest practice is to pin to a full commit identifier, which cannot change under you.
## Hosted Runners

A **GitHub-hosted runner** is a virtual machine that GitHub starts for each job and discards when the job ends. Each job starts from a known image, so the software on the machine is the image's software plus whatever the workflow installs. Nothing from an earlier run remains unless you save it as an artifact or in a cache. This is a feature. One job cannot leave state that changes a later job's result, and a failing run is easier to reproduce.

A **self-hosted runner** is a machine you manage and register with a repository. It keeps state between jobs, can reach private networks, and can keep leftover files and credentials. This topic uses hosted runners only.

| Property | GitHub-hosted runner | Self-hosted runner |
|---|---|---|
| Machine lifecycle | New virtual machine for each job, then discarded | Persists between jobs unless you clean it up |
| Maintenance | GitHub updates the image and the runner software | You patch the operating system and the runner software |
| Risk of leftover state | Low, because the machine is discarded | Higher, because files and credentials can remain |

Hosted runners have limits. Jobs have a maximum run time, the machine has fixed disk and memory, and the minutes allowance depends on the account type.
## The GitHub Container Registry

A container registry stores container images and serves them by name. The GitHub Container Registry, usually called GHCR, is reached at the host name `ghcr.io` and stores images under the owner of a repository, which can be a user or an organization.

### Image names

A full image reference has three parts, plus a tag:

```
ghcr.io/example-owner/unit-notes:a1b2c3d
```

- `ghcr.io` is the registry host.
- `example-owner` is the account or organization that owns the image.
- `unit-notes` is the image name, which usually matches the repository name.
- `a1b2c3d` after the colon is the tag, which names one version.

Image names must be lowercase, even when the repository name has capital letters. A workflow that builds the name from the repository path must convert it first, and this is one of the most common reasons a publish step fails. Tags can contain letters, digits, periods, underscores, and hyphens, up to 128 characters. To the registry, a tag is only a label.

### Tags and digests

Every pushed image also has a **digest**, a hash of its content written as `sha256:` followed by a hexadecimal value. Two images with the same digest are identical. A digest identifies content, so it cannot be moved to point at different content.

A tag is a name that can be moved. Pushing a new image under an existing tag repoints that name, and the old content is no longer reached through it.
### Why `latest` alone is risky

`latest` is a convention, not a guarantee of the newest build. A workflow that publishes only `latest` replaces the image under that name on every run. A deployment that pulls `latest` cannot say which version it runs, and a rollback has no version to return to.

A safer scheme publishes a tag for each build, built from the commit identifier, and treats `latest` as a convenience pointer. A short form, such as the first seven characters of the commit identifier, is common.

### Immutable tags by commit

A commit-based tag names the source that produced the image, so you can find the code from the tag. The workflow should write the commit tag once per build and never reuse it for different content. Deployment can then refer to the image by digest when it needs an exact match. A digest reference looks like `ghcr.io/example-owner/unit-notes@sha256:...`, and a later push cannot move it.

## Authenticating with the Built-In Token

A workflow that pushes an image must log in to the registry. GitHub provides a token named `GITHUB_TOKEN` for each job. The workflow reads it from the `secrets` context. It is valid only for that job and expires when the job ends, so you do not create, store, or rotate it.

The `permissions` key sets what the token may do. If you leave it unset, the token gets the repository's default, which may be broader than you need. A workflow that reads source and publishes an image needs two permissions: read access to repository contents, and write access to packages. Declare them explicitly:

```yaml
permissions:
  contents: read
  packages: write
```

Set permissions at the job level when only one job publishes, so the other jobs keep read-only access. The login step passes the account that started the run, read from the `github` context, and the built-in token as the password. The account name is not secret. The token is, and it belongs in the `secrets` context and nowhere else in the file.
Workflows triggered by a pull request from a fork do not receive repository secrets, and their token is read-only. This is a deliberate protection. Do not change the trigger to run untrusted code with secrets, because that is a common way a repository's own CI is compromised.

## Protecting Secrets in Logs

The console log of every run is stored, and anyone with read access to the repository can read it. For a public repository, that means anyone on the internet. Treat anything printed to the log as published.

GitHub Actions masks secret values in the log by replacing an exact match with `***`. Masking is a safety net, not a control. A value that is transformed before printing, such as a base64-encoded copy, appears unmasked. Keep secrets out of printed output by design:

- Pass a secret to a command through an `env` variable on the step, not by writing it into the command text.
- Do not print values with `echo`, and do not run `env` without a filter. Shell tracing, enabled with `set -x`, prints each command with expanded values, so turn it off around steps that use a secret.
- Do not write secrets to a file that is later uploaded as an artifact or printed.

When a secret is printed, assume it is compromised. Revoke it, create a new value, and update the stored secret. Deleting the log line does not remove copies that others have already seen.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up project called `unit-notes`. It is a teaching example and is not the lab project. It pushes no image. It computes the tag names a publish step would use and prints them. Run it in a sandbox copy of the project.

### Step 1: Create the workflow file

Create `.github/workflows/tag-preview.yml` in the sandbox repository:

```yaml
name: tag-preview

on:
  workflow_dispatch:
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  preview:
    runs-on: ubuntu-latest
    steps:
      - name: Check out the code
        uses: actions/checkout@v4

      - name: Compute the tag names
        env:
          IMAGE: ghcr.io/example-owner/unit-notes
        run: |
          SHORT_SHA="${GITHUB_SHA::7}"
          echo "Commit tag: ${IMAGE}:${SHORT_SHA}"
          echo "Latest tag: ${IMAGE}:latest"
          echo "Branch name: ${GITHUB_REF_NAME}"
```

The runner sets `GITHUB_SHA` for every run, and `${GITHUB_SHA::7}` takes its first seven characters.

### Step 2: Start a run and read the log

Start a run from the Actions tab with the manual trigger. Open the step named Compute the tag names. The log shows the commit tag, the `latest` line, and the branch name. Compare the commit tag with the full commit identifier on the run summary. The two should match at the start.

### Step 3: Compare two runs

Start a second run without a new commit. The commit tag is the same, so the tag is tied to the commit and not to the time of the run. Push a commit that changes a comment in the source, and run again. The commit tag changes, and the `latest` line does not.

### Step 4: Check what masking protects

Add a repository secret named `EXAMPLE_TOKEN` with the dummy value `dummy-value-123`. Add a step that prints it through an `env` variable. The log shows `***`. Change the step to print the value base64-encoded, and run again. The encoded text appears in the log unmasked. Remove both lines and delete the secret afterward.

## Security Considerations

Publishing an image is a privileged action. The image may run in production, and anyone who pulls it runs its contents.

**Set permissions explicitly.** A workflow that omits `permissions` inherits the repository default. Declare only what the workflow needs.

**Pin third-party actions.** An action runs in your job with access to the token and the source. Its author can move a major-version tag. Pin actions to a full commit identifier on the publish path, and review unfamiliar actions.

**Do not run untrusted code with secrets.** Fork pull requests are designed not to receive secrets. Triggers that do run with secrets and check out fork code let that code reach the secrets. Keep publish steps on trusted triggers.

**Keep the token out of files and printed output.** Reference the token only through the `secrets` context.

**Scan before you publish.** A published image carries its packages, and some may have known vulnerabilities. Scanning the image before the publish step stops a known-bad image from reaching the registry. This is the PLO3 control in this topic.

## Real-World Context

Hosted CI with a container registry is a common pattern for teams that build containers. Many organizations use hosted runners for most builds and keep a few self-managed runners for jobs that need private network access. The registry is often the handoff between the build team and the team that deploys, so the tags and digests the build publishes become the contract the deployment depends on.

What changes is the platform: workflow keys, action versions, permission names, minute limits, and registry rules for tags all shift over time. What stays the same is the logic of a safe publish. A clean build, a test that gates the publish, a commit-based tag, a digest for exact references, least-privilege access for the token, and secrets that never reach the log. Learn that logic first, then check the syntax against current documentation.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Publishing only the `latest` tag | Each run replaces the image under one name, so a deployment cannot say which version it runs or roll back to a known one | Publish a commit-based tag on every run, and use `latest` only as a convenience pointer |
| Leaving `permissions` unset | The token gets the repository default, which may include write access the job does not need | Declare `contents: read` and `packages: write` explicitly, and grant only what each job uses |
| Using an uppercase image name | The registry rejects the name, so the publish step fails after the build has already run | Lowercase the owner and image name before you build the image reference |
| Echoing a secret to check that it is set | The value is printed to the log, and masking does not protect a transformed value | Check that a secret is set by reading the step result, not by printing its value |
| Running publish steps on a fork trigger with fork code checked out | The fork code can read the secrets and the token, which gives it control of the publish path | Keep the publish job on trusted triggers, and do not check out untrusted code in a job that has secrets |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| Workflow does not appear in the Actions tab | The YAML is invalid, often because of indentation or a tab character | Correct the indentation so each level uses the same number of spaces, and confirm the file is in `.github/workflows` |
| Publish step fails with `denied` or `unauthorized` | The job lacks `packages: write`, or a higher-level setting overrides it | Add `packages: write` to the job that publishes, and check for a conflicting setting above it |
| Publish step fails on the image name | The owner or image name has uppercase letters, or the reference is malformed | Lowercase the owner and image name, and check that the reference has the registry host and a valid tag |
| Action fails with `Unable to resolve action` | The `uses` reference has a misspelled owner, name, or version | Check the owner, name, and version against the action's repository page |
| Secret appears in the log as readable text | The value was transformed, printed by a command, or traced with shell tracing | Revoke the value, create a new one, and remove the printing command. Pass the value through an `env` variable |
| Secrets are missing on a pull request | The pull request comes from a fork, and fork pull requests do not receive repository secrets | This is intended. Run secret-dependent steps on a trusted trigger, such as a push to the main branch |

## Resources

- [GitHub Documentation](https://docs.github.com/): the official reference for workflow syntax, hosted runners, permissions, and the container registry.
- [Docker Documentation](https://docs.docker.com/): the reference for building images, tagging them, and pushing them to a registry.
- [YAML](https://yaml.org/): the specification and resources for the syntax that workflow files use.
- [OWASP](https://owasp.org/): guidance on securing software supply chains and protecting credentials in automated pipelines.
- [NIST](https://www.nist.gov/): the National Institute of Standards and Technology, the source of widely used guidance on secure software development.
