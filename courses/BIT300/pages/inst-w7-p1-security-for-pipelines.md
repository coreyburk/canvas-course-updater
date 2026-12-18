---
template: instructor
title: Instructor Notes - Week 7 | Page 1 - Security for Delivery Pipelines
week: Week 7 - Security and the AI Pipeline Lab
---

## Learning Objectives

- Describe the threat model for a delivery pipeline by naming its assets and the points where an attacker or an error can enter.
- Explain where secrets belong in a pipeline, why they must never be committed, and what rotation means after an exposure.
- Apply least privilege to a CI token and a service account by naming the specific permission each job needs.
- Read a Trivy image scan result and state what it finds and what it misses.
- Explain an SBOM at a high level and say what it does and does not prove.

## Key Teaching Points

- A pipeline is a privileged program. It holds credentials, builds code, and can change production, so it needs the same care as the systems it deploys.
- The assets are the source code, the build definition, the secrets, the artifacts the pipeline produces, the build agents that run jobs, and the approvals that let a change advance.
- Each stage can be attacked through its inputs: a dependency, a base image, a pull request from an outside author, or a script that downloads a tool at run time.
- A secret committed to a repository stays exposed for the life of the repository history. Removing it in a later commit does not remove it from that history.
- Rotation means issuing a new value and revoking the old one. Editing the file is not rotation.
- Long-lived static keys in CI are the older pattern. Short-lived tokens issued per run are the current pattern where the platform supports them.
- Least privilege means each job gets the permissions its own steps need and nothing that a later step might want.
- A scanner reports known vulnerabilities in the packages it can identify. It does not find unknown flaws, logic errors, or misconfigurations that no rule covers.
- An SBOM lists the components of a build so a team can answer which builds contain an affected component. It does not prove that the components are safe.

## Lecture Content: A Threat Model for the Course Pipeline

Begin with a question students can answer from their own work: what would a bad actor want from the pipeline? The usual answers are credentials that open the deploy target, the ability to change code that users run, and the ability to ship a change without a person reviewing it. Threat modeling is the habit of naming those outcomes first and then tracing the paths that lead to them.

Walk the pipeline from left to right. A developer pushes a change or opens a pull request. The pipeline checks out the code, installs dependencies, builds an image from a base image, runs the tests, publishes the image, and deploys it. Each step is a place where something can enter. A pull request from an outside author can run code if the workflow allows it. A dependency can carry a known vulnerability. A build agent can hold a credential that outlives the job. An approval can be given by the same account that proposed the change.

Ask students to mark two or three entry points on a simple diagram. A formal model is not the goal. The goal is that a student can ask, for any change to the pipeline, what the change lets in and what it lets out.

> **Teaching note:** Students often treat threat modeling as a document to finish. In this course it is a habit of asking what each step trusts. A short list of entry points is an acceptable output.

## Lecture Content: Secrets Management

A secret is any value that proves an identity or grants access: a password, an API key, a token, a private key, or a connection string that contains a password. The rule for the course is that secrets live in a secret store. They never live in the repository, in an image layer, in a build argument, or in log output. Secret scanning with gitleaks was introduced earlier in the course. This section explains what to do when that scan finds something.

Store secrets in the CI platform's encrypted secret list, scoped to the job or environment that needs the value, or in a dedicated secrets service that issues values on request. A value in a developer's local environment is acceptable only if it opens nothing outside the laptop, and even then it stays out of the repository.

Some items never go in a repository: passwords, tokens, private keys, cloud access keys, and any configuration file that contains one of them. An ignore rule is the first defense, but it does not protect a file already tracked. A file committed before it was ignored stays in history.

Rotation is the response to exposure. When a secret reaches a repository, a log, a chat message, or a screenshot, treat it as compromised. Issue a new value, update the store, and revoke the old one. Deleting the line from a file does none of those things. Students should state the steps in order and explain why revoking comes before deleting.

Static keys have a second weakness: they last until someone remembers to change them. The current pattern for CI access to a cloud provider is OpenID Connect, which issues a short-lived token to a specific job for a specific run. The Security lab contrasts a static key with a short-lived token. Keep this as a concept here.

> **Teaching note:** A common misconception is that a secret is safe once the next commit removes it. Ask where the value still exists. The answers are in history, in every clone that fetched it, in any log that recorded it, and in any system that accepted it. Rotation is the only fix that reaches all of those.

## Lecture Content: Least Privilege for Tokens and Service Accounts

Least privilege means an identity holds the permissions its task needs and no more. In a pipeline the identities are the token a workflow receives, the service account a deploy uses, and the account that approves a change.

Most CI platforms let a workflow declare the permissions its run token carries. A build job that reads code and publishes an image does not need permission to change repository settings, and a test job needs read access only. Teach students to read the permissions block and ask, for each permission, which step uses it. A permission with no step behind it is a finding.

Service accounts follow the same rule. A deploy account needs to write to the one environment it updates, not to every secret in the organization. When two jobs share one account, a compromise of one becomes a compromise of both, and the audit log cannot say which job acted.

## Lecture Content: Image Scanning with Trivy

A container image is a stack of layers, and those layers include the operating system's packages and the application's dependencies. An image scanner reads those packages and manifests and compares their versions with a database of published vulnerabilities. Trivy is the scanner the course uses.

A scanner finds known vulnerabilities in operating system packages and language dependencies, with the identifier, installed version, severity, and often the version that fixes the problem. Some findings have no fix yet, and the report should show that.

A scanner misses flaws in the application's own code, logic errors, weak settings that no rule covers, vulnerabilities the database does not list, and anything that appears only at run time. A scan is a list of known problems in the parts the scanner could see.

Teach three habits. First, pin the base image to a specific tag, so the scan refers to a fixed image. Second, read severity and fix status, not the raw count. A base image with many low findings and no fixes is a different problem from one dependency with a critical finding and a patched release. Third, decide what the pipeline does with a finding. A scan that only prints results is a log. A scan that fails the build above a chosen severity is a control, and the threshold should be written down.

> **Teaching note:** Students who see a long list usually either ignore all of it or try to fix everything at once. Ask them to sort the list by fix availability and severity, pick the findings that apply to the image they ship, and record the rest with a reason. That process is the skill being assessed.

## Lecture Content: SBOMs at a High Level

A software bill of materials is a list of the components in a build, with versions and sources. Two standard formats are common: SPDX and CycloneDX. An SBOM is generated from the build or image and stored with the artifact.

The SBOM answers one question quickly. When a new vulnerability is published, which of our builds contain the affected component? Without a list, a team searches each image by hand. With a list, the answer is a query.

An SBOM does not prove a component is safe, and it does not show whether the component runs. It complements the scan rather than replacing it: the scanner checks the components the SBOM lists.

Signing an artifact, which proves who built it and that it has not changed, is taught in the follow-on course. This course treats the SBOM as an inventory concept, so students do not expect a signing exercise here.

## Classroom Exercises

**Exercise 1: Map the entry points.** Give pairs a simple five-stage pipeline diagram and ask them to mark every place where code, a dependency, a credential, or an approval enters. Expected answer: the source checkout, the dependency install, the base image pull, any download inside a build script, the publish step, and the deploy credential. The point to draw out is that the deploy credential and the approval are the highest-value entries, and that one account holding both is the weakest design.

**Exercise 2: Rotation or deletion.** Present a fictional scenario: a teammate committed a deploy key in the last commit, and the commit reached a shared repository an hour ago. Ask what they do, in order. Expected answer: revoke or rotate the key first, check the access log for use since the push, then remove the value from the file, and decide with the team how to purge history. The point to draw out is that removing the line is never the first step, and that purging history does not reverse the exposure.

## Lab Setup and Scaffolding

This page supports the graded Security lab in Week 7. Students need several items from earlier in the course: a repository with an ignore file, the gitleaks secret scan, a pipeline file with a test stage, and a pinned base image.

Expected trouble spots and fixes. A scanner without network access fails when it updates its database, and students report that as a failed scan. The fix is to restore the network and rerun the update, not to skip the scan. A student who committed a secret earlier and believes a later removal fixed it needs the full-history scan and the rotation steps from this page. A student who gives the whole workflow one broad token because a step failed with a permission error should read the error, find the step, and grant only that permission.

## Dependencies and Interactions

This topic depends on the Git and repository discipline from earlier in the course, the pipeline with a test stage, and the image pinning from the container work. It is the foundation for the AI pipeline lab, because that lab's approval gate and permission limits rest on the least-privilege ideas here. It also feeds the governance mapping lab in Week 10, where a scan result and its triage record become evidence for a named control.

It touches the follow-on course, which owns image signing with cosign and the Kubernetes secrets and access-control work. Keep those as named concepts here.

The scan runs against the image the pipeline publishes. If the image is not published to the registry, the scan cannot read the artifact that deploys. Make that link explicit, because students often scan a local build and deploy a different one.

## Security Considerations

The main risks are exposed secrets, over-scoped tokens, unpinned base images, unreviewed dependencies, and an approval that the proposer can satisfy for its own change. The mitigations are the secret store and rotation, the permissions block, pinning and scanning, the SBOM as an inventory, and approval by a second identity.

Mistakes that weaken security include printing a secret to a log to debug a step, using a personal access token with broad rights for a shared job, treating a clean scan as a sign-off, suppressing findings without a reason, and letting a workflow triggered by an outside pull request reach deploy secrets. The last is the most serious. A workflow started by an untrusted author should not receive deploy credentials.

## Modern Context

Software delivery now depends on many packages, base images, and hosted build services, and the threat has moved in part from the application to the build chain. What has changed is the number of dependencies and the availability of short-lived credentials. What has not changed is the discipline: keep secrets out of code, limit what each identity can do, and check what you ship.

Years matter here. Supply chain guidance that asks for SBOMs has been in place in the United States since 2021. Hosted CI platforms have supported short-lived, per-run cloud tokens for several years. Scanners are cheap and common now, so students will see more findings than they can fix, and the triage habit matters more than any one tool.

## What's Current

- **Secrets in CI:** Short-lived, per-run cloud tokens through OpenID Connect are the current pattern. Static keys remain common in older projects and are the pattern to replace.
- **Image scanning:** Scanners read operating system packages and language manifests and report known vulnerabilities. Coverage varies by ecosystem, and a clean result is limited to what the scanner could see.
- **SBOMs:** SPDX and CycloneDX are the common formats. Government and enterprise buyers ask for them, and generation tools are mature.
- **Approval gates:** Hosted CI platforms support required reviewers on deployment environments. The name and location of that setting change over time, so use the platform's current documentation.

## Reference Links

- https://docs.docker.com/
- https://docs.github.com/
- https://www.nist.gov/cyberframework
- https://owasp.org/
- https://www.jenkins.io/doc/
