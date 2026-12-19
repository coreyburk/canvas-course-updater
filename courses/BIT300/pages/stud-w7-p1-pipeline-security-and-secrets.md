---
template: page-f2
title: Week 7 | Page 1 - Pipeline Security: Secrets, Least Privilege, and Scanning
week: Week 7 - Security
---

## Learning Objectives

- Identify where a secret belongs in a delivery pipeline and name at least three places where a secret must never appear.
- Explain why a credential should be rotated on a schedule and after any suspected exposure, and describe the steps of a rotation.
- Set the permissions of a pipeline token and a service account to the smallest set that lets the job finish.
- Read an image scan report and separate findings by severity and by whether a fixed version exists.
- Explain what a software bill of materials (SBOM) lists and why it helps when a new vulnerability is announced.

## Why This Matters

A delivery pipeline holds the credentials that reach production servers, builds the images that run there, and can change what gets deployed. A single leaked token or over-permissioned job can expose far more than the code it was written to build. Most pipeline incidents are not sophisticated: a password pasted into a log, a token that can do everything, or a base image that has carried a known flaw for a year.

Lab 7.1: Pipeline Security asks you to work through three of these controls on a sample pipeline: keeping secrets out of the repository, limiting what the pipeline can do, and scanning the image it builds. This page teaches the ideas and how to read the output, using made-up names and placeholder values. It supports PLO3 (security) and builds on the Git and secret-hygiene habits from earlier weeks.

## Where Secrets Belong

A secret is any value that proves identity or grants access: a password, an API token, a private key, a database connection string with a password in it, or a signing key. The rule for pipelines is simple to state and easy to break. A secret should be stored in a system built to hold secrets, and it should reach the job only at the moment the job needs it.

### Acceptable storage locations

- **The CI platform's secret store.** GitHub Actions, Jenkins, and similar tools each keep encrypted stores of named secrets. The pipeline references a secret by name, and the platform injects the value into the running job. The value does not appear in the pipeline file.
- **A dedicated secrets manager.** When several systems need the same secret, a central manager issues it on request and records who asked. Examples include HashiCorp Vault and cloud provider key services.
- **An encrypted file that is safe to commit.** Ansible Vault from earlier configuration management work is one example. The decryption key still has to live somewhere else.
- **Short-lived credentials issued per run.** OpenID Connect (OIDC) lets a pipeline request a token that expires within minutes or hours. Nothing long-lived is stored at all. The static key pattern is the older approach, and the newer approach is preferred where the platform supports it.

### Locations where a secret must never appear

- **The repository.** This includes the pipeline file, the application code, configuration files, test fixtures, and the commit history. Deleting a secret in a later commit does not remove it from history. Once a secret reaches a public repository, treat it as published.
- **Build logs.** Commands echo their arguments, and a debug flag can print environment variables. A secret printed to a log is stored in the log for as long as the platform keeps it, and it may be visible to everyone who can read the run.
- **Image layers.** A value written to a file in one Dockerfile step, or passed through an `ENV` or `ARG` instruction, can be read from the image later even if a later step removes it. Build secrets are a separate feature that keeps them out of the final image.
- **Test data and examples.** A realistic-looking password in a sample file is still a password. Use obviously fake values, such as `EXAMPLE-NOT-A-REAL-SECRET`, and never copy a production value into a test.

The bad pattern looks like this, using a placeholder that must never be used anywhere:

```yaml
# Never do this. The value is visible in the repository and in every run log.
env:
  DB_PASSWORD: EXAMPLE-NOT-A-REAL-SECRET
```

The safer pattern references a name that the platform resolves at run time:

```yaml
steps:
  - name: Deploy the application
    env:
      DB_PASSWORD: ${{ secrets.DB_PASSWORD }}
    run: ./deploy.sh
```

The pipeline file now contains the name of the secret and nothing else. Anyone who reads the file learns that a password is needed, but not what it is.

### Rotation

Rotation means replacing a credential with a new one and retiring the old one. It limits the damage from a secret that leaked without anyone noticing, and it is required after any suspected exposure. A usable rotation procedure has four parts:

1. Create the new credential with the same permissions as the old one, and store it in the secret store.
2. Update every system that uses the credential, and confirm that each one works with the new value.
3. Disable or delete the old credential once nothing depends on it.
4. Record the date, the reason, and the owner in a change log, so the next reviewer knows when the credential was last replaced.

Rotate immediately if a secret appears in a log, a commit, a screenshot, or a chat message. Deleting the line is not enough, because the value has already been seen.

## Least Privilege for Tokens and Service Accounts

Least privilege means that every identity has only the permissions its job requires, and nothing more. A pipeline identity is easy to over-grant, because the quickest way to make a job work is to give it everything. That shortcut turns a small bug in one step into a risk to the whole environment.

### Pipeline token permissions

Many CI platforms give each run a temporary token. In GitHub Actions, the workflow token has a default set of permissions that can be broader than a given job needs. The good habit is to declare permissions explicitly and start from read-only:

```yaml
name: build-and-test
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
      - name: Run the test suite
        run: pytest
```

A job that only reads code and runs tests needs read access and nothing else. The job that publishes an image needs write access to a package registry, and that permission should appear only in that job. Setting the permission at the job level keeps it from applying to every step.

Write-all permissions are the most common error in generated pipeline files. A line such as `permissions: write-all` gives every step the power to change repository contents, releases, and packages. It is almost never needed.

### Service accounts

A service account is an identity used by software rather than a person. It might be the account a deploy job uses to log in to a server, or the account that a monitoring tool uses to read metrics. Give each service account one purpose, one set of permissions, and one owner. Three checks make the difference in practice:

- **Scope.** The account can reach only the systems it touches. A deploy account that can read the database is over-scoped.
- **Ownership.** A named person is responsible for its permissions. An account with no owner usually keeps access long after the project ends.
- **Separation.** The account that proposes a change should not be the one that approves it. A bot that can both write code and approve its own pull request has no review at all.

## Image Scanning with Trivy

A container image is a set of layers: an operating system base, installed packages, libraries, and the application. Each layer can contain software with known vulnerabilities. An image scanner reads the package list in the image and compares each package version against databases of published vulnerabilities. Trivy is one widely used open source scanner. Other scanners work the same way, and the ideas in this section apply to all of them.

A basic scan of a local image looks like this:

```bash
trivy image example-org/billing-api:2.3.0
```

The scanner downloads or reads its vulnerability database, inspects the image, and prints a table.

### What a scanner reports

Each finding is one vulnerability in one package. The fields you will see most often are:

| Field | Meaning |
|---|---|
| Library or package | The software package that contains the flaw |
| Vulnerability ID | The public identifier, usually a CVE number such as `CVE-2099-0001` in the examples here |
| Severity | How serious the scanner judges the flaw, usually LOW, MEDIUM, HIGH, or CRITICAL |
| Status | Whether a fixed version exists and whether the vendor has decided to fix it |
| Installed version | The version currently in the image |
| Fixed version | The first version that repairs the flaw, if one has been released |

Severity is an estimate. It often combines a base score from the vulnerability record with context such as whether the flaw can be reached over a network. It is a starting point for priority, not a verdict on how dangerous the flaw is in your system. A HIGH finding in a library your application never calls may matter less than a MEDIUM finding in a service that accepts input from the internet.

### Fixable versus unfixed

The most useful split in a scan result is whether a fix exists. A finding with a fixed version can be resolved by updating the package, usually by rebuilding the image on a newer base image or a newer package set. A finding with no fixed version cannot be resolved that way. The only options are to remove the package, replace the component, reduce exposure, or accept the risk for a stated period with a named owner.

This difference drives the pipeline design. A gate that fails the build on every finding will fail on problems nobody can fix, and teams then learn to ignore it. A common approach is to fail the build on fixable HIGH and CRITICAL findings, and to record unfixed findings for review.

### Reading a scan result

Read a scan in three passes. First, confirm you scanned the intended image, with the right name and tag. Second, sort the findings by severity and fixability. Third, check each priority item's installed version against its fixed version.

## Software Bill of Materials (SBOM)

A software bill of materials, usually called an SBOM, is a machine-readable inventory of the components in a piece of software. For a container image, it lists the operating system packages, language libraries, and their versions. Two common formats are CycloneDX and SPDX. Scanners can generate an SBOM from the image, and the file can be stored alongside the build.

The value of an SBOM appears later. When a vulnerability is announced in a library, a team with stored SBOMs can search them and learn within minutes which images contain that library. Without one, the team must inspect each system by hand.

An SBOM also has limits. It lists what the build recorded, which may not match what runs. It does not prove the components are free of flaws. It is only as accurate as the process that generated it.

## Evidence, Not Proof

A scan report is evidence of what the scanner found, with its database and version, at the time it ran. It is not proof that an image is safe. Three limits matter:

- **Coverage.** A scanner can only find what it knows about. A vulnerability that has not been published or that is not in the database will not appear.
- **Time.** A clean scan today can be dirty tomorrow, because new flaws are published every week. A scan is valid for the moment it was run.
- **Scope.** A scanner looks at packages and known flaws. It does not test your application logic, your configuration, or your secrets handling.

When you write up a scan in the lab, state what you scanned, when, with which tool and database version, and what you did with each finding. That record is the evidence. A bare statement that the image is secure is not.

## Applied: Hands-On Walkthrough

This walkthrough triages a made-up scan report for an image called `example-org/billing-api:2.3.0`. It is not the lab image, and the package names and CVE identifiers are invented. The purpose is to practice the reading method on different data.

Here is the report, shown in a plain text format:

```text
example-org/billing-api:2.3.0 (debian 12.5)
Total: 4 (LOW: 0, MEDIUM: 1, HIGH: 2, CRITICAL: 1)

Library        Vulnerability   Severity  Status    Installed   Fixed
libexample-a   CVE-2099-0001   CRITICAL  fixed     1.2.3-1     1.2.4-1
libexample-b   CVE-2099-0002   HIGH      fixed     4.5.0-2     4.5.1-1
libexample-c   CVE-2099-0003   HIGH      affected  2.0.1-3     -
libexample-d   CVE-2099-0004   MEDIUM    affected  0.9.8-1     -
```

**Step 1: Confirm the target.** The report names the image and its tag. The tag matches the version the team plans to deploy, so the report is about the right artifact. If the tag had been `latest`, you would need to confirm which build it pointed to before going further.

**Step 2: Sort by severity and fixability.** Two findings have a fixed version: the CRITICAL flaw in `libexample-a` and the HIGH flaw in `libexample-b`. The HIGH finding in `libexample-c` and the MEDIUM finding in `libexample-d` have no fixed version yet. The triage order is therefore the CRITICAL fixable item first, then the HIGH fixable item, then the two unfixed items.

**Step 3: Handle the fixable findings.** The installed version of `libexample-a` is 1.2.3-1, and the fixed version is 1.2.4-1. The image must be rebuilt so that the package is updated. Updating the package in the application's own dependency file does not help if the base image installs the old version underneath. Check the base image layer first. The rebuilt image then needs a new scan to confirm that the CRITICAL and HIGH fixable findings are gone.

**Step 4: Decide on the unfixed items.** `libexample-c` is a HIGH finding with no fix. Before accepting it, answer three questions: does the application load or call the vulnerable code, can the flaw be reached from outside the system, and is there a workaround such as disabling a feature? If the answer to the first two is no, the risk is lower, but it is still a risk. Record the decision with the owner's name, the reason, and a date for the next review. `libexample-d` is a MEDIUM item with no fix. It can be recorded for review without blocking the build.

**Step 5: Write the record.** The record for this report states the image and tag, the scanner and database version, the date, each finding and its status, the fix for the fixable items with the rebuilt image's new scan result, and the accepted-risk entries for the unfixed items. A reader who was not present can repeat the work from that record.

The walkthrough shows the pattern to apply to your own lab report. Fixable items get fixed and verified. Unfixed items get a documented decision. Nothing is marked clean without a scan that supports the claim.

## Security Considerations

- **Never log a secret.** Mask secrets where the platform allows it, avoid debug output that prints the environment, and do not echo values in shell scripts. A value that appears once in a log must be treated as exposed.
- **Rotate after exposure, not only on a schedule.** A leaked token stays valid until someone revokes it. Revoke first, then fix the cause.
- **Use short-lived credentials where possible.** A token that expires in minutes limits the window for misuse. A static key stored for years gives an attacker a long window.
- **Scope every token.** Declare permissions in the pipeline file and start from read-only. Remove write access from any job that does not publish.
- **Pin the scanner and the base image.** A scan is only comparable across runs if the tool and the base image version are known. Floating tags make results change without any code change.
- **Do not trust a green build as a security signal.** A passing build means the steps ran. It does not mean the image is clean, the secrets are safe, or the permissions are narrow.

## Real-World Context

Organizations have moved from configuration-file credentials toward central secret managers and short-lived identities. Reports of leaked tokens in repositories and build logs are common, and the response is the same: revoke, rotate, then review how the value got there. The habits are stable. Keep secrets out of code, limit what each identity can do, and know what is inside your images.

One base image can be inherited by many services, so one vulnerable package can affect many systems at once. An SBOM and a scan record turn that scramble into a lookup. What has not changed is the need for a human to decide what to do about a finding. A scanner can rank risk, but it cannot know your environment or accept responsibility for a decision.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Putting a password in the pipeline file, even temporarily | The value is stored in the repository history and may appear in logs, so deleting it later does not remove it | Store the value in the platform's secret store, reference it by name, and rotate the value if it was ever committed |
| Setting `permissions: write-all` to make a job work | Every step gets write access to repository contents and packages, which a test job never needs | Declare `contents: read` at the top, then add only the permission the publishing job requires |
| Treating a clean scan as proof that the image is safe | A scan covers only known flaws in the database at the time it ran | Record the scan, its date and tool version, and the limits of its coverage |
| Failing the build on every finding, including unfixed ones | Teams cannot fix unfixed flaws, so they learn to ignore the gate | Fail on fixable HIGH and CRITICAL findings, and record unfixed findings with an owner and a review date |
| Updating the application dependency but not the base image | The old package still exists in the base layer, so the scan still reports it | Check which layer installs the package, rebuild on an updated base, and rescan the new image |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| The scan reports no findings for an image you expected to have some | The vulnerability database is out of date, or the image name or tag points to a different build | Confirm the image name and tag, update the scanner's database, and rerun the scan |
| The scanner cannot find the image | The image has not been built or pulled on this machine | Build or pull the image first, then scan the exact name and tag |
| The pipeline step passes even though the report lists HIGH findings | The step does not set a failing exit code, or the severity filter excludes them | Check the severity flag and the exit code option in the scanner's documentation |
| The permission change breaks the deploy job | The job needed a permission that was removed, or the permission was set at the workflow level and then overridden | Add the smallest permission to the job that needs it and rerun. Check the job log for the error that names the missing permission |

## Resources

- https://docs.github.com/ - GitHub documentation, including Actions workflow permissions and encrypted secrets
- https://docs.docker.com/ - Docker documentation, including image build behavior and build secrets
- https://www.cisa.gov/ - CISA, including guidance on software bills of materials
- https://owasp.org/ - OWASP, including secrets management and software supply chain material
- https://www.nist.gov/ - NIST, including the cybersecurity framework and supply chain publications
