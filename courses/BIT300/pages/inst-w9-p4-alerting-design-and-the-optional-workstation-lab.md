---
template: instructor
title: Instructor Notes - Week 9 | Page 4 - Alerting Design and the Optional Workstation Lab
week: Week 9 - Monitoring and SLOs
---

## Learning Objectives

- Write an alert that is actionable, owned, and tested, and state the response a person takes when it fires.
- Classify a list of alerts as needing action, needing review, or needing removal, and justify each classification.
- Distinguish a symptom a user experiences from a cause an engineer diagnoses, and choose the right one for a paging alert.
- Design three security alerts (repeated failed logins, an unexpected service, and a host that stops reporting) and state what each asks the responder to check.
- Explain what the optional Windows workstation lab teaches, and describe how it is offered without any grade penalty.

## Key Teaching Points

- A good alert is actionable: a person can do something specific when it fires. An alert with no action is a log entry or a dashboard panel.
- A good alert has an owner, a named role that receives it, decides whether it matters, and keeps it accurate.
- A good alert is tested. Students should see it fire in a controlled way, confirm the notice arrives, and confirm the recovery notice arrives too.
- Alert fatigue is the state in which responders stop reading alerts. It follows from alerts that fire often, repeat for a known condition, or never need action.
- A symptom is what a user experiences, such as a slow checkout. A cause is why it happened, such as a full disk. Paging alerts usually fire on symptoms, and cause data belongs on dashboards and in diagnosis.
- Some causes justify a page on their own when they will break the service soon. The rule is to decide deliberately which causes justify a page.
- Thresholds need a recovery condition or a required duration, so a value hovering near the threshold does not produce a stream of notices.
- Security alerts follow the same design rules: each needs an owner, a response, and a test.
- A host that stops reporting can be a failure or an intrusion. Investigate it before assuming it is harmless.
- The optional workstation lab is ungraded, is not a prerequisite for anything in the course, and must not be presented as one.

## Lecture Content: Designing Alerts That Need Action

Give students a test they can apply to any alert: when this fires, what does a person do in the next fifteen minutes? If the answer is nothing, the alert is not ready. If the answer is look at the dashboard, the alert should be a dashboard panel. If the answer is a specific step, such as checking the database connection count and restarting the service after a documented check, the alert is actionable.

Ownership comes next. An alert with no owner is a message everyone sees and nobody answers. Ask students to write the owner into the alert description as a role, not a personal name, so the alert survives a change of staff.

Testing closes the loop. A new alert should be triggered in a controlled way, such as stopping a test service or temporarily lowering a threshold. Then check whether the notice arrived, named the host and the condition, that the recovery notice arrived, and that the responder knew the next step.

> **Teaching note:** Students often treat a fired alert as proof the design works. A fired alert proves only that the condition was true. Ask what they would change if the alert woke someone at three in the morning for a condition that cleared by itself. That leads to thresholds and recovery.

## Lecture Content: Alert Fatigue and How It Builds

Alert fatigue builds slowly. A threshold set too low fires for a short spike, then again the next day for the same spike. The responder learns to acknowledge without reading, and a real condition later gets the same treatment, even though every alert was technically correct.

Common causes are thresholds set without a baseline, no recovery condition, and duplicate alerts across layers. Set thresholds from the measured normal range, add a recovery condition or duration, group related alerts, and route low-urgency conditions to a ticket.

Set a review rule. An alert that fires repeatedly without action is retuned or removed. The rule matters more than any particular number.

> **Teaching note:** Ask students to count the notices they received in one day and mark which ones they acted on. The exercise is a short version of alert fatigue, and students usually recognize the pattern without help.

## Lecture Content: Problems, Symptoms, and Causes

A symptom is an effect a user or the business can feel, such as a slow sign-in, a failed checkout, or an error page. A cause is a condition inside the system that produces the symptom, such as a full disk, an exhausted connection pool, or a stopped service. One cause can produce several symptoms, and one symptom can have several causes.

Paging alerts are usually best built on symptoms. A symptom alert says the service is failing, which is the reason to wake someone. Cause data helps the responder find the fault once they are looking, and it belongs on dashboards where several causes can be compared quickly. This keeps the alert count low, because one symptom covers many causes.

Teach the exception. Some causes become symptoms soon, and waiting for the symptom may be too late. A disk that will fill within the hour justifies a cause-level page. For each cause alert, students should decide whether it is a page, a ticket, or a dashboard panel, and say why.

> **Teaching note:** Students often build an alert on a host metric because it is available, then call it a service alert. Ask them to restate the alert the way a user would describe the failure. If they cannot, the alert is probably a cause alert.

## Lecture Content: Security Alerts Under PLO3

Security monitoring uses the same telemetry and the same design rules. Three alerts fit this course and show the range.

The first is repeated failed logins. A useful form counts failures from one source or against one account within a window. The responder checks whether the source is expected, whether the account is locked, and whether a successful login followed. The alert names the account and the source, never the password that was tried. The threshold must be tuned from the normal count, or it fires constantly.

The second is an unexpected service. A useful form detects a listening service that was not present in the last known good state, such as a new network listener on a host where the course expects none. The responder checks what started the service, under which account, and whether the change was approved. A student's experiment and an attacker's foothold look the same at first, so the response is the same: find out before deciding.

The third is a host that stops reporting. A useful form uses the no-data condition in the monitoring tool, so an absence of values triggers an alert. The responder checks power, the network path, the agent, and whether someone disabled the agent. Students tend to miss the last possibility. A silent host should be investigated, not assumed harmless.

Each of these falls under PLO3, and each needs an owner, an action, and a test like any other alert.

> **Teaching note:** Ask which of the three alerts would be the noisiest in a real environment. Expected answer: failed logins, because password mistakes and automated probes are common. Draw out that a noisy security alert can hide a real attack, so tuning it is a security decision, not a convenience.

## Classroom Exercises

**Exercise 1: Action, review, or remove.** Give six made-up alerts: a web error count above a threshold with a named owner and a next step; a nightly backup that runs long; a CPU spike above 90 percent lasting two seconds; a disk at 80 percent that will fill in a month; a host that stops reporting; and a successful sign-in. Ask students to classify each and justify it. Expected answer: the web error alert is action, the backup alert is review, the two-second spike is retune or remove, the disk with a month left is a ticket, the silent host is action, and the successful sign-in is not an alert. Draw out that the test is the response, not the number.

**Exercise 2: Symptom or cause.** Write three alerts on the board: host memory above a threshold, checkout error rate above a threshold, and database connection count near its limit. Ask which is a symptom, which is a cause, and which should page. Expected answer: the checkout error rate is the symptom and should page. Memory is a cause for a dashboard. The connection count can justify a page if it is near a hard limit that will break the service. Draw out that the decision should be explicit for each cause.

**Exercise 3: Respond to a silent host.** Ask a small group to write the first three steps when a host stops reporting, naming the owner as a role. Expected answer: confirm the host's state through a second path, check the network path and the agent, and check for a recent change to the agent or its account before assuming a cause.

## Lab Setup and Scaffolding

The workstation lab is optional. It is the Zabbix Workstation Monitoring lab. It is ungraded and is not a prerequisite for any graded item. No student needs it to progress through the course.

What the optional lab teaches: installing a monitoring agent on a Windows machine, applying a template the monitoring tool supplies for that operating system, and building a custom graph from a metric the template collects. It shows that monitoring applies to endpoints as well as servers, and it gives a Windows view the Linux work lacks. The skill is useful for students who will support user machines.

Why it is optional: installing an agent on a personal laptop puts monitoring software on a device the course does not manage. Laptops sleep and leave the network, school network rules can block the required ports, and Windows configurations differ from machine to machine. A student who cannot finish on a personal laptop should not lose any standing for a problem outside the course's control. The lab also collects host data from a personal machine, which needs a clear statement of what is collected and who can see it.

How to offer it without a grade penalty: state on the first line of the lab that it is optional, is not graded, and does not affect any grade. Keep it out of the gradebook total, and collect no deliverable for a grade. If the instructor wants a record of who tried it, use an ungraded reply the course does not total. Offer it in class as a way to extend the skill, and say plainly that declining has no effect. Use the gradebook setting for optional items so the item does not show a zero.

Offer a no-personal-device path, such as a course-provided virtual machine or a read-through with discussion. The lab should never require personal hardware.

## Dependencies and Interactions

Alert design depends on the core Zabbix work. Triggers and items are the mechanism, and the design rules decide which triggers should notify a person. A trigger with no notice route, no responder, and no test is not yet an alert.

Alert design also depends on the SLO work earlier this week. A symptom alert is the operational form of a service-level measure. An alert that fires when the error budget burns quickly turns the SLO into action, while a single host threshold does not reflect the service's target.

Security alerts depend on the logs and access controls covered in earlier security work. A failed-login alert is only as useful as the login records behind it. A no-data alert depends on the agent and the network path.

## Security Considerations

An alert that reveals a secret is a leak. A failed-login alert must not include the password that was tried, and an unexpected-service alert must not include a token or connection string from the service's command line.

Alert channels are an attack surface. Send alerts only to channels the owner controls, and never place a credential in a notification body or a webhook address.

The workstation lab installs software on a machine. Install the agent only from the vendor's official source, verify the package before installing, and limit the agent's listening settings to the monitoring server. A Windows agent that listens on every address is a risk on a shared network.

Muting a security alert removes a control, so any muted security alert needs a named owner, an end date, and a reason.

Mistakes that weaken security in this topic: sending credentials in alert text, placing alerts in an unowned channel, muting security alerts with no review date, installing an agent from an unverified source, and assuming a silent host is harmless. PLO3 applies to each.

## Modern Context

The principles of action, ownership, and testing have not changed. Many organizations route alerts through incident management tools for paging and escalation, and students should learn the rules before the tool.

Endpoint management now often runs through device management tools rather than monitoring agents alone. The agent lab teaches the monitoring idea, not current endpoint practice.

## What's Current

- **Alert review practices:** Regular review of alert volume, and removal of alerts nobody acts on, is a common operations habit.
- **No-data conditions:** Alerting on the absence of data is standard in monitoring tools. Names and behavior differ by product.
- **Alert channel security:** Keeping credentials out of notification text and limiting channel access are common current guidance.

## Reference Links

- https://www.zabbix.com/documentation/ (triggers, notifications, and agent settings for the installed version)
- https://sre.google/ (symptom-based alerting and alert design in reliability practice)
- https://www.nist.gov/cyberframework (the detect and respond outcomes that security alerts support)
- https://learn.microsoft.com/ (Windows agent and endpoint documentation for the optional workstation lab)
