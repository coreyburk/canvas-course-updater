---
template: instructor
title: Instructor Notes - Week 9 | Page 3 - Metrics Analysis and Web Monitoring
week: Week 9 - Monitoring and SLOs
---

## Learning Objectives

- Explain what context switches, user time, system time, iowait, and steal time each measure on a Linux host, and which part of the system does the work each one counts.
- Read a set of CPU metrics together and state a supported interpretation, instead of reading any one value alone.
- Name two plausible causes for a high value of each CPU metric, and state what a low value does and does not show.
- Explain how a web step's response time differs from download speed, and say which one a user feels when a page is slow.
- Describe what to look for in a web monitoring graph, and say what a spike, a sustained shift, and a failed check each suggest before anyone investigates.

## Key Teaching Points

- CPU metrics describe where the processor spends its time. They are most useful as a set. A single high value is a clue, and the pattern across the set is the evidence.
- User time is processor time spent running application code. System time is processor time spent in the kernel on behalf of processes, such as system calls, networking, and file handling.
- Iowait is time the CPU sat idle while work waited on storage or another slow device. It is not a measure of a busy CPU, and a fully busy processor shows little iowait even when storage is slow.
- Steal time is time a virtual processor was ready to run but the hypervisor gave the physical processor to another guest. It is a host-level signal that a guest cannot fix from inside.
- Context switches show how often the kernel changes which task runs on a processor. A high rate is not automatically a fault.
- Response time for a web step is the time Zabbix records for that step to complete. Download speed is throughput. The two answer different questions.
- A page can return a success code and still be broken. A required-string check closes that gap.
- A graph shows a pattern over a window. A one-time spike, a sustained shift, and a slow drift each point to a different next step.
- Results from a site the course does not control describe the public path, not the site's own health.
- Credentials used in web scenarios need a limited test account, and the password must not appear anywhere others can read it.

## Lecture Content: The CPU Metrics the Lab Uses

Introduce the processor as a set of time buckets. At any moment a processor is running user code, running kernel code, waiting for I/O, idle with nothing to do, or taken by the hypervisor on a virtual machine. The metrics describe how that time is divided. Students who understand the buckets can reason about a value they have not seen before.

User time is application code at work: a web server handling a request, a script doing a calculation, or a database running a query. High user time means computation. The next question is which process is responsible. Low user time on a busy system means the work is elsewhere.

System time is kernel work done for processes. Every file read, network send, and memory allocation crosses into the kernel. High system time relative to user time suggests heavy system call traffic, networking, device handling, or overhead from frequent context switches.

Iowait is the value students misread most. It counts idle time while at least one process waits for an I/O operation to finish. High iowait means work is queued behind a slow device, such as a busy disk, a network share, or a backup job. It does not mean the CPU is busy. Low iowait does not prove storage is fast, because a CPU that is fully busy with computation has no idle time to count.

Steal time is time a virtual processor was ready to run but the hypervisor ran something else on the physical processor. High steal means the host is overcommitted or another guest is using the same cores. The guest cannot fix this from inside, which is a useful lesson in what monitoring can and cannot tell a team.

Context switches count how often the kernel changes the running task. A high count can come from many short-lived processes, threads waiting on one another, or heavy I/O wakeups. A low count with high CPU use can mean one long computation. The count is most useful against a baseline from the same host.

> **Teaching note:** Students often read iowait as a CPU problem and try to add processors. The first question is always whether the CPU is busy or waiting, and what the processes are waiting for. Do not give the lab's answer for any specific graph.

## Lecture Content: Reading the Metrics Together

Teach a short routine students can use on any host. First, check the window: the time period and whether it was a normal period or an event. Second, compare the buckets: which is largest, and how it changed. Third, ask what work sits in each bucket. Fourth, ask what the metrics do not show, such as memory or the disk's own speed. Only then propose a cause.

Give students a made-up pattern. User time climbs steadily over an afternoon, system time stays flat, iowait is near zero, and steal is steady and low. A supported reading is that the application does more computation as load rises, and that storage and the hypervisor are not the constraint in that window. An unsupported reading is that the server needs more memory, because none of these buckets measures memory. Draw out the difference between what a set of metrics supports and what it cannot show.

> **Teaching note:** The Metrics Analysis lab asks students to explain what they see. Teach the buckets and the routine, then let students reason from the graphs in front of them. Do not give a pattern-to-cause table.

## Lecture Content: Web Scenarios and Response Time

A web scenario is a sequence of steps that Zabbix runs against a site on a schedule. Each step requests a URL, checks the response, and can check for a required string. Zabbix records values for the scenario and each step, such as response time, response code, and failure. The item keys, the scenario form, and the step options differ between releases, so the lab's release is the reference.

Response time and download speed are different measures, and students mix them up. Response time is the time Zabbix records for a step to complete, including the request and the transfer. It describes how long a visitor waits. Download speed describes how many bytes per second the transfer achieved. A site can show a fast download speed and a slow response when the server is slow to start answering. A small page can answer quickly and still transfer slowly on a poor path. A user feels response time as waiting and download speed as how long a large file takes.

> **Teaching note:** Students often assume a large response time means a slow network. Ask them to name the parts a step's time includes: name lookup, connection, secure handshake, server work, and transfer. The graph alone does not say which part dominates.

## Lecture Content: What to Look for in a Web Monitoring Graph

Teach web graphs as patterns, each with a suggested first reading. A single spike in response time is often one slow check, such as a momentary network delay. It is worth noting, not yet an alarm. A sustained upward shift that starts at a specific time suggests a change, such as a deployment, a new load pattern, or a slower dependency. A slow drift over several days suggests growth, such as a growing database or a cache that no longer helps. A run of failed checks means the scenario did not complete. The first question is whether the site is down, the check is wrong, or the path changed.

Failed checks need their cause named. A failure can come from an unexpected status code, a missing required string, a timeout, or a name that does not resolve. Each points to a different owner. A missing required string may mean the page content changed, not that the server failed. Students should write the cause in the lab record, not only the fact of failure.

Ask students where the check runs. A check from the monitoring server sees that server's path, which may differ from a visitor's. Students should record the date and target so later comparisons make sense.

> **Teaching note:** The web monitoring lab uses at least one site the course does not control. Students should check only public pages, keep the interval modest, and never test a login form that belongs to someone else. Heavy repeated checks against a public site can look like an attack to its operator.

## Classroom Exercises

**Exercise 1: Three patterns, one question.** Draw three made-up CPU patterns on the board. Pattern A has high user time and low everything else. Pattern B has high iowait and low user time. Pattern C has high steal with steady user time. Ask what each supports and what it does not show. Expected answer: A supports application computation, B supports waiting on storage or another device, and C supports host-level contention. Draw out that none of the three shows memory pressure, which these buckets do not measure.

**Exercise 2: Response time versus download speed.** Give two made-up results. Result one has a response time of 1.2 seconds and a download speed of 2 megabytes per second. Result two has a response time of 0.2 seconds and a download speed of 0.3 megabytes per second. Ask which user would complain, and about what. Expected answer: result one is a waiting problem at the start, and result two is a slow transfer that starts quickly. Draw out that the measure must match the user's action.

**Exercise 3: What does a failed check mean?** Give four failed-check records: a timeout, a status code of 500, a missing required string, and a name that does not resolve. Ask for the likely owner of each and the first check they would make. Expected answer: the timeout points to the path or server load, the 500 to the application, the missing string to a content change, and the name failure to DNS.

## Lab Setup and Scaffolding

The lab items for this part of the week are the graphs part of [L] Lab 9.2: Zabbix Hosts, Items, and Graphs and the web part of [L] Lab 9.3: Zabbix Triggers and Web Monitoring. Together they are the graded metrics and web monitoring work.

Prerequisites: the Zabbix server and the Ubuntu Server host from the core Zabbix work must be running and reporting. Students should understand the time buckets before they open the Metrics Analysis graphs. The web monitoring work needs outbound access from the lab network to the public sites the lab names.

Expected trouble spots, with fixes:

- Students read every metric as a problem. Ask them to state the normal range for their own host over a quiet period first.
- Students confuse response time with download speed. Ask which one the user feels before they write the explanation.
- A web scenario shows failed checks. Ask students to name the failure cause before they change any setting.
- A public site changes its content and a required-string check fails. Record the change and check the page by hand.

## Dependencies and Interactions

The metrics work depends on the core Zabbix work. Without a working host and item collection there are no graphs to read, and the trigger work shows how a value becomes a problem.

It depends on the virtualization layer, since steal time means something only on a virtual machine. Web monitoring also depends on DNS and TLS, because every step needs the name to resolve and the connection to be secure. A slow name lookup shows up in the first step's time.

## Security Considerations

A web scenario that logs in to a site stores a credential. Use a dedicated test account on a site the course controls, give it only the rights the check needs, and keep the password in a protected field. Do not write it into a step description, a scenario name, or a note other students can read.

Public-site checks raise a separate concern. The public targets belong to other organizations. Checks should be modest in frequency, limited to public pages, and never aimed at a login form that is not a course-controlled test account. Monitoring availability is different from probing a site for weaknesses, which is out of scope and can break the operator's terms.

Monitoring data is itself a record, and a spike in system time with no application activity can be useful evidence in an investigation. Store and share it with the same care as logs. The point is not to diagnose an intruder from a CPU graph, but to know the normal pattern well enough to notice a change under PLO3.

Mistakes that weaken security in this topic: storing a login in a scenario step, scanning sites the course does not control, sharing screenshots that show a password field, and dismissing an unexplained metric change because the machine is only a lab machine.

## Modern Context

The CPU time buckets come from the operating system's own accounting, and their meaning has been stable for decades. That is why they transfer to any monitoring tool. Containers and managed cloud instances often give students the same buckets through a platform rather than through their own agent, and the reading skill is the same.

Web monitoring has moved toward measuring the full user journey, and many teams run synthetic checks from several locations. Steal time matters more as shared infrastructure became standard, so the same graph can mean different things on a laptop virtual machine and on a busy cloud host.

## What's Current

- **CPU time accounting (decades, stable):** The user, system, idle, iowait, and steal categories are standard in Linux and most monitoring tools.
- **Synthetic web monitoring:** Scripted checks from several locations are widely used, measuring a user's path rather than one server.
- **Content checks:** Checking page content as well as status codes catches error pages that return a success code.

## Reference Links

- https://www.zabbix.com/documentation/ (web scenarios and item keys for the installed version)
- https://www.kernel.org/doc/ (Linux kernel documentation, including CPU accounting)
- https://www.nist.gov/cyberframework (the security outcomes this work supports)
