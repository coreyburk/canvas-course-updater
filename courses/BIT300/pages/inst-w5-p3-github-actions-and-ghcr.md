---
template: instructor
title: Instructor Notes - Week 5 | Page 3 - GitHub Actions and Publishing to GHCR
week: Week 5 - CI/CD Pipelines
---

## Learning Objectives

- Read a GitHub Actions workflow file and identify its triggers, jobs, steps, and permissions.
- Explain why a hosted runner starts clean for each job and what that does and does not protect.
- Configure a workflow so that the test job must pass before the publish job can run.
- Describe the GitHub Container Registry, the image naming pattern, and the difference between a tag and a digest.
- Justify why a build should publish a versioned, traceable, and effectively immutable artifact, and state which pushes should never publish.

## Key Teaching Points

- A GitHub Actions workflow is a YAML file in the repository's workflow folder. GitHub reads it and runs the jobs it defines when a trigger fires.
- Triggers decide when a workflow runs. A push to a branch, a pull request, and a manual run are three different trigger types with different trust levels.
- A job runs on a runner. In the sample workflow, the runner is a GitHub-hosted virtual machine that starts clean for each job.
- Steps run in order inside a job. A step either runs a command or uses a packaged action.
- Jobs run in parallel unless one declares a dependency on another. A dependency is how the publish job waits for the test job to pass.
- The GITHUB_TOKEN is a short-lived token created for each run. Its permissions should be set in the workflow file and kept as narrow as the job allows.
- GHCR is the GitHub Container Registry. Images are named by owner and repository, and they are pushed with a login that uses the run's token.
- A tag is a human-readable label that can be moved to point at a different image. A digest identifies the exact image content and does not change.
- Publish a versioned artifact built from a reviewed commit. Never publish from an untrusted pull request.

## Lecture Content: Workflow Files, Triggers, Jobs, and Steps

A workflow file lives under the repository's workflow folder and has a name, one or more triggers, and one or more jobs. Walk through a small sample on the screen. The sample should use a generic application name and generic commands, not the graded repository. Point out four blocks: the trigger block that says when the workflow runs, the job block that says where it runs, the steps that say what runs, and the permissions block that says what the run is allowed to do.

Triggers carry the security weight. A push trigger on the main branch runs code that was reviewed and merged. A pull request trigger runs code that someone proposed, and GitHub limits what that run can access, especially when the pull request comes from a fork. Students should understand this limit before they learn the publish step. The variant that runs with the base repository's secrets for pull requests is a known source of compromise, and this workflow does not use it.

Jobs run on runners. The runner label in the job, such as ubuntu-latest for a hosted Linux machine, tells GitHub which image to start. Each job gets a fresh machine, so files from one job do not appear in another unless the workflow passes them on as an artifact or a published image. Explain the benefit and the limit. A hosted runner keeps untrusted pull request code off a lab or personal machine, which is why this workflow uses it instead of a self-hosted runner. A clean machine removes leftover state from earlier runs, but it does not protect a secret that a step prints into a log, and it does not make a malicious action safe.

Steps are either shell commands or packaged actions. Actions are reusable units that other publishers maintain. Each action is code that runs with the job's token, so the choice of action is a trust decision. Checking out the repository is the most common first step. The version of each action is part of the workflow.

> **Teaching note:** Have students change the trigger in a sample from a push to a pull request, then ask what would change about which secrets and permissions the run can use. The discussion reaches the trust boundary quickly, and students usually remember it.

## Lecture Content: Test Job and Publish Job

The sample pipeline has two jobs that matter. The test job checks out the code, sets up Python, installs the sample app's requirements, and runs pytest. It is the same gate students built in the Jenkins lab, now on a hosted runner. The publish job builds the container image and pushes it to GHCR. It must not run when the test job fails.

Dependency is the mechanism. The publish job declares that it needs the test job. If the test job fails, GitHub skips the publish job, and no image reaches the registry. Ask students to predict what happens if the dependency line is missing. The answer is that the two jobs run in parallel and the image can publish even while the tests are failing, which defeats the gate.

Set the publish job to run only on pushes to the main branch, or on version tags if the repository uses them. Pull requests should build and test but should not publish. A pull request that is still under review should not create an image in the shared registry, and a pull request from a fork should never be able to push.

Have students add the permissions block to the publish job only. The job needs write access to packages and read access to contents. The test job needs read access to contents and nothing else. Narrow permissions reduce the damage of a compromised step in the test job.

**Screenshot required:** the workflow run page showing the test job passed, the publish job completed, and the job dependency visible in the run graph. Students should also submit the log line that shows the pushed image reference.

## Lecture Content: The GitHub Container Registry

GHCR stores container images at the ghcr.io host. An image name follows the owner and repository, and the name must be lowercase. Students often make the mistake of using capital letters from the repository name, which fails the push. The workflow logs in to the registry with the run's token and the actor's username, which gives the job push access only if the permissions block allows it.

A tag is a label such as a version number or a commit identifier. Tags are convenient because people can read them. Tags are also mutable: a later push can point an existing tag at a different image, unless the registry or repository settings prevent it. Students should know that the protection options exist and check which ones apply to their packages.

A digest is a content identifier for a specific image manifest. It does not change. When a deployment needs certainty about which image it runs, the digest is the reference. The build output reports the digest, and students should record it with the commit identifier in their lab write-up.

For the lab, teach three tags per build: a tag from the full commit identifier, a version tag if the repository has one, and a convenience tag if the instructor wants one. Discourage relying on a tag named latest as the only reference, because it says nothing about which commit is running. Name the trade-off plainly: convenience tags help people read the registry, and digests help systems know what they run.

## Lecture Content: Versioned, Immutable Artifacts

A build should produce an artifact that can be traced to one commit, one workflow run, and one set of inputs. A versioned artifact carries that identity in its name or metadata. Immutability in practice means the artifact is not changed after it is built. If the code changes, the next build gets a new version. Nobody edits an existing image by hand.

Explain why this matters for the rest of the course. A rollback in a later topic returns to a known version. A monitoring alert traces a failure to a release. A governance control later in the course cites evidence about what was built and tested. Each of those depends on a published artifact that is traceable and not silently replaced.

Build once, promote many times. The image tested in the test job should be the image published, not a second build that might differ. Tell students to think about why a rebuild after the tests pass is a different artifact even when the source is identical, because base images, package indexes, and build tools can change between runs.

> **Teaching note:** Ask students what they would look for in the registry to decide which version is in production. Expected answer: a version or commit tag that links to a run and a commit, and a digest that the deployment records. If a student answers "the latest tag", ask what that tag points to right now and how they would know tomorrow.

## Lecture Content: Student Developer Pack and Minute Limits

Students may use the GitHub Student Developer Pack, which includes Actions minutes and other developer benefits for verified students. Eligibility depends on verification at the time of enrollment. The allowance and the rules for private versus public repositories change over time, so this page states no numbers.

Minutes are a shared budget. Keep the lab workflow small, with one test job, one publish job, and no matrix. If a student runs out, the fix is fewer runs and a check of the usage page.

## Classroom Exercises

**Exercise 1: Why publish only from main?** Show a workflow that publishes on every push and on pull requests. Ask what could go wrong. Expected answer: unreviewed code gets an image in the shared registry, a fork could in some configurations push, and the registry fills with images that nobody should deploy. The correct design publishes from reviewed code on the protected branch and builds without publishing for pull requests.

**Exercise 2: Tag or digest?** Give students two references to the same image, one by tag and one by digest, and ask which one tells them what is running after someone pushes a new image to the same tag. Expected answer: the tag now points to new content, while the digest still identifies the original image. A strong answer then explains which one a deployment should record.

**Exercise 3: What does the dependency line buy?** Ask students to predict what happens to the registry if the dependency is removed from the publish job. Expected answer: publish runs in parallel, so a failing test can still leave a pushed image. The dependency is the gate.

## Lab Setup and Scaffolding

Prerequisites are the GitHub repository from earlier weeks with branch protection on main, the sample application with its pytest suite, and the Jenkins pipeline from the earlier lab for comparison. Students complete the GitHub Actions hosted pipeline with GHCR publish as a graded lab.

Expected trouble spots: the publish step fails with a permissions error because the permissions block is missing or too narrow. The image name has capital letters. The test job passes locally but fails on the runner because a dependency was installed from the student's laptop and not from the requirements file. A student changes the trigger to pull requests while debugging and then forgets to restore it.

Tell students to check the Actions tab after each push. The run log is the primary evidence. A workflow file that looks right and was never run is a common mistake.

## Dependencies and Interactions

The workflow depends on the Git branch protection from earlier weeks. Without it, anyone with write access can push directly to the branch that publishes. The test job should run the same sample tests as the Jenkins work in this topic. The image produced here is the input to the containers work in a later topic.

A later security topic adds gates that attach to this workflow: a secret scan before the build, an image scan before publish, and an approval gate before any deployment. The credential topic covers the credential patterns the workflow may need. The follow-on course handles the deployment step to the Ubuntu VM and signing with cosign, which this course does not cover.

## Security Considerations

A workflow file is code that runs with the repository's privileges. Changing it is a privileged act, and it should go through the same review as application code. This is a PLO3 concern, and the evidence is the pull request and the branch protection record.

Key controls: set the permissions block explicitly, starting from read-only and adding package write only for the publish job. Publish only from the protected branch. Pin third-party actions to a fixed version or commit, so a changed action does not run in your pipeline without review. Keep untrusted input out of run steps. Putting a pull request title or branch name directly into a shell command lets a crafted name run commands, so pass such values through environment variables instead. Do not print secrets. Masking in the log is a convenience, not a guarantee.

Warn students about the pull request trigger variants that run with secrets. They should read the trigger documentation before they use any variant that gives a fork's code access to the base repository's secrets. This workflow uses the plain pull request trigger for tests and does not grant secrets to fork runs.

## Modern Context

Hosted CI with a workflow file in the repository is now the common model for new projects on GitHub. Tags, digests, and access tokens behave similarly across registries, even when commands differ. Artifact signing and attestation are growing areas. This topic introduces traceability, and signing tooling is covered in the follow-on course.

## What's Current

- **GitHub Actions workflows:** Workflows in the repository are the standard hosted pipeline model on GitHub, with hosted runners for most projects.
- **GitHub Container Registry:** GHCR stores container images tied to repositories and owners, authenticated with tokens.
- **Least-privilege workflow tokens:** Workflows set token permissions explicitly, and read-only defaults are the recommended starting point.
- **Pinned actions and supply chain controls:** Pinning third-party actions and reviewing their code is now a recommended practice.
## Reference Links

- https://docs.github.com/
- https://docs.docker.com/
- https://www.jenkins.io/doc/
- https://git-scm.com/doc
