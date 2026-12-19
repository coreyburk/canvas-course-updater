---
template: page-f2
title: Week 6 | Page 3 - OpenTofu: Declarative Infrastructure and Drift
week: Week 6 - Containers and Infrastructure as Code
---

## Learning Objectives

- Explain how declarative provisioning differs from running commands by hand, and why a declared configuration can be applied more than once with predictable results.
- Run the `init`, `plan`, `apply`, and `destroy` cycle with the `tofu` command, and say what each step does to the project and to the real resources.
- Read a plan and identify create, update, destroy, and replace actions.
- Explain what a provider is and why `init` downloads one, and explain what the state file records.
- Detect drift from a manual change, decide whether to restore the declared state or record the change in code, and explain why the state file must never be committed.

## Why This Matters

Infrastructure is the set of networks, storage, services, and accounts that an application runs on. When someone builds it by hand, the steps live in a person's memory, a chat log, or a shell history, and nobody can review them, repeat them, or prove what was done. Infrastructure as code moves the description into a file that can be read, reviewed, versioned, and applied the same way each time. Lab 6.3: OpenTofu and Drift Detection asks you to describe a small set of resources this way, change them, and recover from a manual change, which is the same workflow teams use on real cloud accounts.

A manual change that nothing records is also a control failure. If an administrator edits a resource directly, the declared configuration and the real system no longer agree, and the next person to apply the configuration may undo a fix or break a service. Detecting that gap is the purpose of drift detection, and it is one reason this page supports PLO3 and PLO5.

The examples in this page use a generic resource that writes a text file on the local machine. It needs no cloud account, and it lets you practice the full workflow without touching anything that matters. The lab uses a different file, so the names and values here are for practice only.

## Declarative Provisioning

### Imperative versus declarative

An imperative approach is a list of steps: create this, then configure that, then start the other thing. Running the list twice can fail or create duplicates, because the second run does not know what the first run already did. A shell script is usually imperative.

A declarative approach describes the end state: there should be one network, one volume, and one container with these settings. The tool compares the description with what exists, works out the differences, and makes only those changes. Running the same description twice should produce no changes the second time. That property is called idempotence, and it is the same idea as the configuration management work from earlier weeks, applied to infrastructure objects such as networks, storage, and cloud resources.

### OpenTofu and Terraform

OpenTofu is an open-source tool that reads configuration written in HashiCorp Configuration Language, usually called HCL. The command-line program is `tofu`. Terraform uses the same language and a very similar command set, and job postings often name Terraform. The skills transfer between the two tools, and the lab names both so that you recognize either one.

## Providers

A provider is a plugin that knows how to talk to one kind of system. The Docker provider talks to the Docker daemon. A cloud provider talks to a cloud API. A local provider manages files on the machine that runs the tool. Resources in your configuration belong to a provider, and the provider performs the create, read, update, and delete calls on your behalf.

You declare the providers a project needs in a `required_providers` block. Each entry names a source and a version constraint. `init` downloads the providers that match those constraints. Pinning a provider version is the same discipline as pinning an image tag: the same configuration should produce the same behavior on a different day.

```hcl
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}
```

The version constraint `~> 2.5` allows any 2.x release at or above 2.5. It limits which provider releases `init` accepts.

## The Core Workflow: init, plan, apply, destroy

The workflow has four commands, and each one does a different job.

| Command | What it does | What it changes |
|---|---|---|
| `tofu init` | Reads the provider declarations, downloads the providers, and prepares the working folder | Creates a hidden `.terraform` folder and a lock file. It does not change any resource |
| `tofu plan` | Compares the configuration, the state, and the real resources, then shows the actions it would take | Nothing. A plan is a preview |
| `tofu apply` | Carries out the planned actions after you confirm | Creates, updates, or replaces real resources and updates the state file |
| `tofu destroy` | Plans and then removes every resource the state file records for this configuration | Deletes real resources and updates the state file |

Two helper commands are useful alongside these. `tofu fmt` rewrites the configuration into a standard layout, and `tofu validate` checks the configuration for errors without contacting any provider.

A sample configuration for the practice exercise follows. It declares one resource, a local file with text content. The `var` block gives the content a default that you can change:

```hcl
variable "note_text" {
  type    = string
  default = "Example note for the sample resource"
}

resource "local_file" "note" {
  filename = "${path.module}/note.txt"
  content  = var.note_text
}
```

Running the four commands against that configuration in a practice folder looks like this:

```bash
tofu init
tofu validate
tofu plan -out=tfplan
tofu apply tfplan
```

The `init` step prints a line confirming that the provider was installed. The `apply` step runs the plan saved in `tfplan` and prints a summary:

```text
Apply complete! Resources: 1 added, 0 changed, 0 destroyed.
```

Destroy removes what the configuration created:

```bash
tofu destroy
```

After destroy, the `note.txt` file no longer exists, and the state file records no resources. The state file itself stays in the folder, so keep it out of version control as described later in this page.

Saving a plan with `-out` and applying that exact file guarantees that the changes you reviewed are the changes that run. A saved plan can contain sensitive values, so treat it like the state file.

## Reading a Plan

A plan lists each resource and the action it will take, using symbols. The output below is illustrative. The exact wording and layout vary between versions, so compare against the output on your own machine:

```text
OpenTofu used the selected providers to generate the following execution plan.
Resource actions are indicated with the following symbols:
  + create

OpenTofu will perform the following actions:

  # local_file.note will be created
  + resource "local_file" "note" {
      + content  = "Example note for the sample resource"
      + filename = "./note.txt"
      + id       = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.
```

The symbols mean the following:

| Symbol | Meaning | What to check |
|---|---|---|
| `+` | Create a new resource | The arguments are what you intended |
| `-` | Destroy a resource | You meant to remove it, and nothing important depends on it |
| `~` | Update in place | The changed argument can be changed without recreating the object |
| `-/+` | Replace: destroy the old resource, then create a new one | Data in the old resource will be lost unless it was saved elsewhere |

Values marked `(known after apply)` are computed by the provider when the resource is created, such as an ID. They do not show up until the apply runs. The last line gives the totals, and it is the first thing to check. A plan that says zero to add, zero to change, and five to destroy when you expected only a small update is a signal to stop and read the details.

## In-Place Update Versus Replace

Each argument of a resource is either updatable or forces replacement. The provider documentation says which is which. An updatable argument changes the existing object. An argument that forces replacement means the provider cannot change that value on the existing object, so the tool destroys the old object and creates a new one.

For the example resource, changing the content is an in-place update, because the provider can rewrite the file. Changing the filename forces replacement, because the provider treats the old file as a different object. Two plan fragments show the difference:

```text
  # local_file.note will be updated in-place
  ~ resource "local_file" "note" {
      ~ content  = "Example note for the sample resource" -> "Updated note text"
        id       = "3c1f...example"
    }
```

```text
  # local_file.note must be replaced
-/+ resource "local_file" "note" {
      ~ filename = "./note.txt" -> "./renamed-note.txt" # forces replacement
      ~ id       = "3c1f...example" -> (known after apply)
    }
```

The arrow in the output is part of the tool's own plan format, so it appears here inside a code block. The first fragment is an update. The second is a replacement, and the marker `# forces replacement` names the argument that caused it.

A replacement is a risk when the old object holds data or serves traffic. A database volume or a service container that is replaced loses its contents and may drop connections while the new one starts. Before you apply, check every `-/+` line and ask whether the new object can take over the old one's role. The lifecycle settings in OpenTofu can create the new object before the old one is removed, which is useful for some services. For this practice file, replacement only recreates the file.

## Providers and State

### What the state file records

The state file is a JSON record of the objects the tool manages. It maps each resource in your configuration to the real object it created, and it stores the attributes the provider reported, including IDs. The tool reads state on every plan to know what exists. By default, the state file is `terraform.tfstate` in the project folder, and a backup of the previous state sits beside it.

You can list the managed objects with `tofu state list`, and you can inspect one with `tofu show`. Both commands read the state file. Neither command changes anything.

### Why the state file must never be committed

State can contain sensitive values in plain text. Providers store the attributes they return, and that often includes passwords, access keys, connection strings, and generated secrets. A state file committed to a repository exposes those values to everyone who can read the repository, and a public repository exposes them to the internet. Deleting the file in a later commit does not remove it from the history.

The rule is simple. Add state files to `.gitignore` before the first `apply`. The usual entries are these:

```text
*.tfstate
*.tfstate.*
.terraform/
*.tfplan
```

Also keep local variable files that hold real values out of the repository. Commit only the configuration and a lock file, and check `git status` before every commit. Teams that share state use a remote backend with encryption and locking, which keeps the file off individual laptops. The practice exercises in this course keep state local, and the security note applies to them anyway.

If the state file is lost, the tool no longer knows what it created, and a later apply may create duplicates. Back up state as carefully as the systems it describes.

## Drift

Drift is a difference between what the configuration declares and what actually exists. It happens when someone changes a resource outside the tool, such as editing a file by hand, removing a container with a direct command, or changing a setting in a web console. The tool does not know about the change until it reads the real resource, which happens during a plan.

The practice exercise shows drift with the local file. Edit the file directly, then run a plan:

```bash
echo "Edited by hand outside the tool" > note.txt
tofu plan
```

The plan reports that the content differs from the declared value and proposes an update in place to restore it. Applying that plan puts the declared content back.

Drift leaves two choices. You can restore the declared state by applying the configuration, which treats the configuration as the source of truth. Or you can decide the manual change was correct, record it in the configuration, and then apply so the two agree. Either choice is valid. The mistake is leaving the difference in place and forgetting it, because the next person to apply will make the decision for you without reviewing it.

In a team, every change goes through the configuration, and a scheduled plan that reports drift is treated as an alert. A manual change is an unreviewed change until someone records it.

## Cloud APIs and moto

Practicing against a real cloud account takes money, accounts, and approvals, and a mistake can create costs or expose data. The practice uses moto, an open-source library that imitates the APIs of a cloud provider. It can run as a server in a container on your own machine. Its API endpoint is local, so you can point the cloud provider at it and run the same init, plan, apply, and destroy cycle you have just seen. Resources such as an object storage bucket or an identity role are created in the local server and not in any real account.

No account or credit card is needed, and the work runs offline once the image is on the machine.

moto does not enforce every rule that a real cloud provider enforces. It emulates the API calls and returns responses that look right, but an identity policy that would deny an action in a real account may succeed in moto. Use moto to practice the workflow and the resource structure. Do not use it to decide whether a permission policy is secure. Test policies in a real environment that your instructor has authorized, and be careful about what you conclude from a local test.

Use dummy access keys for moto, never real cloud credentials. The provider endpoint settings point the provider at the local moto server rather than at a real cloud.

## Applied: Hands-On Walkthrough

This walkthrough runs the full cycle on the sample local file. Work in a new practice folder that is not your lab repository.

**Step 1: create the folder and the configuration.** Create a folder named `tofu-practice`. Inside it, create `main.tf` with the provider block and the resource shown earlier on this page.

**Step 2: add the ignore file before the first apply.** Create a `.gitignore` in the same folder with the entries shown in the state section, then confirm the state file is ignored after the first apply.

**Step 3: initialize, format, and validate.**

```bash
tofu init
tofu fmt
tofu validate
```

The `init` output reports the provider it installed. The `validate` command reports that the configuration is valid, which checks the syntax and the arguments without contacting any provider.

**Step 4: plan and apply.**

```bash
tofu plan -out=tfplan
tofu apply tfplan
cat note.txt
```

The plan should show one resource to add. After the apply, `note.txt` holds the default text.

**Step 5: create drift.** Change the file by hand, then plan without applying:

```bash
echo "Edited by hand outside the tool" > note.txt
tofu plan
```

Read the plan. It should show an update to `content` in place. Do not apply yet. Write one sentence in your notes that says whether you would restore the declared content or record the change.

**Step 6: restore the declared state.** Apply the plan:

```bash
tofu apply
cat note.txt
```

The file again holds the declared text, and a second plan reports no changes.

**Step 7: make an in-place update.** Change `default` in the variable to a new sentence. Plan and read the symbol next to `content`. It should be `~`, an update in place. Apply it.

**Step 8: force a replacement.** Change the `filename` argument to `./renamed-note.txt`. Plan and find the `-/+` line and the `# forces replacement` marker. Apply the plan, then list the folder to see that the old file was removed and the new file was created.

**Step 9: destroy and check the state.**

```bash
tofu destroy
tofu state list
ls
```

The destroy command removes the file. The state list prints nothing, and the file no longer exists in the folder. The state file itself may still be present with no resources in it, and it must stay out of version control.

## Security Considerations

Keep every real secret out of the configuration files. Provider credentials belong in the environment or in a store the host controls, not in `.tf` files. A value written into a configuration will be recorded in state and possibly in version control.

Treat the state file and saved plan files as sensitive. Add them to `.gitignore`, do not commit them, and back them up with the same care as the systems they describe. Use an encrypted, locked remote backend when more than one person works on the same resources.

Review every plan before you apply it, and watch for `-/+` lines and for unexpected deletions. A replacement can destroy data, and a destroy can remove a service. Saved plans let a reviewer approve the exact changes that will run.

Drift is a control failure. A change made outside the tool is unrecorded and unreviewed until someone records it. Detect drift on a schedule, and decide each case explicitly.

When using moto, use dummy credentials and remember that it does not enforce every IAM rule. Do not treat a passing local test as proof that a policy is secure.

This page supports PLO3 and PLO5, because state handling, review of plans, and drift detection are the controls that keep infrastructure changes visible and accountable.

## Real-World Context

Teams keep configuration in version control, review changes in pull requests, and run plans in a pipeline. Applies often run under a service account with narrow permissions, and state lives in a remote backend with locking so two people cannot apply at once. Tools have changed. OpenTofu and Terraform now have separate project histories, but the skills transfer between them. Reviewing a plan before applying it, and treating drift as a finding, has stayed the same.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Committing `terraform.tfstate` or a saved plan file | The file can hold passwords and keys in plain text, and history keeps it even after deletion | Add state and plan files to `.gitignore` before the first apply |
| Applying without reading the plan | A replacement or a destroy can remove data or a service without warning | Read every symbol and the totals, then apply a saved plan file |
| Editing a managed resource by hand and leaving it that way | The configuration and the real system disagree, and the next apply undoes the change without review | Restore the declared state or record the change in the configuration, then apply |
| Writing a real password into a `.tf` file | The value is stored in state and in version control | Supply secrets from the environment or a secret store, and keep real values out of the project |
| Assuming a moto test proves an IAM policy is secure | moto does not enforce every IAM rule | Use moto for workflow practice and test policies in an authorized environment |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| `init` cannot download a provider | No network access, a mistyped provider source, or a version constraint that matches no release | Check the source name and the version constraint, and confirm the machine can reach the provider registry |
| A plan wants to replace a resource you only meant to update | The changed argument forces replacement | Read the `# forces replacement` marker, revert the argument, or accept the replacement only after checking the data impact |
| A command reports that the state is locked | Another run holds the lock, or an earlier run stopped without releasing it | Confirm no other run is active before forcing an unlock, and record the reason |
| The plan shows drift you did not expect | Something changed the real object outside the tool | Find the change, decide whether to restore or record it, and then apply |

## Resources

- OpenTofu documentation: https://opentofu.org/docs/
- OpenTofu project home page: https://opentofu.org/
- OWASP, for general guidance on handling secrets and configuration: https://owasp.org/
