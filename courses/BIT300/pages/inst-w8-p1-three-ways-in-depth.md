---
template: instructor
title: Instructor Notes - Week 8 | Page 1 - The Three Ways in Depth
week: Week 8 - Three Ways in Depth
---

## Learning Objectives

- Explain the First Way (flow) in terms of value streams, work in progress limits, batch size, and constraints, and apply each idea to a process the student has worked through.
- Explain the Second Way (feedback) in terms of telemetry, logging levels, and fast correction.
- Explain the Third Way (continual learning) in terms of just culture, experimentation, and blameless post-mortems.
- Name one practice from earlier in the course that serves each of the three ways, and name what it does not cover.
- Connect the Three Ways to the Discussion 4 question about when a repeatable process is worth the lost flexibility.

## Key Teaching Points

- The Three Ways sort practices by purpose. The First Way is how fast work moves, the Second Way is how quickly problems return to the people who can fix them, and the Third Way is how the team improves over time.
- The First Way starts with the value stream, every step from an idea to a running service, including the waiting between steps. Most elapsed time in a value stream is waiting, not work.
- Work in progress limits cap the number of open items. Fewer open items means less context switching and shorter queues.
- Small batches move faster through a pipeline and fail in smaller pieces. A large batch hides its risk until release, when it is hardest to diagnose.
- A constraint limits the whole value stream. Speeding up a step that is not the constraint does not change the rate of the system.
- The Second Way depends on telemetry, the automatic collection of measurements from running systems. Logs, metrics, and error reports are the forms students will meet most often.
- Logging levels are a shared vocabulary for severity. They work only when the team agrees what each level means.
- Fast correction is a property of the whole system. A team that detects a bad change quickly but needs a week to roll it back has only half of the Second Way.
- The Third Way treats learning as routine. Experiments, practice, and documented failures all feed it.
- Just culture separates whether a person made an error from whether the person should be punished for it. Blameless post-mortems write that separation into a procedure.

## Lecture Content: The First Way - Flow

Flow means work moves from an idea to a working service without stopping, piling up, or returning for rework. The Handbook treats the whole path as one system. Ask students to name every step between a commit and a customer's use of the change. Usually the list includes review, testing, packaging, approval, deployment, and a manual check. Then ask how long each step waits before someone picks it up. The waiting is often the largest number on the list.

A value stream map records those steps and their times. The useful measure is the ratio of work time to total elapsed time. A stream where the work takes an hour and the item waits three days has a flow problem, and faster typing does not fix it.

Work in progress limits are the most direct improvement. A board with no limit lets every item start at once, so nothing finishes. A limit forces the team to finish something before starting something new. Students usually resist this because a limit makes the board look idle. The response is to measure how long items take from start to finish before and after a limit is set. The in-class Kanban activity is built around that measurement.

Batch size is the companion idea. Ten changes shipped together take longer to test, review, and diagnose than the same ten shipped one at a time. Small batches are practical only when the pipeline is automated, because manual gates make each release expensive.

Constraints tie the First Way together. The Theory of Constraints describes a cycle: find the constraint, get the most from it, make the rest of the system serve it, add capacity if needed, and then find the next constraint. The constraint is a property of the system. The fix is usually in how work is routed to it, not in blaming the person who holds it.

> **Teaching note:** Students often equate flow with speed. Speed is how fast one item moves. Flow is how many items leave the system with the least rework. Ask which one a manager should measure when asked to ship more.

## Lecture Content: The Second Way - Feedback

Feedback means information about the result of a change returns to the people who made it while the change is still fresh. The First Way moves work forward. The Second Way sends signals backward. A team that learns of a broken deployment from a customer complaint has a gap of hours or days. A team whose pipeline stops on a failed test has a gap of minutes.

Telemetry is the instrument panel: request counts, error rates, response times, resource use, and the messages applications write as they run. Telemetry has no value until someone reads it, so every signal should lead to a decision. A metric nobody acts on is noise.

Logging levels are a common scale for severity, running from debug messages used during development, through informational messages and warnings, to errors and a fatal level for failures that stop the program. Tool names differ. What matters is an agreement about what each level means and which level pages a person. Without that agreement, every error becomes a warning and nobody reads the logs.

Compare two log messages from the same failure: one that says only that something failed, and one that names the component, the input, the time, and the action attempted. The second shortens diagnosis, and it does so without exposing data it should not contain.

Fast correction is the response side. Detection is useful only if the team can act. The two common responses are a rollback to a known-good version and a forward fix that ships quickly. The deployment strategies in this week's notes limit a release to a small share of users or switch it back in one step. The principle is the same: a bad change should cost little to undo.

> **Teaching note:** Monitoring is not the same as feedback. Monitoring produces the signal. Feedback exists only when the signal reaches a person who can change the system and has a reason to act.

## Lecture Content: The Third Way - Continual Learning

The Third Way is about the team's capacity to improve. It has two parts: a culture that lets people report problems and try changes without fear of punishment, and routines that turn each incident and experiment into a lesson the whole team can use.

Just culture separates two questions. The first is whether the system allowed the error and whether its design can improve. The second is whether a person acted recklessly, taking a risk a reasonable person would not take. Most errors in a well-run team are the first kind. A team that punishes ordinary mistakes teaches people to hide them, and hidden mistakes return.

A blameless post-mortem is the routine. It is held after an incident, describes the sequence of events, identifies the conditions that let the incident happen, and produces actions with owners. Blameless does not mean nobody made a decision. It means the review asks why the decision made sense at the time.

Experimentation is the other half. Teams that practice recovery make it routine. The Handbook describes a well-known tool that randomly stops production servers to test whether the service survives. Students do not need to run such a tool. They need the idea: failure is tested on purpose, in a controlled way, so the response is practiced before a real incident.

Local learning spreads through documentation, shared post-mortems, and review. A lesson held by one person on one team is wasted.

## Classroom Exercises

**Exercise 1: Map a value stream from a process the students know.** Students draw the steps between a starting point and a finished result, such as submitting a homework file, and mark where each step waits. Expected answer: the waits are longer than the work, and the longest wait is usually a handoff to a person or a queue with no limit. Draw out that the constraint is the step where the queue grows.

**Exercise 2: Compare two log messages from the same failure.** Show one vague message and one specific message about a failed database connection in a fictional application. Ask which one a new team member could act on at 2 a.m. Expected answer: the specific message names the component and the attempted action and includes no password or connection string. Draw out that the same specificity makes a log safe to share.

**Exercise 3: Connect the Three Ways to Discussion 4.** Read the Discussion 4 prompt aloud: "The team in the final chapters replaces an improvised deployment with one repeatable procedure. That repeatability reduces errors, but it also removes flexibility. Who should decide when a repeatable process is worth the lost flexibility? Name that decision-maker, and the evidence you would want them to have." Ask which of the Three Ways the question belongs to. Expected answer: the First Way (repeatable steps reduce handoffs and batch risk), the Second Way (the evidence is feedback data), and the Third Way (the decision should be revisited as evidence changes). Draw out that a strong answer names a decision-maker and the measures that person should read.

## Lab Setup and Scaffolding

This page introduces material for the week's graded work. The Three Ways quiz covers these topics, and the Deployment strategies and DORA lab depends on the Second Way and First Way ideas. The in-class Kanban activity applies the First Way ideas directly.

Prerequisites from earlier weeks: students should be able to describe a pipeline from commit to deployed artifact, read a Git history, and identify a failed stage in a CI run. The earlier pipeline work provides the examples.

Expected trouble spots:

- Students treat the Three Ways as three checklists. Ask each team to say which way a practice serves and name one it does not.
- Students read a work in progress limit as a rule that nobody can start work. Explain that a limit caps open items, not who may begin.
- Students describe the First Way in terms of speed only. Ask them to name the waiting time in their own example.

## Dependencies and Interactions

The First Way depends on the automated pipeline and on small, frequent commits from version control. The Second Way depends on the logs that the deployed applications produce and on the monitoring work later in the course. The Third Way depends on the people and the written process around the tools, which tools cannot supply.

The Three Ways also feed the final week's decision memo. A recommendation about a delivery model must name the measures used to judge it, and those measures draw on flow, feedback speed, and the team's learning routines.

Security depends on all three. A fast pipeline without review gates moves a bad change faster. Feedback without access control leaks data to anyone who reads the logs. A learning culture without a safe way to report a security incident discourages reports.

## Security Considerations

The main risk is that flow and feedback are optimized without controls. A pipeline that skips approval to shorten lead time has moved risk from the schedule to production. Make students name the control each speed-up removes and whether a replacement exists.

Logs carry secrets when developers are careless. The Second Way asks for detailed messages, and detail is the easiest way to leak a token or a personal record into a log that many people can read. The course rule is that a log names what failed, not the value that caused the failure. Logs with customer data also need retention limits.

Blameless review does not mean unaccountable. A post-mortem that removes all responsibility can hide a control failure, such as a bypassed approval. The review should state which control was missing or ignored and what will change. This ties to PLO3.

Mistakes that weaken security here: treating rollback as the fix for a security incident without preserving evidence; putting incident details in a document open to the whole company; and treating a reported vulnerability as a personal failing, which discourages the next report.

## Modern Context

The Three Ways are a stable framework. The DevOps Handbook presents them, and the DORA research that followed uses the same logic to measure delivery performance. The practices that serve them have changed. Continuous integration and automated testing are common, and container packaging and hosted pipelines have made small batches far cheaper than they were a decade ago.

What has not changed is the underlying point. A team can automate every step and still have a long value stream if approvals and handoffs hold work in queues. A team can collect every metric and still not act on it. A team can run blameless post-mortems and then fail to assign the actions they produce.

The Second Way is now often described as observability, which covers metrics, logs, and traces together. The idea is the same as telemetry plus feedback, with more tools. Students will see both terms and should know they overlap.

## What's Current

- **Flow measurement:** Delivery measures from the DORA research are a common way teams report flow. The metric set has changed across reports, so check the current report before teaching the list as final.
- **Observability:** Metrics, logs, and traces are taught together, and the tools are widely available.
- **Blameless post-mortems:** Common in large software organizations, with published templates that are easy to adapt.
- **Progressive delivery:** Canary releases, feature flags, and dark launches are standard features of hosted platforms.
- **Just culture:** The framework comes from safety work in aviation and healthcare. Its distinction between honest error and reckless behavior is stable.

## Reference Links

- https://www.jenkins.io/doc/ (pipeline and build feedback)
- https://docs.docker.com/ (container logs and rollout basics)
- https://dora.dev/ (current DORA research and metric definitions)
- https://www.nist.gov/cyberframework (governance and response vocabulary used in the final week)
