---
template: instructor
title: Instructor Notes - Week 6 | Page 3 - OpenTofu, Declarative Infrastructure, and Drift
week: Week 6 - Containers and Infrastructure as Code
---

## Learning Objectives

- Distinguish declarative provisioning from a sequence of manual or scripted commands, and explain why the declarative form converges on re-run.
- Explain what `plan` and `apply` each do, and why a saved plan file makes the reviewed change the applied change.
- Explain what state records, why it can hold sensitive values, and why it must stay out of version control.
- Detect configuration drift from a manual change, and choose between restoring the declared state and accepting the change in code.
- Describe what the moto cloud-API target proves, and name what it does not prove, including IAM enforcement.

## Key Teaching Points

- Declarative provisioning describes the end state. The tool compares that description with the recorded state and the real infrastructure, then computes the actions. Imperative provisioning lists the actions in order, and the list breaks when run a second time.
- OpenTofu is an open-source fork of Terraform, and it uses the same HCL configuration language. Students will see both names in job postings, so the lesson names both.
- `tofu plan` computes the change without making it. A saved plan file makes the reviewed change the same as the applied change. `tofu apply` on the saved file applies exactly what was reviewed.
- The state file maps configuration to real objects. It can contain sensitive attribute values in plain text. It belongs in `.gitignore`, and students should understand why before they run the first apply.
- The lock file records provider versions and checksums. It is meant to be committed. The state file and the downloaded provider folder are not.
- The Docker provider can reach a remote daemon over SSH. The Linux Mint control node runs OpenTofu, and the Ubuntu Server VM runs the Docker daemon.
- The moto target runs in a container with no account. It lets students exercise cloud-shaped resources offline. It is an emulator of an API, not the real cloud, and it does not enforce every IAM rule.
- A manual change to a managed object is drift. Drift is a control failure, because the change is not recorded in the version-controlled definition.
- The plan symbols tell the story: a plus sign creates, a minus sign destroys, a tilde updates in place, and a minus-plus pair replaces.
- The fix for drift is a decision, not a reflex. Restore the declared state, or change the code to match a reviewed change. Both are recorded.

## Lecture Content: Declarative Provisioning and Convergence

Start with two versions of the same request: make sure a container named for the course is running and publishes port 5555. The first version is a shell script that runs a start command. The second is a configuration that declares the container, its port, and its image. Ask what happens when each is run twice. The script fails or creates a second container, depending on how it was written. The declared configuration reports no change, because the desired state already exists.

This is the same convergence idea students met with Ansible in Week 4. The lesson is about the shape of the instruction. A declared state can be checked against reality and corrected. A sequence of commands assumes the starting state and breaks when that assumption is wrong.

Introduce OpenTofu next. The `tofu` command is the CLI, the configuration files end in `.tf`, and providers are plugins that talk to a platform. The Docker provider talks to a Docker daemon. A cloud provider talks to a cloud API. The configuration language is the same across providers, which is why one set of habits covers both lab targets.

> **Teaching note:** Students sometimes treat OpenTofu and Terraform as different languages and learn them twice. Say plainly that the configuration is shared and the tool differs. The licence history is a real topic. Terraform moved to a source-available licence, and the OpenTofu fork followed.

## Lecture Content: Plan, Apply, and Saved Plans

The rhythm of the lab is init, plan, apply, and destroy. `tofu init` downloads the providers the configuration names. That step needs network access to a public registry, and students should expect it to fail on a blocked network. `tofu plan` computes the change and prints it. `tofu apply` makes the change. `tofu destroy` removes the managed objects.

Teach the saved plan as a habit. Writing the plan to a file and applying that file means the object that was reviewed is the object that is applied. A plan run and an apply run that happen separately can differ if something changed in between. The saved-plan habit is the same control idea as a reviewed pull request: the thing that gets merged or applied is the thing that was checked.

Teach the plan output as a document. Each resource block shows its action. A plus sign means create. A minus sign means destroy. A tilde means change in place. A minus followed by a plus means destroy and recreate. A student who reads the symbols can predict whether a port change will restart a container. The lab asks students to explain a replace-or-update decision, and the symbol is the evidence.

## Lecture Content: State, Secrets, and Version Control

The state file records which real object each resource block refers to. Without it, OpenTofu cannot tell whether a resource exists or which one to change. The state file can include attribute values in plain text, and some of those values can be sensitive. A state file in a public repository is a leak.

Students should add the state file, its backup, and the local provider folder to `.gitignore` before the first init. They should commit the lock file, because it pins provider versions and checksums. Students often add everything or nothing, so check this distinction explicitly.

> **Teaching note:** The first state file commit is a common mistake, and the fix is hard once the file is pushed. Ask students to check `git status` before every commit during the lab. Treat a committed state file as a reportable incident for the lab exercise, and rotate any value it held.

## Lecture Content: The Docker Provider Over SSH

The lab's main target is the Docker daemon on the Ubuntu Server VM. The Docker provider reaches that daemon over SSH from the control node. The control node holds the SSH key from Week 1 and the hardened key-only login from Week 4. The provider is configured with a host value that uses the SSH scheme and a user and address.

Use the provider's own documentation for its source name, its host syntax, and the SSH settings it needs. Pin the provider version in the required providers block so the lab does not change under students.

Explain what this means for security. The SSH user that the provider uses must be able to talk to the Docker socket, which means membership in the docker group, which is root-equivalent, as covered in the hardening work this week. The lab VM is student-owned, so the grant is accepted here. The same pattern on a shared host is a policy decision, and the course should say so. Also note the host key: the control node must trust the VM's SSH host key, and students should check the fingerprint rather than accepting the first prompt without looking.

## Lecture Content: The moto Cloud-API Target

The second target is an S3 bucket and an IAM role, created against moto's endpoint inside a container on the Ubuntu VM. The AWS provider is pointed at that endpoint, and it uses dummy credentials that exist only for the lab. The lab needs no account, no billing, and no network path to a real cloud.

What the target proves: the configuration is valid against an AWS-shaped API. Resources can be created, read back, changed, and deleted through the same provider calls a real cloud would use. Drift can be detected on cloud-shaped objects, and plan and apply behave the same way they do against Docker. Those are the lessons the lab teaches.

What the target does not prove: moto is an emulator. It does not enforce every IAM rule, so a policy that would deny an action in a real account may allow it in moto. A student who tests a permission boundary against moto has tested the emulator's behavior, not the cloud's. The lab must say this in plain words, and the lesson should return to it when students talk about least privilege.

LocalStack is a possible optional exercise only if the institution approves student accounts, because its current image needs an auth token. Do not make the lab depend on it.

## Lecture Content: Drift From a Manual Change

Drift is the gap between the declared state and the real object. The lab creates it on purpose: a student removes the container by hand with a force-remove command on the Ubuntu VM. The next plan shows that the container is missing and proposes to create it. The apply restores it.

Ask the class what the manual removal was. It was a change that nothing recorded in the repository. Anyone reading the code would believe the container is running. That belief is wrong, and nothing in the system said so until the next plan.

Teach the choice that follows. If the manual change was a mistake, restore the declared state. If the change was reviewed and accepted, record it by editing the code, planning, and applying, so the repository matches reality again. Both paths leave a record. The path that leaves no record is the failure.

> **Teaching note:** Drift is the link to governance. A manual change that nothing records is an unreviewed change, and the governance lab in Week 10 asks students to find controls that would have caught exactly this kind of gap. Say that in plain words so students see the link when they reach it.

## Facilitating the OpenTofu Lab

The OpenTofu lab is a graded lab and is due at the end of the week. It carries the first graded use of declarative provisioning in the course. Facilitate it in these steps.

Start by checking that each student's control node can reach the Docker daemon over SSH before anyone writes configuration. Most of the lab failures happen at that point. Next, check that the lock file and the ignore file are in place before the first init. Ask students to run `git status` after init so they see the state and provider folders appear and then get excluded.

During the apply step, watch for port clashes with the Docker Web Server container from the earlier lab. The student must remove that container or use a different port, and the choice should be the student's, with the reason written down.

When the plan is read, ask the student to explain each symbol out loud. Do not supply the replace-or-update answer. The student's paragraph on that decision is the deliverable.

For drift, let the student make the manual change themselves. Do not run it for them, because the lesson is the recorded gap.

Do not write or hand out the lab's answers. Give hints about the tool, the error, or the command reference, and let students reason from the plan output.

## Dependencies and Interactions

Declarative provisioning depends on the idempotency idea from Week 4, the Docker work earlier this week, and the SSH access from Weeks 1 and 4. Students who skipped the hardened login will have trouble with the provider's connection.

The lab affects the security thread. State and credentials are secrets management problems, which Week 7 covers. The moto target's dummy credentials and the emulator's IAM gap bear on least privilege, also Week 7. The plan file is the input to the policy scan covered later this week, and the drift lesson is the basis for the governance evidence in Week 10. the follow-on course takes the declarative idea further into GitOps, where the repository is the source the cluster is reconciled against.

## Security Considerations

State files and provider credentials are the main secret exposure in this lab. The state can hold sensitive values, the SSH key can reach a root-equivalent daemon, and the dummy cloud credentials must never be reused for a real account. Students should keep all of them out of the repository and out of any shared file.

Pin the provider version and commit the lock file. An unpinned provider can change behavior, or be replaced, without a change in the student's code. This is the same supply chain point as the pinned image tags on the earlier pages.

Do not let students treat a successful moto run as evidence of a cloud permission model. The emulator does not enforce every IAM rule, and the lab says so. Mistaking the emulator for the cloud is the most likely security misunderstanding in the week.

## Modern Context

Declarative provisioning is standard practice for cloud and platform teams. Plan review before apply is also standard, and many teams require approval before the apply step in a pipeline. The concepts have been stable for years. Terraform and OpenTofu share a configuration language, so skills carry over. Students should read a provider's documentation for each attribute instead of copying examples.

## What's Current

- **Declarative provisioning:** Configuration describes the desired state and the tool computes the change. The model is the same across cloud and container providers.
- **Terraform and OpenTofu:** Terraform moved to a source-available licence, and OpenTofu continues the open-source line with the same language.
- **Saved plans and plan review:** Teams review a saved plan and apply that file, often through a pipeline with an approval step.
- **Cloud API emulators:** Emulators let students exercise cloud-shaped APIs offline. Their IAM coverage varies, so state what each one leaves out.
- **Drift detection:** Plan-based drift detection is a routine control in infrastructure teams, and it is the basis for the governance evidence later in the course.

## Reference Links

- https://opentofu.org/docs/
- https://docs.docker.com/
- https://git-scm.com/doc
- https://www.nist.gov/cyberframework
