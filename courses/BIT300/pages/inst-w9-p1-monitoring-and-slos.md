---
template: instructor
title: Instructor Notes - Week 9 | Page 1 - Monitoring, Telemetry, and Service Level Objectives
week: Week 9 - Monitoring and SLOs
---

## Learning Objectives

- Explain telemetry as the Second Way in practice, and trace one measurement from collection to a human action.
- Sort a list of measurements into infrastructure, application, service, and business categories, and justify each placement.
- Define an SLI, an SLO, and an error budget, and calculate the remaining budget for a made-up service.
- Explain why alert noise is a failure mode, and name two ways to reduce alert volume without losing coverage.
- Distinguish monitoring, which answers questions someone thought of in advance, from observability, which supports new questions after an unexpected failure.

## Key Teaching Points

- Telemetry is the automatic collection of measurements from running systems. The Second Way depends on it: a team cannot shorten the feedback loop from production back to development without a measurement that reaches someone in time to act.
- A measurement moves through five stages: collection, storage, evaluation against a condition, notification, and a human action. A measurement that stops at any stage is a graph, a log, or noise.
- Monitor in four layers: infrastructure (CPU, memory, disk, network), application (response time, error rate, throughput), service (availability as a user experiences it), and business (completed orders, payments, sign-ups).
- A single host metric rarely tells anyone whether the service works. A disk at 95 percent full matters most when a user-facing function starts to fail.
- An SLI is a measured value for one aspect of service quality. An SLO is the target the SLI must meet over a stated window. The error budget is the allowed shortfall: 100 percent minus the SLO.
- The error budget is a decision tool. While budget remains, the team can accept risk such as a release. When the budget is spent, planned work shifts toward reliability until the budget recovers.
- Choose SLIs from what users experience. An SLO written on CPU load describes the host, not the service.
- Alert noise is a failure mode. An alert that never needs action teaches responders to ignore alerts, and a real incident then gets the same treatment as the noise.
- Security uses the same telemetry. Failed logins, unexpected services, and a host that stops reporting are signals the course treats under PLO3.

## Lecture Content: Telemetry as the Second Way in Practice

The Second Way asks that problems return to the people who can fix them while the fix is still cheap. Telemetry is the mechanism. In this course, telemetry means measurements collected automatically from running systems. Three forms matter: metrics (numbers sampled over time, such as CPU load), checks (a test that asks whether something responded and how quickly), and logs (records of events). Zabbix, the tool for this week, collects mostly metrics and checks.

Walk students through the five stages with one example. A sensor collects CPU load. The value is stored with a timestamp. A trigger compares it to a condition, such as sustained load above a threshold. The condition changes state, and a notification goes to a person. The person checks the host and decides on an action. Each stage can fail. A value that is stored but never evaluated is a graph nobody reads. A condition that notifies nobody is a dashboard.

> **Teaching note:** Students often describe monitoring as a tool they install. Ask them to name the owner of each signal and the action that signal should trigger. A signal with no owner and no action is decoration.

## Lecture Content: What to Monitor

Teach the four layers as a checklist that students can apply to any system. Infrastructure measures describe the machine. They are cheap to collect, which is why default templates are full of them. Application measures describe the software. Service measures describe what the user gets, ideally measured from outside the system. Business measures describe outcomes. A business measure often falls first when something a customer can feel has broken, even while every host metric looks normal.

Use a three-tier web application as the example: a load balancer, two web servers, and a database. Ask which layer would show that customers cannot check out. The answer is the service or business layer. The infrastructure layer may show a healthy CPU on every host while checkout requests fail because a database connection pool is exhausted.

> **Teaching note:** The most common mistake is to measure what is easy, which is the infrastructure layer, and then stop. Students who build only host graphs will report that everything is green during an outage.

## Lecture Content: SLIs, SLOs, and Error Budgets

An SLI, or service level indicator, is a measurement of one aspect of service quality. An SLO, or service level objective, is the target for that indicator over a stated window. The error budget is what the SLO allows to go wrong. An SLO of 99.5 percent leaves an error budget of 0.5 percent of the measured events.

Use a made-up service so the arithmetic is clear. Suppose a fictional course portal has this SLI: the share of requests that return a successful response within 500 milliseconds, measured at the load balancer. A slow response counts as bad, exactly like a failed one. The SLO is 99.5 percent over 30 days.

Suppose the portal handles 2,000,000 requests in the window. The budget allows 10,000 bad requests (0.5 percent of 2,000,000). Halfway through, the team has counted 6,500 bad requests. That is 65 percent of the budget spent, with 3,500 requests of budget left. If the bad-request rate continues, the budget runs out before the window ends, and the team should slow risky changes. As a time version for an availability-only SLO, 30 days is 43,200 minutes, and 0.5 percent of that is 216 minutes. One full outage of that length uses the month's whole budget.

> **Teaching note:** The numbers are invented for teaching. Do not present 99.5 percent as an industry standard. Teams choose the target from user need and cost. A 100 percent SLO is not a target, because it leaves no budget for change.

Stress the decision the budget supports. A team with budget left can ship a risky change and accept some failure. A team with budget spent should stop, fix the cause, and treat reliability work as the planned work for the period. Students often treat the SLO as a score the team must never miss. The better reading is that it is a limit on the risk the team agreed to carry.

## Lecture Content: Alert Noise as a Failure Mode

An alert is a notification that a condition has become true. Alert noise is the set of alerts that do not lead to action. It is a failure mode because it damages the feedback loop the Second Way depends on. Responders learn to acknowledge alerts without reading them. When a real incident arrives in the same channel, it gets the same attention as the noise.

Noise also has a security side. An attacker who causes many harmless alerts can hide one meaningful alert among them. A team that mutes alerts to quiet the channel may mute the one that mattered. The fix is not to alert less in general. The fix is to alert on conditions that need a person to act, and to review every alert that fires without an action. Designing alerts is covered in the alerting work later this week.

> **Teaching note:** Ask students to count the notices their phone, email, and cloud accounts send in one day, and to mark how many they acted on. It is a short, personal version of alert fatigue.

## Lecture Content: Prometheus and Grafana as the Cloud-Native Equivalent

Prometheus and Grafana are the common cloud-native pairing for the ideas taught with Zabbix this week. Prometheus collects metrics by scraping HTTP endpoints that applications expose, and it stores them as labeled time series. Grafana draws dashboards from Prometheus and other sources. Together they cover collection, evaluation, graphing, and alerting, using a pull model where the collector reaches out to each target instead of the agent model Zabbix uses for most hosts. Both are taught in the follow-on course. In this course, students only need to name them and recognize that an SLI, an SLO, and an error budget apply to either tool.

## Classroom Exercises

**Exercise 1: Ask the two opening questions.** Ask "How do you know your system is healthy right now?" and "Would you rather find out about a problem from your monitoring system or from an angry customer?" Expected answer for the first: most students describe a manual check, such as opening a page or looking at a process list. Draw out that a manual check is a measurement only when someone remembers to take it. For the second, nearly every student prefers monitoring. Ask what must be true for monitoring to catch the problem first. The answer is that a service or business measure must exist and have an owner.

**Exercise 2: Metrics whiteboard across four layers.** Draw a web application with a load balancer, two web servers, and one database. Ask students to place at least one measure in each category. Expected answer: each layer has a measure the others miss, and the business measure is the one that matches the complaint a customer would make. Ask which single measure they would put on a manager's dashboard, and why.

**Exercise 3: SLO arithmetic on a new service.** Give a made-up service with 3,000,000 requests in 30 days and an SLO of 99.9 percent. Ask how many bad requests the budget allows. Expected answer: 3,000. Then say that 1,200 bad requests have been counted by the midpoint. Expected answer: 40 percent of the budget is spent. Ask what the team should do with the rest of the window, and draw out the trade-off the agreed SLO creates.

## Lab Setup and Scaffolding

The graded items for this week are the three Zabbix labs: the install lab, the hosts, items, and graphs lab, and the triggers and web monitoring lab. The Zabbix workstation lab is optional and not graded. Students need no reading this week.

Name these lab items when you introduce the week: [L] Lab 9.1: Install Zabbix, [L] Lab 9.2: Zabbix Hosts, Items, and Graphs, and [L] Lab 9.3: Zabbix Triggers and Web Monitoring. The optional item is [L] Zabbix Workstation Monitoring.

Prerequisites from earlier weeks: SSH key login to the Ubuntu Server target from the Linux Mint control node (Week 1 setup), and the habit of taking a VM snapshot before a change. This week's concepts do not depend on any earlier lab's output.

Expected trouble spots, covered in detail in the Zabbix work this week: students treat monitoring as installed software rather than a chain of signals; they confuse the SLO with a single host threshold; and they build alerts nobody owns.

## Dependencies and Interactions

This week depends on the lab infrastructure from Week 1. The control node monitors targets, the Ubuntu Server target is the monitored host, and the VM network mode decides whether the agent can be reached.

It also depends on the delivery work. Monitoring matters most for what the pipeline deploys. A team that ships quickly but cannot see the result has an unbalanced Second Way. Students who built the CI and container work have a real service to observe.

The week affects later work. The SLO and error budget ideas feed the flow and risk discussion in Week 8 and the decision memo in Week 10, because a delivery recommendation needs measures that show whether the service stays within target. Outcome 5 is assessed through the Zabbix labs. The SLO concept is taught this week and used in later reasoning, but it is not separately assessed by that outcome.

## Security Considerations

A monitoring server is a high-value target. It holds an inventory of hosts, service names, and sometimes credentials for checks. Mitigations include changing default passwords, creating named accounts with the fewest rights each user needs, serving the web frontend over HTTPS, and limiting agent access to the server address.

Security alerting is part of this topic under PLO3. Three signals are useful for this course: repeated failed logins, a listening service that appears where it should not run, and a host that stops reporting. The third can be a failure, or an intruder who disabled the agent, so it must be investigated rather than assumed harmless.

Mistakes that weaken security in this topic: leaving default monitoring credentials in place; giving the monitoring account administrator rights to every host; disabling security alerts because they are noisy; and treating a silent host as a host with no problems.

## Modern Context

SLOs and error budgets are standard vocabulary in operations teams, popularized by the site reliability engineering practice that large internet services developed. Many teams now write SLOs for user journeys, such as signing in or completing checkout, instead of single servers. The vocabulary is stable, and students will see it in job postings and vendor documentation.

What has changed is the tooling. Hosted monitoring platforms, cloud metrics services, and application exporters are common, and many organizations run several tools at once. What has not changed is the need for ownership and action. A tool can collect every metric and still leave the team unable to say whether the service is healthy.

## What's Current

- **SLOs and error budgets:** Common in reliability practice and widely documented. The definitions are stable, and the numeric targets depend on the service.
- **Symptom-based alerting:** Alerting on what users experience, with causes on dashboards, is widely recommended and widely adopted.
- **Observability:** Metrics, logs, and traces are taught together. The term is broader than monitoring and is standard in vendor material.
- **Pull-based metrics collection:** Scraping HTTP endpoints is common in cloud-native systems. Agent-based models such as Zabbix are still in wide use.
- **Alert fatigue:** Widely reported in operations literature, and the remedies are well established.

## Reference Links

- https://www.zabbix.com/documentation/ (Zabbix architecture, items, and triggers)
- https://sre.google/ (SRE material on SLIs, SLOs, and error budgets)
- https://dora.dev/ (delivery measures used in the Week 8 and Week 10 work)
- https://www.nist.gov/cyberframework (security outcomes used in the governance work)
