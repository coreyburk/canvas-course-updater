---
template: page-f2
title: Week 9 | Page 2 - Reading CPU Metrics and Web Checks
week: Week 9 - Monitoring and SLOs
---

## Learning Objectives

- Define context switches, user time, system time, I/O wait, and steal time, and state what each one says about where the CPU is spending its time.
- Read several CPU counters together and identify the most likely cause of a slowdown.
- Distinguish a CPU problem from an I/O problem using the counters, and name the next place to look in each case.
- Explain what a web check measures (response time, availability, and status code) and how it differs from a download speed test.
- Set a trigger threshold from observed readings, and justify the threshold's duration and recovery condition.

## Why This Matters

When a server feels slow, the first question is whether the processor is the bottleneck. The CPU counters answer that question, but only if you read them as a group. A single high number tells you little. "CPU is at 90 percent" could mean an application doing useful work, a kernel struggling with network traffic, or a processor waiting on a disk. Each of those needs a different fix, and sending the wrong person to fix it wastes the whole morning.

Web checks answer a different question: can a real user reach the service, and how long does it take? A server can show a calm CPU graph while the website is broken. This page teaches you to read both kinds of data, using made-up readings so that you reason from the numbers.

## The CPU Counters

A processor spends each second doing one of several things. Operating systems report the share of time spent on each activity, and monitoring tools collect those shares as items. The names below are the standard ones on Linux. Windows uses different counter names for similar ideas, and the Zabbix items for the same measurements may have different names.

### Context Switches

A **context switch** happens when the kernel stops running one task and starts another. Every running program, and every thread inside it, competes for processor time. The kernel saves the state of the current task, loads the state of the next one, and carries on. The switch itself costs work, so a very high rate of switches means the processor spends effort moving between tasks rather than doing them.

A high context switch count is not automatically a problem. A busy web server with many threads will switch often. The count becomes interesting when it rises without a matching rise in work, or alongside high system time.

### User Time

**User time** is the share of CPU time spent running application code, in what is called user mode. A web application, a database query, or a script that does calculations all accumulate user time. High user time usually means the machine is doing the work it was built to do. If user time is high and nothing else is wrong, the question becomes whether the application is efficient, not whether the server is broken.

### System Time

**System time** is the share of CPU time spent in kernel mode. Kernel mode handles requests the application makes to the operating system, such as reading a file, sending a network packet, allocating memory, or starting a process. System time also includes driver work and interrupt handling. A small amount is normal for any server.

System time becomes important when it is large compared with user time. A server that spends most of its CPU time in the kernel may be making a huge number of small system calls, handling heavy network traffic, or stuck in a driver. That pattern often appears with high context switch counts, because the kernel is busy managing many tasks.

### I/O Wait

**I/O wait** is the share of time the CPU is idle while at least one process is waiting for an input or output operation to finish. Disk reads and writes, and in some cases network storage, are the common causes. The important point is that I/O wait is counted as idle time, not busy time. The processor has spare capacity. The work is blocked on something slower than the processor.

A high I/O wait value means the bottleneck is probably storage or a device, not the processor. Adding CPU cores to such a server rarely helps. Faster storage, fewer disk operations, or a check of what is reading and writing the disk usually does.

### Steal Time

**Steal time** applies to virtual machines. It is the share of time a virtual CPU was ready to run, but the hypervisor ran some other virtual machine on the physical processor instead. The guest operating system sees this as time it did not get, even though it had work queued.

Steal time is meaningful only inside a virtual machine, and it should be zero on a physical server. A sustained value means the host is overcommitted: too many virtual CPUs compete for too few physical ones. The fix is usually on the host side. Adding virtual CPUs to a starved guest can make things worse.

### The Counters at a Glance

| Counter | Where the CPU is spending time | Usually points toward |
|---|---|---|
| Context switches | Moving between tasks | Many threads or processes competing, or many short waits |
| User time | Running application code | The application's own work or inefficiency |
| System time | Running kernel code on the application's behalf | Heavy system calls, network activity, or driver work |
| I/O wait | Idle, while a process waits for a device | Slow storage or a blocked I/O path |
| Steal time | Ready to run, but the hypervisor ran something else | An overcommitted virtual host |

## Reading the Counters Together

Reading counters together turns a list of numbers into a diagnosis. Each pattern below is a starting hypothesis to check against another signal.

- **High user time, low system time, low I/O wait.** The application is busy. Check which process is using the CPU and whether its recent behavior changed, such as after a deployment.
- **High system time with high context switches.** The kernel is managing a lot of activity. Check network traffic, the number of threads, and any process making many small system calls.
- **Low CPU use, high I/O wait.** The processor is waiting on storage. Check disk activity and what is writing to or reading from the device.
- **High steal time with moderate user time.** The guest is not getting the processor time it is allocated. Check the host, not the guest's application.
- **Everything low, but users report slowness.** The problem may not be the CPU at all. It may be memory, the network, a dependency such as a database, or the response of a remote service. This is where a web check earns its place.

## CPU Problem or I/O Problem

The most common mistake in performance work is to assume the processor is the problem because the CPU graph is the first one on the dashboard. The decision between a CPU problem and an I/O problem can be made from the counters with a simple test.

First, ask whether the processor is actually busy. Add user time and system time. If the sum is high, the processor is doing work. Second, look at I/O wait. If I/O wait is high while the busy total is low, the processor is mostly waiting. The bottleneck is then the device, and the processor is not the cause.

A useful rule: a high busy percentage points at the CPU, and a high wait percentage points at storage or I/O. When both are high, both are in play, and you should look at the process list to see which work is occupying the processor and which work is blocked.

The counters tell you where to look. The process list tells you what is there.

## Web Checks

A **web check** is a scheduled request to a web address, made by the monitoring system, that records what came back. A web check can run from the monitoring server or from an agent on another host. It measures three things, and each one answers a different question.

### Response Time

**Response time** is how long the request takes. Break it into parts when you can. Connection time is how long it takes to open a network connection to the server. First-byte time is how long the server takes to begin sending a reply, which reflects how much work the application did before answering. Total time is how long the whole response took to arrive. A slow first-byte time with a normal connection time points at the application or its dependencies.

### Availability

**Availability** asks whether the service answered at all, in the expected way, within the time allowed. A check that gets no reply, or that times out, is a failed check. Availability is usually calculated as the share of checks that succeeded over a period. It is a service level indicator applied to a single page or service.

### Status Codes

An HTTP **status code** is the three-digit number the server returns with every reply. A code in the 200 range means success. A code in the 300 range means the resource moved or was cached. A code in the 400 range means the client's request was rejected, such as a missing page or a denied login. A code in the 500 range means the server failed to handle a valid request. A web check should record the code and compare it with the expected value. A redirect that should have been a 200 is a finding, and a 500 on a page that normally works is an incident.

A status code alone does not prove the page is correct, because a server can return 200 with an error message in the page. Good checks also look for a phrase that must appear.

### How a Web Check Differs From Download Speed

A download speed test measures how fast data moves between two points, usually in megabits per second, by transferring a large file. It describes bandwidth. A web check measures a request for a specific page or service and records whether it succeeded, how long it took, and what status it returned. It describes the user's experience of the service.

The two can disagree. A fast connection can still reach an application that takes seconds to answer, because the delay is in first-byte time, not bandwidth. When a user reports a slow site, a web check with its parts broken out shows where the time went.

The monitoring system runs its web checks for you, but the same measurements can be made by hand. The following command, used here only to show the parts, is not a lab procedure. It requests a page, discards the body, and prints the status code and the timings:

```bash
curl -o /dev/null -s -w "status %{http_code}  connect %{time_connect}s  first byte %{time_starttransfer}s  total %{time_total}s\n" https://portal.example.org/login
```

Made-up output from that command looks like this. Your own numbers will be different:

```text
status 200  connect 0.031s  first byte 0.142s  total 0.187s
```

Read the output in parts. The connection took 31 milliseconds. The first byte arrived 142 milliseconds after the request, which means the application spent about 111 milliseconds preparing the reply after the connection was open. The total of 187 milliseconds includes sending the body. The status is 200, which is the expected success code.

## From Metric to Decision: Trigger Thresholds

A metric becomes useful when it drives a decision. A **trigger threshold** is the value that separates normal from a problem, and the rule that says how long the value must stay there. The threshold is the number. The duration and the recovery condition are what make the decision reliable.

Set three things together:

- **The level.** The value that counts as bad, chosen from observed normal behavior.
- **The duration.** How long the value must stay past the level. A single reading is usually a spike.
- **The recovery.** The value at which the problem is resolved. Setting it a little below the level stops the state from flapping when the metric hovers near the line.

Consider CPU. A threshold of "busy above 85 percent" sounds reasonable. Without a duration, it fires on every short batch job, and the team learns to ignore it. With a duration of 10 minutes, it fires only when the load is sustained. If your normal readings show that the server runs at 70 percent for an hour every night as part of a backup, the threshold has to account for that, or a scheduled task becomes a nightly false alarm.

Web check thresholds follow the same logic. A 2-second response time limit means little unless the page normally answers in 200 milliseconds. Use the status code for hard failures and response time for degradation.

## Applied: Hands-On Walkthrough

This walkthrough uses made-up readings for three hosts and one web page. It is not the lab's data. The goal is to practice the reasoning.

### Part 1: Three hosts, three readings

Each row is a 10-minute average, taken from made-up counters.

| Host | User | System | I/O wait | Steal | Idle | Context switches per second | Reading |
|---|---|---|---|---|---|---|---|
| app-03 | 62% | 9% | 1% | 0% | 28% | 4,800 | Busy application, not I/O bound |
| file-01 | 8% | 6% | 41% | 0% | 45% | 2,100 | Processor waiting on storage |
| vm-test-2 | 30% | 5% | 2% | 18% | 45% | 1,300 | Hypervisor contention |

Work through each host with the reasoning from earlier in the page.

**app-03.** The busy total is 71 percent, dominated by user time. I/O wait is low, so the processor is working rather than waiting. The context switch rate is high but consistent with a multi-threaded application. The next step is to identify which process uses the most CPU, and whether a recent change explains the new load. The fix belongs to the application team, not to the storage team.

**file-01.** The busy total is only 14 percent, and I/O wait is 41 percent. The processor has spare capacity and is waiting on a device. Adding processor capacity would do nothing. The next step is to examine disk activity, find which process or service generates the reads and writes, and check the storage's health.

**vm-test-2.** The busy total is 35 percent, and steal time is 18 percent. The guest is being denied processor time it is entitled to. The next step is on the host: check how many virtual processors are allocated to the physical machine and whether other guests are using the same resources. Tuning the guest's own application will not fix this.

### Part 2: One page, five checks

The team monitors a made-up login page. Five checks ran over one hour.

| Check | Status | Connect | First byte | Total | Expected phrase present |
|---|---|---|---|---|---|
| 1 | 200 | 0.030s | 0.150s | 0.190s | Yes |
| 2 | 200 | 0.031s | 0.160s | 0.200s | Yes |
| 3 | 200 | 0.029s | 2.410s | 2.560s | Yes |
| 4 | 502 | 0.033s | 0.040s | 0.095s | No |
| 5 | 200 | 0.030s | 0.148s | 0.185s | Yes |

Check 3 is slow, but the page is correct. The first-byte time rose from about 150 milliseconds to 2.4 seconds. The connection time did not change, so the network is not the cause. The application or one of its dependencies took longer to answer. This is a response time finding, and it needs a threshold with a duration so that one slow check does not raise an alarm, but a pattern of slow checks does.

Check 4 is a hard failure. The status code 502 means a gateway or proxy could not get a valid answer from the application behind it. The phrase check also failed, which confirms the page content was not the expected one. This is an availability finding, and it should trigger the status-code alert immediately, with an owner and a response.

Availability for the hour is 4 of 5 checks, or 80 percent. That sample is too small to judge alone.

### Part 3: Write the thresholds

For the file server, write a trigger on I/O wait: high I/O wait sustained for 15 minutes, with a recovery below a lower level. For the login page, write one trigger on the status code, which fires on two consecutive failed checks, and one on response time, which fires when the first-byte time stays above a level for 10 minutes. For each trigger, record the owner, the severity, the first response step, and the recovery condition. If you cannot write the response step, the trigger is not ready.

## Security Considerations

Performance data can reveal more than performance. Three points deserve attention.

**Unexplained load can be an attack.** A sustained CPU spike with no matching application activity can mean a process you do not recognize is running, such as unauthorized software using the machine for its own work. Do not respond by raising the threshold. Check the process list, the account that started the process, and the recent logs. A threshold that is raised to stop an alert can hide the event that matters. This connects to PLO3.

**Web checks need careful credentials.** A web check that logs into a site must use a dedicated monitoring account with the least privilege that lets the check reach the page. Do not reuse a personal or administrator login. Store any password as a secret macro if your version supports that feature, rather than typing it into a step's visible field. Visible fields can be read by anyone with access to the monitoring console. Give the monitoring account a password that is not shared with other systems, and rotate it on the same schedule as other service accounts.

**Pages that report internals should not be exposed.** Status pages that list connections, versions, or internal addresses should be limited to the monitoring server's address. A page that is easy to monitor is often easy for an attacker to read too.

## Real-World Context

Production teams read CPU and web data the same way, even with more elaborate dashboards. Modern tools collect the same counters at higher frequency, and many teams add application measurements such as database query time. The reasoning is unchanged: separate busy from waiting, separate the processor from the device, and measure the user's experience directly.

Virtual and container environments make steal and contention questions more common, because a slow guest is often caused by a neighbor on shared hardware. The discipline stays the same: measure the response, read its parts, and write thresholds a person can act on.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Adding CPU cores when I/O wait is high | Cores cannot make a blocked disk read finish faster, so the slowdown remains | Confirm the busy total first, then look at storage when wait is the large share |
| Treating a high context switch count as a fault by itself | Many healthy multi-threaded programs switch often | Read the count together with system time and the work the application is doing |
| Trusting a 200 status code as proof the page works | A server can return 200 with an error message on the page | Add a check for an expected phrase on the page |
| Using a download speed test to diagnose a slow website | Bandwidth does not show application delay | Use a web check and read connection, first-byte, and total times separately |
| Setting a response time threshold without a baseline | A limit taken from a round number either floods alerts or misses real slowdowns | Measure normal first-byte time for a week, then set the level and duration from that data |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| I/O wait is reported as zero on a host that is clearly slow | The counter was not collected, or the counter name differs from the one you read | Check the item's key and the agent's documented keys for the version, then compare against the raw tool output on the host |
| Steal time is reported on a physical server | The metric is not meaningful there, and the value is usually zero or missing | Ignore steal time on physical hosts, and record its absence as expected rather than as an error |
| A web check reports a 200 while users see errors | The check looks only at the status code | Add an expected-phrase check, and test the page in a browser to confirm what the phrase should be |
| A web check fails from the monitoring server but works in a browser | DNS resolution, a proxy, or a firewall rule differs between the two | Run the same request from the monitoring host with the verbose option, and compare the name resolution and the response code |
| The response time graph has a sawtooth pattern | Checks run on a fixed interval, and some land on busy minutes while others do not | Look at the trend across hours and days rather than individual points, and widen the threshold duration if needed |

## Resources

- [Zabbix documentation](https://www.zabbix.com/documentation/) - agent items, web scenarios, and triggers
- [curl documentation](https://curl.se/docs/) - request options and the timing variables used in the example
- [Brendan Gregg performance resources](https://www.brendangregg.com/) - background on reading CPU and I/O counters
- [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework) - the Detect function, which covers finding unusual activity
