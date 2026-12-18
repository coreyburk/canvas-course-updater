---
template: instructor
title: Instructor Notes - Week 6 | Page 4 - Orchestration Concepts and Policy Scans
week: Week 6 - Containers and Infrastructure as Code
---

## Learning Objectives

- Explain scheduling, scaling, and self-healing as the problems an orchestrator solves, and describe the desired-state loop that performs them.
- Explain why a container restart policy on one host provides only part of self-healing.
- Run a policy scanner against an exported OpenTofu plan and read the findings by resource and severity.
- State what a policy scanner finds, what it misses, and why a clean scan is not proof that a system is secure.
- Explain, in plain words, how a saved scan result serves as evidence for a governance control.

## Key Teaching Points

- Orchestration is the work of running many containers across machines. It covers where each container runs, how many run, and what happens when one fails.
- Scheduling places a workload on a machine that has room for it and meets its constraints. Scaling changes the number of copies to match load. Self-healing replaces or restarts what has failed so that the running state returns to the declared state.
- The core pattern is a control loop. The system holds a desired state, observes the actual state, and acts to close the gap. Drift from the OpenTofu lab is the same gap, seen from the configuration side.
- A restart policy on one Docker host restarts a failed container on that host. It does not move the work to another machine, and it does not scale anything. That gap is why orchestrators exist.
- Kubernetes is the orchestrator most students will meet. It is not taught in this course. the follow-on course owns Kubernetes and the GitOps tool Argo CD. This page teaches the concepts only.
- A policy scanner reads configuration and reports patterns it was written to detect. It does not run the system and does not see what the system does.
- A scanner finds known bad settings in the plan, such as an unencrypted storage object or an overly broad permission. It misses runtime behavior, drift after apply, logic errors, and the business context of a finding.
- A scan with no findings is a result for the rules that ran on that plan. It is not a pass on the whole system.
- A finding can be accepted only with a recorded reason. An unexplained suppression weakens the control.
- A scan that reports and continues is a log entry. The control exists only when the pipeline fails on findings above a threshold.

## Lecture Content: Scheduling, Scaling, and Self-Healing

Start from a single host. A student's Docker Web Server runs on one VM. If the process crashes, a restart policy can bring it back. If the VM stops, nothing brings the container back until someone starts the VM. If the load doubles, nothing adds a second copy. Ask the class what would fix each of those three cases. Expected answers: a restart policy fixes the crash, a second host and a scheduler fix the host failure, and a scaling rule fixes the load. That list is the reason orchestration exists.

Scheduling is the placement decision. An orchestrator checks which machines have enough memory and CPU, which meet the constraints on the workload, and places the container there. Scaling changes the replica count, either by hand or by a rule that watches a measure such as load. Self-healing replaces a failed copy and returns the count to the declared number.

Use the control loop as the frame. The desired state is written down. The observed state is measured. The difference drives an action. The same loop explains why the orchestrator and the OpenTofu plan share a model: both describe a target and close the gap to it. A student who understands the loop can read a Kubernetes manifest later without learning it from scratch, but this course does not teach manifests.

> **Teaching note:** Students often think self-healing means "the app never fails." It means the system detects the failure and returns to the declared state. The application can still fail, and the monitoring work in Week 9 is how the team learns that it did. Make the distinction explicit so that students do not treat the orchestrator as a substitute for monitoring.

## Lecture Content: Why There Is No Kubernetes Lab Here

This course does not run a Kubernetes lab, and that is a deliberate scope decision. The orchestration material in this week is a concept lesson, with no lab, no points, and no cluster. the follow-on course covers Kubernetes, its security controls, and Argo CD as the GitOps tool that reconciles a repository against a cluster. Teach the concepts here, then say plainly that students will work with the tools in the follow-on course.

If a student asks how to write a deployment file, the answer is that this course covers the idea and the follow-on course covers the file.

## Lecture Content: Policy Scans of the OpenTofu Plan

The policy scan is a step on the OpenTofu lab's plan file. The plan is exported to a machine-readable form, and a general-purpose infrastructure policy scanner reads it against a set of rules. Use one scanner for the lab, and record its version with each report.

The scan is a deliverable of the OpenTofu lab, and its output is evidence for the governance lab in Week 10. Teach the result as a table of findings. Each finding names a rule, a resource, and a severity. Students should state what the rule says is wrong, which resource triggers it, and whether it applies to this lab's situation. Expect few findings on the Docker-only parts of the plan, because many rules are written for cloud resources. That is a limit of the rules, not evidence that the containers are safe. The moto bucket and role will produce most of the findings.

## Lecture Content: What a Scanner Finds and What It Misses

A scanner finds patterns in configuration. Typical patterns are an unencrypted storage object, a public access setting, a missing logging or versioning setting, a permission that uses a wildcard, and an image reference with no pinned tag, depending on the rules in use. Each is a fact about the text of the plan. A scanner can check that text against a rule faster and more consistently than a person reading it.

A scanner misses several things. It does not run the system, so it does not know what the container does after it starts. It does not see drift after an apply, which is why the OpenTofu drift lab needs its own check. It does not judge logic, such as a rule that allows the right action for the wrong principal. It does not know the business context of a finding, so it cannot say whether a finding matters to this team. It cannot see secrets that were never written into the configuration. And as the OpenTofu lesson said, the moto target does not enforce every IAM rule, so a clean scan of an IAM policy does not mean the policy would hold on a real cloud.

Teach triage as part of the lesson. For each finding, a student either fixes the configuration or records an accepted risk with a reason. The reason must be specific: what the risk is, why it does not apply or is accepted, and who decided. A suppression with no reason is the weak point of every scanner setup.

> **Teaching note:** Students often read "zero findings" as "secure." Ask them to list three things the scan could not have caught in their own plan. The list is usually short and specific, and it makes the limit concrete.

## Lecture Content: The Scan as Governance Evidence

The governance lab in Week 10 asks students to map controls to the functions in the NIST Cybersecurity Framework 2.0. This week's scan produces the kind of evidence that lab needs. In plain words: a control is something the team does on purpose, and evidence is a record that the control ran and what it found.

Keep three things with the scan result. The first is the saved report, with the date, the tool version, and the plan it read. The second is the commit the plan came from, so the scan can be tied to a specific state of the code. The third is the triage record, which shows what was fixed and what was accepted, by whom, and why.

With those three things, the scan is evidence that a protection control ran on a change and that a person decided what to do with each result. That is the claim Week 10 asks students to make about their own controls. Students who keep only the pass or fail line have weaker evidence than students who keep the full report and the triage decisions.

> **Teaching note:** Do not let students present a scan report without the commit and the triage notes. Those are the parts that make it evidence. A report alone shows that a tool ran, and an auditor will ask what happened to each finding.

## Classroom Exercises

**Exercise 1: Restart policy versus self-healing.** Ask students to list three failures a single Docker host cannot recover from by itself and explain why. Expected answer: a host failure, a capacity shortfall, and a failure that repeats on the same host. The point is that a restart policy covers a process crash and nothing more. Ask what the team would need to add. Expected answer: more hosts, a scheduler, and monitoring to notice the failure.

**Exercise 2: Triage without answers.** Give students a short list of generic findings, not the lab's findings, such as an unencrypted storage object, a public access setting, and a broad permission. Ask which they would fix, which they would accept with a reason, and what evidence each decision needs. Expected answer: a fixable configuration problem is fixed and retested. An accepted risk has a written reason and an owner. A strong response names the cost of a wrong acceptance.

**Exercise 3: What does a clean scan prove?** Ask the class: "if the scan reports no findings on a plan, what has been shown, and what has not?" Expected answer: the listed rules did not match the plan's text. It does not show that the system runs safely, that drift is absent, or that IAM works as intended. Ask a student to name one thing the scan could not see in the plan.

## Lab Setup and Scaffolding

There is no orchestration lab. The only lab-facing element is the policy scan, which is part of the OpenTofu lab's deliverables. The lab needs the plan saved to a file, the export to machine-readable form, the chosen scanner installed on the control node, and a place to keep the report that is not the repository's public history.

Prerequisites are the OpenTofu lab's plan step, with a saved plan file, and a working control node. Students should not commit the plan export, because it can contain sensitive values, as the OpenTofu lesson explained. The report and the triage notes can be committed if they contain no sensitive values.

Expected trouble spots are these. The scanner version reports findings that differ from the rule list in the lab notes. The export command produces a file the scanner cannot read because of the input format. A student expects a clean pass on the Docker parts and is surprised by the findings on the cloud-shaped resources. Students copy a suppression from a forum without reading it. Each trouble spot is a chance to teach the limits described above.

## Dependencies and Interactions

Orchestration depends on the containers and the restart and port behavior from earlier this week. Self-healing depends on monitoring to notice failures, which Week 9 covers. The policy scan depends on the plan from the OpenTofu lab, and it works as a gate in the Week 5 pipeline work. The scan result feeds the Week 10 governance lab as evidence. the follow-on course takes the orchestration concepts into Kubernetes and Argo CD.

## Security Considerations

A scanner is a control only when its failures stop the pipeline. A scanner whose output is ignored, or whose threshold is set above every finding, passes everything and gives false comfort. Students should set the threshold and check that it fails a test change.

The scanner and the scanner's rules are software. Pin the version and record it with each report, as the image and provider pins on earlier pages require. A rule set that changes silently changes the results.

The plan export can hold sensitive values. Treat it as sensitive. Do not commit it, do not paste it into a public issue, and do not send it to a hosted service without checking what that service keeps.

Suppressions are a security decision. A suppression with no reason, or one that names a whole category of rules, weakens the control in the same way a disabled gate does. Students should be able to explain each accepted risk in one sentence.

## Modern Context

Container orchestration is standard for teams that run many services, and Kubernetes is the orchestrator named most often. Many teams use managed platforms that hide much of it, so the concepts matter even when the platform does the work.

Policy as code is now a common practice. Teams express rules in files, run them against plans or manifests, and fail the pipeline on violations. The scanners available change over time, and the consolidation of older tools into larger scanners is one such change.

## What's Current

- **Orchestration and control loops:** Orchestrators place, scale, and heal workloads by reconciling desired and actual state. Kubernetes is the most common example.
- **Managed container platforms:** Many teams run managed orchestration and need the concepts more than the day-to-day controls.
- **Policy as code for infrastructure:** Teams run rule sets against infrastructure plans and fail pipelines on violations.
- **Scanner consolidation:** Several standalone scanners have been folded into larger tools, so the tool named in a lab should be checked against its current maintainer.
- **Scan results as governance evidence:** Audits and reviews ask for dated, specific evidence, including the tool version, the commit, and the triage decisions.

## Reference Links

- https://kubernetes.io/docs/
- https://opentofu.org/docs/
- https://www.nist.gov/cyberframework
- https://docs.docker.com/
- https://owasp.org/
