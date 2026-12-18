---
template: instructor
title: Instructor Notes - Week 10 | Page 3 - Course Close, Retrospective, and the Follow-On Handoff
week: Week 10 - Governance and the Decision Memo
---

## Learning Objectives

- Trace each of the five course outcomes to the weeks where it is assessed, and name the graded item that carries it.
- Describe four delivery and operations roles (platform engineering, SRE, DevSecOps, and AIOps) by their work, and state what is uncertain about each.
- List the prerequisite skills and vocabulary that the follow-on course assumes students bring from this course.
- Explain which parts of DevOps practice depend on human judgment, accountability, and context, and support that view with a specific example from the course.
- Run the closing sessions so students leave with a record of what they built and what they can still show a reviewer.

## Key Teaching Points

- The five outcomes are each assessed by several graded items, and the retrospective should show students where each one lives in their own work.
- Outcome 1 is assessed four times (the DevOps Fundamentals quiz, the SDLC comparison, the Three Ways quiz, and the decision memo), so it is the outcome students most often remember.
- Outcome 5 is the broadest outcome. It is assessed by the security, AI pipeline, OpenTofu, and governance labs, so students should see how those labs share one outcome.
- The course's graded labs produce artifacts that can be shown later: a pipeline file, a playbook, an infrastructure plan, a monitoring configuration, and a governance mapping. Students should know where each one lives.
- Platform engineering, SRE, DevSecOps, and AIOps are roles described by their work. Titles vary by employer, and this course does not forecast which role will grow.
- Careers material is factual and hedged. The course does not give salary figures or job-market claims in this section.
- the follow-on course assumes Git, Docker basics, Jenkins basics, Ansible basics, and the security and governance vocabulary from this course, and it does not repeat those weeks.
- The closing discussion asks which parts of DevOps stay human. Good answers name a specific decision and the reason a person must own it.
- Students who finish this course should be able to explain what a control is, what evidence it produces, and where a reviewer would find that evidence.

## Lecture Content: The Retrospective Against the Five Outcomes

Open the retrospective by putting the five outcomes on the screen in the course's own wording. Students have seen them since the first session, but few can name the weeks that assess each one. The table below is the instructor's map.

| Outcome | Weeks assessed | Graded items |
|---|---|---|
| 1. Define DevOps and understand why DevOps is needed by enterprises. | 1, 2, 8, 10 | DevOps Fundamentals quiz, SDLC Comparison, Three Ways quiz, decision memo |
| 2. Learn the concepts and practices behind the DevOps methodology. | 3, 5, 8 | Group Git, Jenkins pipeline with pytest stage, Three Ways quiz |
| 3. Analyze, compare and contrast traditional software and infrastructure deployment methods with the most common DevOps deployment methods. | 2, 4, 8, 10 | SDLC Comparison, Manual vs Automated, deployment strategies and DORA lab, decision memo |
| 4. Understand and implement release management, configuration management and monitoring in DevOps. | 4, 5, 9 | Ansible Setup, Ansible Playbooks, Jenkins pipeline and GitHub Actions, Zabbix labs |
| 5. Gain hands-on experience with varying DevOps applications and toolsets used within the enterprise. | 1, 6, 7, 10 | Systems Setup, Docker and OpenTofu labs, Security lab, AI pipeline lab, governance mapping lab |

Walk the table row by row and ask each student to name one artifact from their own repository that supports each outcome. Some students will find that their evidence for an outcome is thin. Name that as a finding. A student who can point to the artifact and the reason it proves the outcome has met the outcome. A student who cannot has a gap to record before the course closes.

The weeks that carry supporting work but no outcome of their own are worth naming too. Week 1 setup, the Week 6 Docker labs, the Week 8 deployment strategies and DORA lab, and the Discussions in weeks 2, 4, 6, and 8 all support the outcomes above without being assessed by one. Students often treat those weeks as separate subjects. The retrospective should show them as the foundation for the assessed items.

> **Teaching note:** Ask students which outcome they found easiest to demonstrate and which they found hardest. The answers tend to match the weeks where the course spent the most lab time. Expect Outcome 2 and Outcome 5 to appear on both lists, because they cover the most tools.

## Lecture Content: Careers in Delivery and Operations

This section describes four roles. Each is named by its work, not by a forecast. Titles and scope vary by employer. Nothing here predicts demand for any role.

**Platform engineering** builds the internal systems that application teams use to deliver software. The work often includes shared pipelines, templates for infrastructure, and self-service tools. Students from this course will recognize the pipeline and provisioning work. Platform engineers commonly need strong Git, CI, and infrastructure-as-code skills, plus the ability to explain a tool to people who did not build it.

**Site reliability engineering (SRE)** applies software engineering to operations. SRE teams often write service level objectives, track error budgets, and reduce toil through automation. The Week 9 monitoring work and the SLO vocabulary are direct preparation. The role is most often described by its reliability goals rather than by any single tool.

**DevSecOps** places security checks and controls inside the delivery pipeline. It draws on the secret scans, least-privilege work, image scanning, and governance evidence from this course. Practitioners usually need to explain a control to a developer and to an auditor, which is why the evidence idea runs through the whole course.

**AIOps** applies analytics and machine learning to operations data, such as grouping related alerts, finding unusual patterns in metrics, and suggesting a likely cause. The term is used loosely, and vendors define it differently. Students should treat it as a set of tasks to evaluate, not a finished discipline. The Week 7 AI pipeline lab is a small version of the evaluation habit the role requires.

> **Teaching note:** Students often ask which role will last. Answer that the course cannot predict that, and that all four roles depend on the same base: reading a system's behavior, controlling change, and recording evidence. Ask students to write one sentence on the role that fits their interests and one reason the base skills would still matter if that role changed.

> **Teaching note:** Do not quote salary or hiring figures in the session. If a student asks, point them to the employer postings and labor statistics that they check themselves, and say that the figures change.

## Lecture Content: What the Course Hands to the Follow-On Course

The follow-on course assumes that students arrive with a shared set of skills. It does not repeat the foundations this course teaches. Make the handoff explicit so students know what they are expected to bring and what they should review before the next course begins.

The technical prerequisites are these. Git: branches, pull requests and reviews, a clean .gitignore, and the idea that history keeps a removed secret. Docker basics: images, containers, port publishing, pinned tags, non-root containers, and the fact that membership in the docker group grants root-level control of the host. Jenkins basics: a Jenkinsfile, stages, a test stage that stops a failed build, and credentials kept out of the job. Ansible basics: an inventory, playbooks, modules that check state, and Vault for secrets.

The vocabulary prerequisites are these. Students should use the words secret, least privilege, gate, evidence, drift, SLI, SLO, and error budget without prompting. They should also name the six NIST CSF 2.0 functions and place a control in one of them. This vocabulary is what the follow-on course builds on when it moves from one pipeline to a project with several services.

> **Teaching note:** Ask students to rate their own confidence on each prerequisite from one to three. Students who rate a skill low should review the matching lab before the next course begins. The rating is for the student, not for a grade.

## Lecture Content: Closing Discussion, What Stays Human

Close with a discussion about the parts of DevOps practice that depend on people. Use the memo's AI section as the starting point, because students have already named the parts of delivery they would keep under human control. The question is broader than AI. It asks what a person must still own when the tools get better.

Good answers name a decision and the reason a person must make it. Examples include accepting a specific risk on behalf of the organization, approving a change that affects customers, deciding what a service should promise to its users, and deciding when an incident is over and what the review will change. The reason matters more than the list. A decision needs a person when someone has to be accountable for its result, when the context is not written down, or when the trade-off involves values that no tool can weigh for the organization.

Weak answers name a task rather than a decision. "Writing code" is a task. "Deciding that a feature is safe enough to release to field staff on company phones" is a decision. Push students from the task to the decision and ask for the accountability behind it.

## Classroom Exercises

**Exercise 1: Outcome walk-through with artifacts.** Ask each student to name one artifact per outcome from their repository and the reason it proves the outcome. Expected answer: a pipeline file, a Jenkins or Actions run log, a playbook, a plan output, a monitoring configuration, a scan report, an approval record, and a memo recommendation. Draw out the gaps. A student who cannot name an artifact for an outcome should write the gap down and say what would close it.

**Exercise 2: Match the work to the role.** Give pairs six short task descriptions drawn from the course, such as writing a reliability target, reviewing a scan report, building a shared pipeline template, and evaluating an AI-proposed change. Ask them to match each task to one of the four roles and to say where the match is uncertain. Expected answer: most tasks fit more than one role. Draw out that the overlap is normal, and that titles are a local choice rather than a fixed category.

**Exercise 3: What stays human.** Ask each student to write one decision from the course that they would keep under human control and one reason. Expected answer: a specific decision with an owner and an accountability reason, such as who accepts a risk or who approves a production change. Share three examples with the class and ask the group to test each one: is it a decision, does it name an owner, and does the reason hold if the tool becomes more capable?

## Lab Setup and Scaffolding

The closing sessions have no graded item of their own. The graded items that matter for the close are the governance mapping lab and the decision memo, which are covered in the other Week 10 notes. This page assumes those are complete or in progress.

Course evaluations may carry extra credit. If they do, describe the extra-credit rule and how the evaluation link is shared before the close.

Expected trouble spots and fixes. Students arrive without their repositories open; ask them to bring the repository link. Students treat the careers roles as predictions; restate that the roles are described by their work. Students want one right answer on what stays human; point them to the decision-and-reason test.

## Dependencies and Interactions

The retrospective depends on every earlier week, because each outcome draws on labs from several weeks. It depends on the governance and memo work in this week for outcomes 1 and 5, and on the AI pipeline lab for outcome 5. The handoff depends on the follow-on course's plan, which removes repeated foundations, and on the follow-on course's instructor agreeing the prerequisite list.

## Security Considerations

Closing a course is a point where students often delete things. Some delete their lab repositories, virtual machines, or saved secrets to free disk space. Remind them to remove any credentials, tokens, or keys from the lab machine before they wipe it, and to keep their repositories free of secrets. A secret left on a machine that is later reused is a real exposure.

Students who keep their repositories for the follow-on course should rerun the Week 3 secret scan at the close. The closing discussion is also a PLO3 touchpoint: a human-in-the-loop claim with no gate or permission limit behind it is not a control.

## Modern Context

Platform teams, reliability work, and built-in security now appear in many organizations, and AI-assisted tools are entering parts of the pipeline and operations tooling. What has not changed is the core work: reliable change, measured results, controlled access, and a record someone can check. Tools in this course will age. The habits will not.

## What's Current

- **Platform engineering:** Internal platforms and shared delivery paths are common in larger organizations. Titles and scope vary by employer.
- **Site reliability engineering:** SLOs, error budgets, and toil reduction are standard reliability vocabulary. Many teams apply them to user journeys rather than to single servers.
- **DevSecOps:** Security checks inside the delivery pipeline are widely adopted. The specific tools change, and the control and evidence idea is stable.
- **AIOps:** The term covers analytics and machine learning applied to operations data. Vendors define it differently, so students should evaluate claims rather than accept them.
- **Governance evidence:** NIST CSF 2.0 with the Govern function is the framework this course uses.

## Reference Links

- https://www.nist.gov/cyberframework (the six functions used across the course close)
- https://sre.google/ (reliability practice, SLOs, and error budgets)
- https://dora.dev/ (delivery measures from the Week 8 work)
- https://docs.docker.com/ (container basics for the follow-on course handoff)
- https://docs.ansible.com/ (playbook and Vault basics for the follow-on course handoff)
