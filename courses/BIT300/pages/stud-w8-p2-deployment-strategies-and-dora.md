---
template: page-f2
title: Week 8 | Page 2 - Deployment Strategies and DORA Metrics
week: Week 8 - Three Ways in Depth
---

## Learning Objectives

- Describe blue-green deployment, canary releases, rolling deployment, and feature flags, and state the tradeoffs of each.
- Explain how to roll back each strategy and what a rollback can and cannot restore.
- Define the four DORA metrics (deployment frequency, lead time for changes, change failure rate, and time to restore service) and state where each value comes from in pipeline run records.
- Calculate the four DORA metrics from made-up pipeline records, and explain why the results describe a team rather than an individual.
- Run a pre-cutover checklist, then confirm a cutover with a health check and a short smoke test.

## Why This Matters

A deployment is the moment a change meets real users, and many production incidents happen close to that moment. The strategy a team chooses decides how many users see a bad change, how quickly it can be undone, and how much work the rollback takes. That is a business decision as much as a technical one, because it sets how much risk the organization accepts for each release.

The DORA metrics give a team a way to measure how well its delivery system works over time. Deployment frequency and lead time describe flow. Change failure rate and time to restore describe feedback and recovery. The strategies in this page are the mechanisms that keep those numbers healthy. The lab for this week applies both ideas to a sample application, and this page teaches them on different data.

## Deployment Strategies

Each strategy answers two questions: how does the new version reach users, and how does the old version come back if the new one fails? No strategy removes risk entirely, and each has conditions under which it fails.

### Blue-green deployment

Blue-green deployment runs two identical production environments. Blue serves live traffic with the current version. Green is deployed with the new version and tested while it receives no user traffic. When the team is satisfied, it switches traffic from blue to green at the router, proxy, or load balancer. Blue stays running with the old version.

The tradeoffs are clear. The switch is fast, and so is the reverse switch. The cost is double capacity during the change. The second tradeoff is data. Both environments usually share one database, so a schema change must also work with the old version during the window when both could serve users. Blue-green does not protect users from a bad data change.

**Rollback:** point the router back to blue. Keep green running for inspection, and do not delete blue until the new version has run long enough to be trusted.

### Canary releases

A canary release sends the new version to a small share of users first. A common pattern starts at about 5 percent of traffic, holds while the team watches the metrics, and then increases the share in steps, such as 25, 50, and 100 percent. The name comes from the practice of carrying a canary into a mine as an early warning.

A canary works only when the team can see the difference. Before the release, the team defines the signals and thresholds that decide whether the rollout continues. For example, the canary's error rate must stay within a stated margin of the stable version, and median latency must not rise by more than an agreed amount. Without those gates, a canary is just a slower release. The tradeoff is that a canary needs traffic splitting and good telemetry, and a defect that affects only a segment the sample does not represent can be missed.

**Rollback:** shift the canary share back to zero. Only a fraction of users saw the new version, and the stable version never stopped running.

### Rolling deployment

A rolling deployment replaces instances of the old version with the new version a few at a time. A service with ten instances might replace two, check them, replace two more, and continue until all ten run the new version. During the rollout, users reach a mix of versions.

Rolling deployments need no second environment, which makes them cheaper than blue-green. The cost is the mixed-version period. Both versions must accept the same requests and data, and a bug that appears only when two versions interact can be hard to reproduce.

**Rollback:** run the rolling process again with the previous version. It takes as long as the original rollout, which is slower than a blue-green switch. The team should know that before it chooses the strategy.

### Feature flags

A feature flag is a switch in the application or its configuration that turns a feature on or off without a new deployment. Flags separate two events that many teams treat as one: deploying code and releasing a feature. The new code can be in production, disabled, and exercised by a small internal group before any customer sees it. A dark launch runs the new code path for internal users or test traffic while customers see the old behavior.

Flags add branches, and every branch must be tested in both states. Flags also accumulate. Each flag should have an owner and a removal date, and access to change flags must be controlled, because a flag is a production control.

**Rollback:** turn the flag off. This is the fastest rollback of the four, because no artifact moves and no instance is replaced. It works only if the flagged code is safe to switch off and the change did not also alter data in a way the flag cannot reverse.

### Comparing the strategies

| Strategy | How traffic moves | Rollback speed | Extra cost | Main risk |
|---|---|---|---|---|
| Blue-green | All at once, at the router | Fast, if the old environment is kept | Two full environments | Shared data must work with both versions |
| Canary | A small share first, then in steps | Fast, and few users were affected | Traffic splitting and metrics | A sample that misses the defect |
| Rolling | Instances replaced a few at a time | Slow, because the rollout runs again | Low | Mixed versions running together |
| Feature flag | Code deployed, feature enabled separately | Fastest, a configuration change | Code paths and flag management | Stale flags and untested off-states |

Most mature teams combine these. A common combination is a canary for the new artifact and a feature flag for the risky behavior inside it, which gives two independent rollback paths.

## Before Cutover: What to Check

The checks below happen before the traffic switch. The team should agree on them before the change window opens.

- **The artifact is the one that was tested.** Confirm the image or package identifier matches the version that passed the pipeline. A rebuilt artifact is a different release.
- **Migrations are reviewed and compatible.** Confirm any schema change works with the old version, because both versions may run during the window.
- **Configuration and secrets are present.** Confirm the new environment has its settings and that secret references resolve, without printing the values.
- **Capacity is sufficient.** Confirm the new environment can carry the expected load, not just start.
- **The rollback path has been exercised.** The team knows the exact command or setting that returns traffic to the old version, and who is authorized to run it.
- **The people are named.** One person makes the go or no-go decision, one runs the cutover, and one watches the signals afterward.

If any item is unclear, the answer is no-go. A deferred cutover costs a day. An irreversible cutover can cost far more.

## Confirming the Cutover: Health Checks and Smoke Tests

A cutover is finished when the team has evidence that the new version serves correctly, not when the switch completes.

### Health checks

A health check is a request that the service answers with a status describing whether it can do its job. Two forms exist, and they answer different questions:

- **Liveness:** is the process running and responsive? A failure usually means restart the process.
- **Readiness:** can this instance accept traffic now? A failure means take the instance out of rotation, not restart it.

A readiness check that tests a dependency such as the database confirms that the instance can reach what it needs. Be careful with strictness. If every instance fails readiness whenever a shared dependency is slow, the whole service can drop out at once.

Health endpoints should not reveal secrets, internal hostnames, or stack traces. Whether a version number is visible to the public is a decision the team should make on purpose.

### Smoke tests

A smoke test is a short set of checks on the most important user paths: the login page, a lookup of a known record, one write against a test record, and whatever the release changed. It should run in minutes, use dedicated test accounts and records, and never touch real customer data.

## Applied: Hands-On Walkthrough

This walkthrough uses a fictional application named Parcel Tracker. Its data, ports, and image names are made up for this page and are not the lab's environment. It shows the blue-green pattern on two containers.

**Step 1: Record the starting state.** The blue environment runs version 2.3.0 on local port 9100. Confirm it is healthy:

```bash
docker ps --filter "name=tracker-blue"
curl -fsS http://localhost:9100/healthz
```

Expected output from the health request, with a made-up response body:

```text
{"status":"ok","version":"2.3.0"}
```

**Step 2: Start the green environment without sending it traffic.** The image name and tag are placeholders. Use the tagged artifact that passed the pipeline.

```bash
docker run -d --name tracker-green -p 9200:8080 example/parcel-tracker:2.4.0
```

**Step 3: Check green before any traffic moves.**

```bash
curl -fsS http://localhost:9200/healthz
```

Expected output:

```text
{"status":"ok","version":"2.4.0"}
```

If the request is refused, check that the container is running and that the port mapping matches. Do not move traffic until this succeeds.

**Step 4: Run smoke tests against green directly.** Use the test account and test record from the team's fixtures:

```bash
curl -I http://localhost:9200/login
curl -I "http://localhost:9200/track/TEST-0001"
```

Expected status line for each request:

```text
HTTP/1.1 200 OK
```

Run one write check against the test record, then read it back and confirm the change appears. Record every result in the cutover log.

**Step 5: Switch traffic.** Change the router or proxy so its upstream points to port 9200 instead of 9100, then reload the proxy. Do not stop the blue container.

**Step 6: Confirm the cutover through the public address.** Repeat the health check and smoke tests through the public address, not the direct port. Check that the reported version is 2.4.0. If it still reads 2.3.0, the router has not switched, or a cache is serving old responses.

**Step 7: Watch the signals and roll back if needed.** Watch the error rate, latency, and smoke-test results for the observation period the team set before the cutover. If a signal crosses its threshold, point the proxy back to port 9100, reload, confirm the public version returns to 2.3.0, and record the time and reason as a finding to review.

## DORA Metrics

The DORA research program studies how software teams deliver changes, and it identifies four measures that correlate with delivery performance. Two describe speed, and two describe stability.

### The four metrics

- **Deployment frequency:** how often the team deploys a change to production, counted per day or per week over a fixed window.
- **Lead time for changes:** how long a committed change takes to reach production. In this course, measure from the first commit of the change to the successful production deployment that includes it.
- **Change failure rate:** the share of production deployments that cause degradation requiring remediation, such as a rollback, a hotfix, or an incident. It is failed deployments divided by total deployments.
- **Time to restore service:** how long recovery takes from a deployment-caused failure, measured from the start of the incident to the restore of normal service.

This page teaches the four named in the course outcomes.

### Measuring from pipeline runs

Pipeline run records already hold most of the data. Each run has a start time, an end time, a status, and the commit it built. Supplement them with incident and rollback records.

- For deployment frequency, count production deployment runs that finished successfully, grouped by week.
- For lead time, subtract the first commit time of each change from its production deployment end time, then take the median.
- For change failure rate, mark each production deployment followed by a rollback, hotfix, or linked incident. Divide the marked count by the total.
- For time to restore, take the time from incident start to restore for each marked failure, then summarize.

Define each timestamp before you calculate. Use one time zone, usually UTC. Decide whether lead time starts at the first commit or at the merge, and write that choice down, because the two give different answers.

### Worked calculation on made-up data

The data below covers a fictional team's four-week window of production deployments for Parcel Tracker. Lead time runs from first commit to the end of the production deployment.

| Deployment | Lead time (hours) | Caused a rollback or hotfix | Restore time (minutes) |
|---|---|---|---|
| 1 | 29 | No | not applicable |
| 2 | 6 | Yes, rolled back | 80 |
| 3 | 52 | No | not applicable |
| 4 | 4 | No | not applicable |
| 5 | 30 | Yes, hotfix | 35 |
| 6 | 10 | No | not applicable |
| 7 | 18 | No | not applicable |
| 8 | 8 | No | not applicable |

**Deployment frequency.** Eight production deployments in four weeks is 2 per week.

**Lead time for changes.** Sorted, the lead times are 4, 6, 8, 10, 18, 29, 30, 52. With eight values, the median is the mean of the 4th and 5th values: (10 + 18) divided by 2, which is 14 hours.

**Change failure rate.** Two of eight deployments caused a rollback or hotfix. Two divided by eight is 25 percent.

**Time to restore service.** The restore times are 80 and 35 minutes. Their median and mean are both 57.5 minutes. With two failures, neither summary says much, and a longer window gives a steadier figure.

**Reading the result.** The team deploys twice a week with a median lead time of 14 hours, and one change in four causes trouble. The numbers do not show why the failures happened. The next questions are whether the failed changes were large, whether testing covered the affected path, and whether a canary or feature flag would have limited the impact.

### Why these are team measures

DORA metrics describe a delivery system that a team shares. A deployment depends on testers, reviewers, operators, and the people who maintain the pipeline. A lead time reflects how work waits between them, and a failure reflects a gap in the system.

Individual scores distort the numbers. If people are ranked by deployment frequency, the easiest way up is to split work into tiny changes whether or not they help users. If people are ranked by failure rate, the easiest way down is to avoid risky work or to leave rollbacks unrecorded. Both make delivery worse while the score improves. Use the metrics to ask questions about the system, and do not use them to compare people.

## Security Considerations

A rollback restores code and configuration. It does not restore everything a release changed. Before any cutover, identify what the release did that cannot be undone:

- **Data changes.** A migration that dropped a column or rewrote records may leave the old version unable to read the data. Writes the new version made remain after the rollback. Use migrations that add before they remove.
- **Side effects.** Emails, notifications, payments, and external calls the new version sent are not recalled by switching traffic back.
- **Exposure.** If the new version leaked a secret or personal data into logs or caches, rolling back does not remove the copies. Treat the exposure as an incident, rotate any exposed credential, and record the action.

Secrets need particular care during cutover. Pass them to the new environment through the platform's secret store, never through the image, the command line, or a repository file. Avoid commands that print a running container's environment into a shared log or chat, because container inspection output can include environment variables. Where the platform allows, give blue and green separate credentials, so rotation on one side does not break the other. This is the PLO3 point: a deployment is a privileged action, so its credential should carry only the permissions it needs, and its use should be logged.

Health and smoke-test endpoints are part of the attack surface. They should not show secrets, stack traces, or internal network details to anonymous callers, and smoke-test accounts should be disabled when the release is complete.

## Real-World Context

Blue-green deployment, canary releases, and rolling updates have long been used by large online services, and most modern platforms support all three. Feature flags became common as teams wanted to release features on business timing rather than engineering timing. The DORA metrics became widely used after the research program published its findings, and many organizations now report them on dashboards.

What has changed is tooling. Teams can collect the data automatically and switch traffic through platform features. What has not changed is the caution against using the metrics as individual scores, and the central problem: a change that reaches users can fail, and the team needs to limit the damage and recover quickly.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Assuming a rollback restores the exact earlier state | Data written by the new version, side effects, and exposed secrets remain after the code returns to the old version | List what the release changed beyond code, and plan a separate recovery path for each item |
| Switching all traffic in one step with no health check or smoke test | A defect reaches every user before anyone can see it, and there is no evidence the cutover worked | Run health checks and smoke tests against the new version before the switch, and again after it |
| Running a canary without defined thresholds | Without a stated limit, the team continues a rollout that is quietly getting worse | Set the signals and thresholds before the release, and write the decision rule down |
| Calculating lead time from the merge without saying so | The result looks shorter than the real delay, and two teams' numbers cannot be compared | Define the start point in writing, use it every time, and report the definition with the number |
| Ranking individuals by DORA metrics | People optimize the number, and the team's delivery gets worse while the score improves | Report the metrics for the team, and use them to ask questions about the system |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| Health request to the new environment is refused | The container is not running, or the port mapping does not match the port the application listens on | Run `docker ps` to confirm the container is up, check the port mapping in the run command, and read the container log for startup errors |
| Health request returns a server error status | The application started, but a dependency such as the database is unreachable, or a required migration has not run | Check the dependency from the new environment, read the application log, and keep traffic on the old version until the health check passes |
| Smoke tests pass, but users report the old version | The router still points to the old environment, or a cache is serving stale responses | Confirm the version reported through the public address, check the proxy's upstream setting, and clear the cache or test with a fresh session |
| Errors continue after a rollback | The new version changed data in a way the old version cannot read, or a cache still holds new responses | Check migration compatibility with the old version, follow the data recovery plan, and clear the cache |
| Lead time values are negative or implausibly long | Timestamps mix time zones, or the first-commit value came from the wrong commit | Convert every timestamp to UTC, confirm the start point is the first commit of the change, and recalculate |
| Change failure rate looks unusually low | Rollbacks, hotfixes, or incidents were not linked to the deployment that caused them | Record each rollback, hotfix, and incident against its deployment ID, then recalculate for the full window |

## Resources

- Docker documentation for running and inspecting containers: https://docs.docker.com/
- DORA research and delivery metrics: https://dora.dev/
- Site Reliability Engineering practices, including release and incident guidance: https://sre.google/
- GitHub documentation for workflows and deployment environments: https://docs.github.com/
