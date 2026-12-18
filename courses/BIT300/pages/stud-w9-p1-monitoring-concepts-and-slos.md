---
template: page-f2
title: Week 9 | Page 1 - Monitoring Concepts and Service Level Objectives
week: Week 9 - Monitoring and SLOs
---

## Learning Objectives

- Explain why monitoring is a feedback mechanism, and describe how fast feedback lets a team correct a problem before a customer reports it.
- Distinguish metrics, logs, and traces, and choose the signal that answers a given operational question.
- Define host, agent, item, trigger, and template as Zabbix concepts, and explain how they relate to one another.
- Calculate a service level indicator, compare it with a service level objective, and compute how much of an error budget remains.
- Write a trigger description that names an owner, a severity, and the response a person should take when the trigger fires.

## Why This Matters

A deployment is not finished when the code reaches a server. It is finished when the service works for the people who use it, and you only know that if something tells you. Monitoring is the part of the delivery system that reports on the running service. Without it, the first sign of a failure is usually a complaint from a user, and by then the failure has been running for hours.

This week's Zabbix labs ask you to install a monitoring server, add a host, collect items, and create triggers that report a problem. The labs teach the tool. This page teaches the reasoning behind the tool: what a measurement is for, how a threshold becomes a decision, and why a number on a graph means nothing until a person is responsible for acting on it.

## Monitoring Is Feedback

Earlier in the course, the flow of work was described as moving from development to operations to the customer. Monitoring supplies the return path. It carries information from the running system back to the people who built it, so they can change the system, the process, or both. The DevOps Handbook calls this the Second Way, and the idea is simple: the sooner a problem is seen, the cheaper it is to fix.

Consider two situations. In the first, a disk on a file server fills up at 2 a.m. A monitor sees the free space drop below a set level and notifies the on-call person at 2:05 a.m. The person clears old logs and the service never stops. In the second, nothing watches the disk. At 9 a.m., staff cannot save documents, a ticket is opened, and someone spends the morning working out why. The fault is the same in both cases. The difference is the feedback loop.

Feedback has three properties that matter in practice:

- **Timeliness.** A signal that arrives an hour late may describe damage already done.
- **Relevance.** A signal that reports something nobody can change is noise.
- **Action.** A signal is only feedback if someone receives it and does something with it.

## Telemetry: Metrics, Logs, and Traces

**Telemetry** is the automatic collection of data from a running system. Three kinds of telemetry come up most often in operations work. They are different kinds of record, not competing products, and a mature monitoring setup uses more than one.

| Signal | What it records | Typical question it answers |
|---|---|---|
| Metrics | Numeric values sampled at regular intervals, such as CPU use, free memory, request count, or response time | Is the system busy or slowing down right now, and is the trend getting worse? |
| Logs | Timestamped records of discrete events, such as a login, an error message, or a configuration change | What happened, in what order, and what error did the program report? |
| Traces | The path of one request as it moves through several components, with the time spent at each step | Where did this one slow request spend its time? |

Metrics are cheap to store and fast to query, which makes them the usual basis for alerts. They tell you that something changed but seldom tell you why. Logs carry the detail that explains a change, and they are larger and slower to search. Traces are most useful in systems made of many small services, where one user action touches several of them. A single-server lab mostly uses metrics and logs.

A common mistake is to treat a metric as the whole story. A CPU graph that looks normal can hide a single process that is failing repeatedly, and only a log will show it. When you read any signal, ask what it can and cannot tell you.

## Zabbix Building Blocks

Zabbix is an open-source monitoring system. It collects data from machines, stores it in a database, evaluates rules against it, and shows the results in a web console. Its vocabulary is shared by many other monitoring tools, so learn these terms precisely.

### Host

A **host** is any device or service you monitor: a server, a workstation, a network device, or a website reached over the network. Each host has a name in Zabbix and one or more addresses that Zabbix uses to reach it. A host is the unit to which data, rules, and alerts are attached.

### Agent

An **agent** is a program installed on the host that collects measurements and sends them to the monitoring server. The Zabbix agent runs on Linux and Windows and answers requests from the server, or sends data on its own schedule, depending on how it is configured. Some checks need no agent at all. A check that tests whether a web page loads can run from the server, because the server reaches the page over the network the same way a user would.

An agent is also a credential and an attack surface. It accepts connections on a network port, and its configuration says which server is allowed to query it. A later section covers this in detail.

### Item

An **item** is one specific measurement collected from a host. Each item has a key, which is the name Zabbix uses internally to identify what to measure, such as CPU load or system uptime, and a data type, such as numeric or text. Each item also has an update interval, which sets how often the value is collected. An item stores history over time, and its graph is a plot of that history.

A useful way to think about an item: it answers one question about one host, every few seconds or minutes, and keeps the answers.

### Trigger

A **trigger** is a rule that evaluates items and decides whether a problem exists. A trigger is written as a condition, such as "the value has been above a threshold for a set period," and it has a state. When the condition is false, the trigger is in the OK state. When the condition is true, it changes to the PROBLEM state, and Zabbix can notify someone or run an action.

A trigger is where a measurement becomes a decision. The item says the disk is 92 percent full. The trigger says that 92 percent is a problem that needs a response. Almost every design question about monitoring comes down to where that line sits, and whether the line is worth anyone's attention.

### Template

A **template** is a reusable bundle of items, triggers, graphs, and other settings. You define the monitoring once, in a template, and then link the template to many hosts. A change to the template can then apply to all of them.

Templates give you consistency, because every Linux server gets the same baseline checks, and maintenance, because a threshold is corrected in one place. A template copied and edited for each host loses both benefits.

The relationship is worth stating once more. A host is what you watch. An agent is how data leaves the host. Items are the measurements, triggers are the rules, and templates are the packaging that lets you apply the same measurements and rules to many hosts.

## Service Level Indicators, Objectives, and Error Budgets

Monitoring a machine answers a technical question. Monitoring a service answers whether people can depend on it. Site reliability practice uses three terms to connect the two.

### Service Level Indicator (SLI)

A **service level indicator** is a measurement of one aspect of service quality, expressed as the fraction of events that were good. The most common form is a ratio:

> SLI = good events / total events

Good events depend on the service. For a web application, a good event might be a request that returned a non-error status within a set response time. For a file service, it might be a read that completed without an error. The definition has to be written down, because two teams that describe "availability" differently will report different numbers from the same system.

### Service Level Objective (SLO)

A **service level objective** is a target for the SLI over a stated period. It is a promise the team makes to itself, and sometimes to customers. An SLO has three parts: the SLI, the target percentage, and the time window. For example: "99.5 percent of requests succeed within 500 milliseconds, measured over 30 days."

Two points make an SLO useful. First, the target should be set from what users need, not from what the system happens to achieve. Second, the SLO has to be measurable from data you already collect. If the measurement cannot be produced, the SLO is a wish.

### Error Budget

The **error budget** is the amount of unreliability the SLO allows. If the target is 99.5 percent, then 0.5 percent of events may be bad, and that allowance is the budget. It turns reliability into a quantity a team can spend. While budget remains, the team can take risks such as releasing new features. When the budget is nearly gone, the team slows down and works on stability. The decision is made from the numbers, not from who argues loudest.

### Worked Example (made-up numbers)

A team runs an internal ticket portal. The SLI is the share of requests that return a status other than a server error, within 500 milliseconds. The SLO is 99.5 percent over a 30-day window.

Work through the calculation:

1. Total requests in the 30-day window: 1,000,000.
2. Good requests (no server error, under 500 milliseconds): 997,000.
3. SLI = 997,000 / 1,000,000 = 99.7 percent.
4. The SLO allows 0.5 percent bad events. That is 0.005 x 1,000,000 = 5,000 bad requests.
5. Bad requests so far: 1,000,000 - 997,000 = 3,000.
6. Budget used: 3,000 / 5,000 = 60 percent. Budget remaining: 2,000 bad requests, or 40 percent.

The SLI is above the SLO, so the team is meeting its objective. The budget tells a different story. Sixty percent of the allowance is spent, so the team should look at the rate, not only the total. If the most recent week alone produced 2,000 bad requests, the remaining 2,000 allowance would be used up in about one more week at that pace. That is the signal to pause risky changes and investigate, even though the SLO has not been broken yet.

Notice what the example does not say. It does not say the portal is "99.7 percent up," because the indicator is defined by requests and latency, not by whether a machine answered a ping. Definitions decide what the numbers mean.

## Triggers Need an Owner and a Response

A trigger that fires and that nobody is responsible for is worse than no trigger. It trains people to ignore the alerts, and then the one alert that matters gets ignored too. Before you create a trigger, decide the following, and record it in the trigger's description or in your lab notes:

- **Owner.** A named team or role that receives the alert and is accountable for the response.
- **Severity.** How urgent the problem is, and whether it should wake someone at night or wait until the next business day.
- **Response.** The specific first step a person takes, such as checking a named service, reading a named log, or freeing disk space in a stated location.
- **Recovery condition.** The state in which the problem is resolved, so the alert can close and the team can see that it did.

A trigger that cannot be given an owner and a response is usually measuring something that does not matter yet. Record it on a dashboard instead, or do not create it.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up scenario. It is not the lab's host or its data.

**Scenario:** a small team runs a file-sharing server and a status page for a fictional clinic. Staff complain that uploads "sometimes" fail. You must decide what to monitor, and you must write one trigger with an owner and a response.

**Step 1. Name the user-facing behavior.** The complaint is about uploads, not about the machine. The SLI should be the fraction of upload requests that complete with a success status. Write the definition down before any tool is involved.

**Step 2. Choose the signals.** Uploads are discrete requests, so a metric of request outcomes answers "is it failing right now?" A log of upload errors answers "what error did the program give?" Both are needed. The metric drives the alert, and the log explains it.

**Step 3. Choose the host items.** The file server needs a few host-level items that explain upload failures: free disk space on the volume that holds uploads, and a measure of CPU and I/O pressure. Disk space is a common cause of upload failure, and a full volume is an easy condition to measure.

**Step 4. Write the trigger on paper first.**

| Field | Value |
|---|---|
| Condition | Free space on the upload volume is below 10 percent, sustained for 15 minutes |
| Severity | High during clinic hours, low overnight |
| Owner | The on-call administrator for the file server |
| Response | Confirm the volume and its free space; check for an unusually large recent upload; remove or archive only files the owner has approved |
| Recovery | Free space is above 15 percent for 15 minutes |

The condition uses a sustained period rather than a single reading. A one-second spike is usually not a problem, and an alert that fires on every spike trains people to ignore it. The recovery threshold is set above the trigger threshold, so the state does not flip back and forth around one value. This is called hysteresis, and it is a common design choice in alerting.

**Step 5. Check the SLO.** Over the last 30 days, the file server handled 40,000 upload requests, and 38,800 succeeded. SLI = 38,800 / 40,000 = 97 percent. If the SLO is 99 percent, the allowance is 400 failed uploads, and 1,200 failed. The team has used 300 percent of its budget. That is not a trigger problem. It is evidence that the service is failing its users, and the disk trigger may be one contributor among several.

**Step 6. Review the result with the team.** The point of the exercise is the decision. Write one sentence that says what the team will do differently. For example: "We will add a trigger on upload error rate, and we will review disk capacity every month, because free space alone did not explain the failures." That sentence is the feedback loop closing.

## Security Considerations

Monitoring systems are attractive to attackers and easy to overlook when they are secured. Three risks deserve attention.

**Who can see the metrics.** Metrics describe your infrastructure: which hosts exist, what they run, how loaded they are, and when they are busiest. A dashboard open to every staff member, or to anyone on the network, reveals more than most people expect. Limit monitoring users to the roles that need them, use separate accounts for each person, and do not share a single administrator login. The default administrator account on the monitoring server must have its password changed before any host is added, and it should not be used for routine work.

**Credentials for agents.** An agent accepts requests from the monitoring server, so it has to decide whom to trust. Configure the agent to accept connections only from the monitoring server's address, and enable encryption with a pre-shared key or certificates where your version supports it. An agent that accepts requests from any address can be queried by anyone who can reach its port, and an open agent is a map of the host for an attacker. Treat any key used for encryption the way you treat an SSH private key: it stays out of version control and off shared drives.

**Alerting on security events.** Monitoring can detect security problems as well as performance problems. Failed logins, unexpected new listening ports, a sudden change in the set of running services, and an unexpected restart of a logging agent can all be watched. The same care applies: a security trigger needs an owner, a response, and a way to tell a real attack from a routine event. A monitoring system that is itself compromised can hide the evidence of an attack, so the monitoring server should be patched and its own access should be logged. This work connects to PLO3.

Finally, do not put credentials into item keys, template names, or trigger descriptions. Those fields are visible to everyone with read access to the console.

## Real-World Context

Large operations teams use the same vocabulary as this page, even when their tools differ. Hosts, agents, metrics, thresholds, and alerts appear in Zabbix, Prometheus, Nagios, and cloud monitoring services alike. Some teams have moved from threshold alerts toward alerts on user-facing indicators, because a server can be busy while users are fine, and a server can look quiet while users are failing. The SLI and error budget idea is the common way those teams decide when to act.

What has changed is scale. Modern systems produce thousands of metrics, so the hard part is deciding which signals deserve an alert and who owns each one. Alert fatigue, where people stop responding because most alerts are unhelpful, is a common reason monitoring fails. What stays the same is the loop: measure what matters to users, decide what a bad value means, tell a named person, and check whether the response worked.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Creating a trigger for every item the tool offers | The result is many alerts, most of them meaningless, and people stop reading them | Start from a question a user would care about, then add only the items that help answer it |
| Setting a threshold from a number that looks round | A threshold with no reason behind it is either too sensitive or too lax, and nobody can say which | Base the threshold on observed normal behavior, and write the reason in the trigger description |
| Alerting on a single reading | A short spike causes a false alarm and teaches people to ignore the alert | Require the condition to persist for a stated period |
| Leaving a trigger without an owner or response | An alert with no one to receive it or no step to take produces no action | Record the owner, severity, response, and recovery condition before the trigger goes live |
| Treating a healthy CPU graph as proof that users are fine | A metric measures the machine, not the user's experience | Define an SLI from user-facing events and check it alongside host metrics |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| A host shows as unavailable in the console | The agent is not running, a firewall blocks the agent port, or the server is not in the agent's allowed list | Check that the agent service is running, then check the port and the agent's allowed-server setting, in that order |
| An item shows no data | The item key is wrong for the agent version, the host interface address is wrong, or the update interval has not yet elapsed | Check the key against the agent's documented keys, confirm the interface address, and wait one full interval before deciding the item is broken |
| A trigger is in PROBLEM state and you do not know why | The trigger was inherited from a template and its origin is not obvious, or the threshold is simply exceeded | Open the trigger, read its expression and description, then open the item's graph for the same period |
| The graph has gaps | The agent was offline, the host was restarted, or the network dropped the connection | Check the host's uptime item for the same period, since a restart explains many gaps |

## Resources

- [Zabbix documentation](https://www.zabbix.com/documentation/) - agent configuration, item keys, triggers, and templates
- [Google SRE resources](https://sre.google/) - service level indicators, objectives, and error budgets
- [OpenTelemetry](https://opentelemetry.io/) - an open standard for metrics, logs, and traces
- [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework) - the Detect function, which covers monitoring for security events
