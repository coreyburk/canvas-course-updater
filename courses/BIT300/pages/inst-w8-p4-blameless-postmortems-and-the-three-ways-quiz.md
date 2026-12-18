---
template: instructor
title: Instructor Notes - Week 8 | Page 4 - Blameless Post-Mortems and Preparing for the Three Ways Quiz
week: Week 8 - Three Ways in Depth
---

## Learning Objectives

- Run a blameless post-mortem for a fictional outage with students in defined roles, keeping the discussion on system conditions rather than individual fault.
- Distinguish a blame statement from a learning statement, and rewrite a blame statement as a learning statement that names a system condition.
- Explain what each section of the post-mortem template must contain, since students will write their own reviews from it.
- Explain how a post-mortem connects the Third Way to the First and Second Ways within one incident.
- Name the topics the Three Ways quiz covers and the course work each topic draws on.

## Key Teaching Points

- A blameless post-mortem asks why an action made sense to the person who took it at the time. It does not ask who should be punished.
- A blame statement names a person as the cause. A learning statement names a condition in the system that allowed the failure.
- Build the timeline first, from logs, alerts, and messages, before anyone proposes a cause.
- Contributing factors are conditions, such as an unclear alert, a missing approval, a configuration default, a slow rollback path, or an out-of-date runbook.
- Every action item needs an owner and a status. An item with no owner does not get done.
- A post-mortem is shared widely so other teams can learn from it.
- The Three Ways quiz covers topics from this week and earlier delivery work. It does not test chapter numbers.
- The quiz asks students to apply each topic to a scenario, not only to recall a definition.
- Attendance quizzes run once per class session, and the instructor publishes the sessions each week. They draw on the same topics as the lectures and are a check, not a study list.
- The post-mortem and the quiz rely on one habit: separate what happened from why the system allowed it.

## Lecture Content: Running a Blameless Post-Mortem

A post-mortem is a structured review of an incident. Its purpose is to learn what the system needs so the next incident is smaller or does not happen. Blameless describes the method of the review, not whether a decision was good. A blameless review still asks hard questions, but of the conditions around the decision rather than of the person who made it.

The exercise uses a fictional outage. A regional ticket-booking website returns errors on about a third of booking requests for roughly forty minutes after a routine configuration change. The change was reviewed and approved. The alert that should have caught the error went to a shared channel where it was one of many. A support team reported the errors, and the on-call responder rolled back the configuration. Write the scenario on the board and keep it fictional. Do not use a real company or service name.

Assign roles. The incident lead chairs the review and keeps it on the timeline. The on-call responder describes what they saw and did. The service owner describes what the change was meant to affect. A support representative describes what customers reported and when. An observer keeps notes on the board. Other students may ask questions but do not propose a cause until the timeline is agreed.

Walk the timeline first. Ask each role for facts with times, not conclusions. Write each fact with its time and source, such as an alert, a log line, or a message. Students who propose causes early will bend the timeline to fit them, and the timeline is the evidence.

Then identify contributing factors. Ask why the alert was not seen sooner, why the approval did not catch the error, and why the rollback took as long as it did. Each answer should name a condition: an alert routed to a shared channel, a review that did not show the configuration's effect on the booking path, or a rollback procedure that was not written down. If a student names a person, ask what in the system made the mistake easy.

Finish with action items. Each needs an owner, a status, and a measurable outcome, such as a routed alert, a documented rollback step, or a new check in the review. Students should say how they would know the action worked.

> **Teaching note:** The most common slip is "the responder should have checked the logs." It sounds like a learning statement but names a person as the failure point. Rewrite it as "the rollback procedure did not say which logs to check first." Make that rewrite each time it happens.

## Lecture Content: What Separates Blame from Learning

Blame and learning differ in what they produce. A blame statement ends the conversation, because the named person is responsible and the review can stop. A learning statement opens the conversation, because it names a condition someone can change. A team that writes blame statements gets fewer reports, because people learn that candor is punished.

The Third Way's just culture idea gives students a test. Ask whether the person acted recklessly, knowingly taking a risk a reasonable person would not take, or made an honest error in a system that made the error likely. Most errors in a well-run team are the second kind. The review should change the system for those. Recklessness is handled separately through the team's normal management process.

Students will meet the opposite failure too. A post-mortem that removes all responsibility is also a failure. If an approval was bypassed, the review must say so and name the missing control. Blameless does not mean a control failure goes unexamined.

The Phoenix Project shows both sides. Its characters often treat failures as personal, and students can track how the team's talk about failures changes over the later chapters. Ask them to point to a moment when a discussion moved from who to what, and to describe what changed. Students should paraphrase, not quote.

## Lecture Content: The Post-Mortem Template Students Will See

Students will receive this template for their own post-mortem work. Each section has a content rule.

**Summary.** Two or three sentences on what happened, the service affected, and when service returned. No causes in the summary.

**Impact.** Who or what was affected, how many, for how long, and the cost in service terms. Use measured facts, not estimates presented as facts.

**Timeline.** Every event with a time and a source, covering detection, response, and restoration. Built before any cause is proposed.

**Detection.** How the team learned of the failure and how long after it began. Name the alert or report that first showed it.

**Contributing factors.** Conditions in the system, process, or tools that allowed the failure or slowed recovery. Each names a condition, not a person.

**What went well.** Actions that limited impact or sped recovery. Teams often skip this section, and it protects good practice.

**What went poorly.** Gaps in process, tools, or the information responders had.

**Action items.** Each has an owner, a status, a measurable outcome, and a link to the factor it addresses.

**Shared with.** The teams that should read the review. A post-mortem that is not shared is not finished.

> **Teaching note:** Ask which section students would most likely leave blank. Most say contributing factors, because it is hardest to write without naming a person. Use that answer to discuss the habit the template is meant to build.

## Lecture Content: What the Three Ways Quiz Covers

The Three Ways quiz is a single assessment. The topics below describe the quiz. Do not share questions or answers in the instructor notes or in any student-facing page.

The First Way topics are value streams and waiting time, work in progress limits, batch size, constraints and the cycle for managing them, and how visible work affects flow.

The Second Way topics are telemetry, feedback from production to the people who change the system, logging levels and their purpose, and fast correction through rollback and forward fixes.

The deployment topics are blue-green deployment, canary releases, feature flags, and dark launches, with the tradeoff and the rollback path for each. The DORA topics are the four measures, the definitions a team must state before counting, and why the measures describe a system rather than individuals.

The Third Way topics are just culture and its distinction between honest error and reckless behavior, the purpose and structure of a blameless post-mortem, experimentation and deliberate failure practice, and how local learning becomes a team improvement.

Students who worked the Kanban activity, the blue-green lab, and the post-mortem role-play have already practiced these topics. Students who only memorize definitions will struggle with questions that ask them to apply a definition to a scenario.

> **Teaching note:** Students will ask for a study guide with answers. Point them to the lectures, the lab, and the role-play. The quiz checks that they can apply the ideas, and a list of answers would not show that.

## Preparing for the Quiz and Discussion 4

Set the quiz window and settings in the course LMS, and have the instructor review the quiz before it is released to students.

Discussion 4 covers Chapters 30-35 of The Phoenix Project. The initial post is due midweek and the replies are due at the end of the week. Its prompt is: "The team in the final chapters replaces an improvised deployment with one repeatable procedure. That repeatability reduces errors, but it also removes flexibility. Who should decide when a repeatable process is worth the lost flexibility? Name that decision-maker, and the evidence you would want them to have."

Students who ran the deployment and DORA lab can answer with real evidence. Point them to the lab's data as a source of ideas, but do not require lab detail in the post. The discussion is graded on the reasoning in the post and on the replies.

A post that says only "the manager" without naming what the manager should examine is the weakest answer.

## Lab Setup and Scaffolding

Prerequisites: the Three Ways lectures, the deployment strategies page, the Kanban activity, and the blue-green lab. The post-mortem role-play needs no software and can run from the board and a shared document that does not require an account.

Materials: the fictional scenario on the board, a one-paragraph role card for each role, a timeline sheet, and the template on a shared screen. Keep any shared document private to the class and remove it after the session.

Expected trouble spots and fixes:

- Students propose a cause before the timeline is built. Hold causes until the timeline is agreed, and say so at the start.
- A student names a colleague in the scenario. Point out the characters are fictional roles and rewrite the statement as a condition.
- The class drifts into debating the fictional company's management. Bring it back to the system: which condition would have prevented the failure, and who can change it.
- Students ask for quiz answers. Point them to the topics and lectures.

The Three Ways quiz, the Deployment strategies and DORA lab, and Discussion 4 are graded this week. The post-mortem role-play is an in-class activity that is not graded.

## Dependencies and Interactions

The post-mortem depends on the Second Way: the timeline is built from alerts, logs, and messages. A team with no logs cannot build a timeline, and the review becomes a debate about memory.

Action items feed the change process. An action that adds a pipeline check is itself a change that must pass review. This links the Third Way to the First Way through the normal delivery path.

Security interacts with the review. An incident may involve a leaked secret or an unauthorized change. The review must name the control that failed, and any rotation or access change must be recorded as an action item with an owner.

## Security Considerations

A post-mortem is read by many people, so it must not contain secrets, personal data, or live hostnames. Use placeholders for real system details and remove them from anything shared outside the team. A post-mortem containing a live token has created a second incident.

Blameless review must not hide a security failure. If an approval was bypassed, the review must say so, name the control, and assign an action. A review that says a change was made without approval but never explains why the approval path allowed it leaves the control broken.

Preserve incident evidence. Logs, alerts, and messages used in the timeline should be kept under the team's retention rules before they rotate out. A rollback can erase evidence if the team does not capture it first.

Mistakes that weaken security and learning here: writing the timeline from memory, which changes the facts; sharing a post-mortem with people who do not need it, which exposes system details; and treating a rollback as the end of an incident without checking whether the change that caused it was reviewed.

This topic supports PLO3 through the controls named in the review and PLO1 through the delivery model analysis.

## Modern Context

Blameless post-mortems are now common in large software organizations, and several companies publish their templates. The practice spread through the software industry and is standard in many teams, so students will likely meet a template in their first job.

What has changed is the scale of incidents. Systems depend on other services, and an incident may involve several teams and vendors. The post-mortem must name shared dependencies and the teams responsible for them.

What has not changed is the core question: what in the system allowed this, and what will we change. The template is a tool for answering it. A team that fills in the template without asking the question has produced a document, not a review.

## What's Current

- **Blameless post-mortems:** Standard in many software organizations, with published templates from several companies that teams adapt to their own tools.
- **Just culture:** The framework comes from safety work in aviation and healthcare. Its distinction between honest error and reckless behavior is stable and widely used in software reviews.
- **Incident review tooling:** Many platforms generate timelines from alerts and messages. Verify automated timelines against the facts before using them.
- **Shared dependencies in reviews:** Reviews increasingly name the external and internal services an incident touched, because most incidents now cross service boundaries.

## Reference Links

- https://www.nist.gov/cyberframework (incident response and recovery functions used in the review)
- https://www.zabbix.com/documentation/ (alert and event history used to build timelines)
- https://dora.dev/ (delivery measures that connect the review to the metrics)
- https://www.jenkins.io/doc/ (pipeline history used as evidence in action items)
