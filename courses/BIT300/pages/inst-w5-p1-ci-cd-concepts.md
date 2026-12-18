---
template: instructor
title: Instructor Notes - Week 5 | Page 1 - Continuous Integration and Delivery Concepts
week: Week 5 - CI/CD Pipelines
---

## Learning Objectives

- Define continuous integration, continuous delivery, and continuous deployment, and state the difference between the last two in one sentence.
- Describe each stage of a delivery pipeline and name the input and output of each stage.
- Explain why an early, cheap failure is worth more than a late, expensive one, and connect that idea to the Three Ways from earlier in the course.
- Define a quality gate, place gates on a pipeline diagram, and justify each placement.
- Compare a manual, batched release with an automated pipeline in terms of feedback time, risk, and who must act.

## Key Teaching Points

- Continuous integration means developers merge to a shared branch often, and every merge is built and tested automatically.
- Continuous delivery means every change that passes the pipeline is kept in a releasable state. A person still decides when production receives it.
- Continuous deployment means a change that passes the pipeline goes to production with no manual approval step. Present it as the far end of the same spectrum, not a separate discipline.
- A pipeline is an ordered set of stages. Each stage takes the output of the one before it and must pass before the next one runs.
- A failed stage stops the pipeline. The stop is the feature. A change that fails a check does not advance.
- Fail fast means the cheapest checks run first, so the author sees the failure while the change is still in their head.
- Integration risk grows with the time between merges. Small, frequent merges keep each conflict and each failure small enough to read.
- A quality gate is a condition a change must meet before it advances. Tests, scans, and human approvals are the common gates.
- Build once and promote the same artifact through environments. Rebuilding for each environment means the thing tested is not the thing deployed.
- A green pipeline run is strong evidence, not a guarantee. The gates only check what they were written to check.
- Pipelines are code. They belong in version control and receive the same review as application code.

## Lecture Content: Continuous Integration, Delivery, and Deployment

Start with the three terms because students mix them up for the whole course. Continuous integration (CI) is the practice of merging work into a shared branch frequently, with an automated build and test run on every merge. The point is to learn about breakage within minutes, while the change is small and the author is still available.

Continuous delivery (CD) extends CI. After the build and tests pass, the change is packaged and put in a state where it could be released at any time. The release itself may still need a person to press a button. The defining property is that the software is always in a deployable state, which is a property of the pipeline and the team's habits, not of the tool.

Continuous deployment is the stricter version. A change that passes every automated gate goes to production without a human approval step. Many teams do not do this, and that is a legitimate choice. It requires tests and monitoring that a team trusts enough to act on without a person watching.

> **Teaching note:** Students often read "CD" and assume it always means full automation to production. Ask them to name the approval step in a system they have used. Most consumer software has one, even when the team calls the process continuous delivery. The distinction is about where the human decision sits, not whether one exists.

## Lecture Content: Pipeline Stages and Fail Fast

A typical pipeline has these stages: source (a commit or merge triggers the run), build (compile or package the code and produce an artifact), test (run automated checks against the artifact), package or publish (store the artifact in a registry or repository), and deploy (move the artifact to an environment). Some teams add a staging environment before production, and some add a security scan between build and publish. The exact list varies. The principle does not: each stage has one job, one clear pass or fail result, and one output the next stage can use.

Fail fast is the rule that orders those stages. Put the cheapest and most informative checks first. A syntax error caught in seconds costs almost nothing. The same error found after a twenty-minute build and a deployment to staging costs a rerun, a second review of the logs, and possibly a rollback. The earlier the signal, the smaller the loop.

Connect this to the Three Ways from earlier in the course. The feedback principle is the reason a pipeline exists at all. A pipeline that runs a full suite only once a week gives feedback once a week. The stage order is a feedback design decision.

> **Teaching note:** Draw the pipeline on the board as boxes joined by lines, with one box per stage, and mark the point where a failure stops the flow. Ask students to place a human approval box somewhere. The most common answer is just before production, and the follow-up question is whether the approval can see the test results.

## Lecture Content: Quality Gates

A quality gate is a check that a change must pass before it moves to the next stage. Gates are a control. They turn a policy ("code must have passing tests before it ships") into something the system enforces instead of something a person remembers.

Gates fall into three kinds. Automated functional gates run tests and fail the build on a failing test. Automated security gates run scans, such as a secret scan on the repository or an image scan on the built artifact. Human gates require an approval from a named person or role. Each kind catches different things. Automated tests catch regressions. Scans catch known-bad patterns. Human review catches intent and context that a machine cannot judge.

A gate only enforces what it checks. A test suite that never covers the payment code does not gate payment changes. A scan with its severity threshold set above every finding passes everything. Students should learn to ask what each gate actually tests, and what it would miss.

> **Teaching note:** Point out that "continue on error" and similar settings turn a gate into a notification. A gate that cannot stop the pipeline is a log entry. This is the most common way a pipeline loses its value without anyone noticing.

## Lecture Content: The Old Way Versus CI/CD

Under the older model, teams worked in long-lived branches for weeks or months, merged everything at the end of a release cycle, and then tested the combined result for the first time. Testing was a phase, usually run by a separate group, and deployment was a manual procedure with a long checklist and a night-time window. When something broke, the change history was large and the cause was hard to find.

A CI/CD model changes the shape of the work. Changes are small and merge often. The build and test run happens on every change, so the first person to find a problem is usually the person who caused it. Deployment is repeated often, so it becomes routine and gets tested like any other code. The cost is discipline. Teams must keep changes small, keep the main branch green, and invest in tests that are fast enough to run on every merge.

Be fair to the older model. Batching made sense when building and deploying were expensive, and some regulated environments still require release approvals and change records. The pipeline does not remove the need for those controls. It makes them cheaper to satisfy because the evidence is produced automatically.

## Classroom Exercises

**Exercise 1: Integrate frequently versus integrate at the end.** Ask why integrating frequently is better than integrating at the end of a cycle. Expected answer: conflicts and failures are smaller and easier to trace, and the person who caused a problem is still close to the change. Push further: what is the cost of frequent integration? Expected answer: the team needs fast tests and a habit of keeping the main branch working.

**Exercise 2: What does "always deployable" mean?** Ask students what it would take for their team to deploy the main branch at any moment. Expected answer: every merge passes the same automated checks, incomplete work is hidden behind flags or kept off the main branch, and deployment is a repeatable procedure. A strong answer names the test level needed to trust continuous deployment, and explains that the answer depends on how costly a bad release is.

**Exercise 3: Where should quality gates go?** Give the class the pipeline diagram from the lecture and ask where tests, the secret scan, the image scan, and the approval gate belong. Expected answer: the secret scan early, before anything is built, because a leaked credential is already exposed once it is in a pushed commit. Unit tests early and fast. Image scans after the build and before publishing. A human approval close to production, with the test results visible to the approver. Accept reasoned alternatives, but ask each student what the gate would miss if it were moved later.

**Exercise 4: Phoenix reading, Chapters 17-29.** Students read Chapters 17-29 for Discussion 3. Ask them to find one deployment or handoff problem described in the reading and name the pipeline stage that would have caught it earlier. Do not let students paraphrase the book's dialogue directly in the discussion. Expected answer varies, but a good response names a stage, names the failure it would catch, and names what the team would still have to decide.

## Lab Setup and Scaffolding

Prerequisites come from earlier weeks. Students need a working Git repository from the earlier Git lab, with branch protection and pull request review in place. The Jenkins work in this topic uses the Linux Mint control node built in an earlier lab. The GitHub Actions work uses the student's GitHub repository. The graded items for this topic are the Jenkins pipeline with a pytest stage (graded lab) and the GitHub Actions hosted pipeline with GHCR publish (graded lab).

Before the labs, make sure students can state the difference between a pipeline that runs tests and a pipeline that is required to pass before merge. Many students build a pipeline that runs tests and assume that is enough. It is not, until branch protection requires the check.

Expected trouble spots at this stage are conceptual, not technical. Students confuse CI with a Jenkins install. Students assume a green run means production is safe. Students write a test that always passes and then believe the gate works. The fix for each is a deliberately failing test, which the Jenkins lab requires, and a short discussion of what the gate checks.

## Dependencies and Interactions

This topic depends on Git branches and pull requests from earlier weeks. Branch protection is what turns a pipeline result into a merge control. It depends on idempotent configuration thinking from earlier weeks, because the deploy stage must be safe to run again. The artifact produced here is a container image in a later topic, so containers are the next step in the same pipeline.

The pipeline is where the security topics later in the course attach. Secret scanning, image scanning, least-privilege job permissions, and approval gates are all stages or gates. Deployment strategies and monitoring in later topics depend on the pipeline producing a versioned release that can be rolled back. Deployment of the course's Ubuntu VM is handled in the follow-on course, not in this one.

## Security Considerations

A pipeline runs code, and it often runs with credentials. A compromised step or a malicious pull request can read secrets and change what gets deployed. This is a PLO3 concern: the controls must be designed and their evidence kept. Students should treat the pipeline as part of the attack surface.

Gates are security controls only when they cannot be bypassed quietly. Required checks, protected branches, and approvals that the author cannot give themselves are the mechanisms. Settings that let a failing stage continue, or that let administrators skip checks without a record, weaken the control. Ask students to find the settings that would allow each bypass in their own repository.

Do not let a passing test suite stand in for a security review. Tests verify behavior that someone thought to test. Scans verify known patterns. Neither proves the code is safe.

## Modern Context

Continuous integration is standard practice across the software industry, and most teams now run it on hosted services rather than on servers they maintain. The core definitions have been stable for many years. What has changed is the tooling: pipelines are defined in files in the repository, runs happen on hosted machines that start clean, and artifacts are stored in registries with version tags.

Supply chain concerns have raised the importance of gates. Secret scanning, dependency checks, and artifact provenance are now routine topics, where they were optional a decade ago. Keep claims to what is observable: students can run these controls and see their effect. Avoid statements about industry-wide percentages unless a source is checked.

## What's Current

- **Continuous integration:** Practice is widespread. Hosted CI services are the default for new projects, and self-hosted servers are the exception for most teams.
- **Pipelines as code:** Pipeline definitions live in the repository beside the application and go through the same review.
- **Hosted build runners:** Each run starts on a fresh machine, which reduces leftover state but still requires credentials to be scoped carefully.
- **Artifact promotion and immutable images:** Teams build once, tag the artifact, and promote the same artifact rather than rebuilding per environment.
- **Supply chain controls:** Secret scanning, image scanning, and provenance are now common additions to the pipeline.

## Reference Links

- https://www.jenkins.io/doc/
- https://docs.github.com/
- https://docs.pytest.org/
- https://git-scm.com/doc
