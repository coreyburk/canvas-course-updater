---
template: instructor
title: Instructor Notes - Week 8 | Page 3 - Deployment Strategies and the DORA Metrics
week: Week 8 - Three Ways in Depth
---

## Learning Objectives

- Compare blue-green deployment, canary releases, feature flags, and dark launches on risk, cost, rollback speed, and the data each one needs.
- Explain the four DORA metrics (deployment frequency, lead time for changes, change failure rate, and time to restore service) and state the definition the class will use for each.
- Compute the four DORA metrics from a student's own pipeline run history and state the assumptions behind each number.
- Perform a blue-green switch between two containers, verify the result, and roll back to the previous version.
- Explain why DORA measures describe a delivery system and are not a performance ranking of individuals.

## Key Teaching Points

- A deployment strategy controls how much of the user base sees a change and how quickly the team can return to the previous version.
- Blue-green deployment keeps two identical environments. One serves traffic while the other receives the new version, and the switch moves traffic between them.
- A canary release sends a small share of traffic to the new version and widens that share only while the signals stay healthy.
- Feature flags separate deployment from release. The code reaches production but stays off until a flag is turned on for a chosen group.
- A dark launch runs new code on real requests without showing the result to users, so the team can compare behavior before it matters.
- Every strategy needs a tested rollback path. Without one, a strategy only moves the risk.
- Deployment frequency and lead time measure flow. Change failure rate and time to restore measure stability. Read the four together.
- Students must state what counts as a deployment, a failure, and a restoration before they count anything.
- DORA metrics describe how a delivery system performs over time. They are not a ranking of individual developers.

## Lecture Content: Deployment Strategies and Their Tradeoffs

A deployment strategy answers two questions: how a new version reaches users, and how the team returns to the old version if the new one is wrong. Teach students to name the tradeoff for each strategy rather than to memorize which is best.

Blue-green deployment runs two copies of the service. The live copy, called blue here, serves traffic. The idle copy, called green, receives the new version and is tested. When green passes its checks, traffic moves to it. If the new version fails after the switch, traffic moves back to blue, which still holds the known-good version. The strength is rollback speed. The costs are double capacity during the change, and a single all-at-once switch exposes every user to any fault that testing missed.

A canary release sends a small share of traffic, often a single-digit percentage, to the new version. The team watches the same measures it watches for the whole service, such as error rate and response time. If they stay healthy, the share grows in steps. If they degrade, the canary is withdrawn. A fault reaches fewer users. The cost is that the team needs enough traffic for the signal to mean something, and monitoring that compares the canary with the baseline.

Feature flags separate shipping code from exposing behavior. The strength is fast control without a new deployment. The cost is that flags accumulate, and each one is a path through the code that must be tested. An old, forgotten flag is a source of risk.

A dark launch sends real requests to the new code path and discards its response, or logs it for comparison. Users see the old result. The team learns how the new code behaves under real load and real data. The cost is that the new path runs against production systems, so it must not write data or send messages unless the design allows it.

> **Teaching note:** Students often call canary releases safer than blue-green in every case. Ask when a canary gives a worse answer. A small share of traffic can miss a fault that appears only at full load or for a rare group of users. The right strategy depends on the fault the team fears most.

## Lecture Content: The Four DORA Metrics

The DORA metrics come from the research program that studies software delivery performance. The four measures describe how fast and how stable a delivery system is. They pair speed with stability, so a team cannot improve one by sacrificing the other without the numbers showing it.

Deployment frequency is how often the team deploys to production, or in this course to the target the pipeline updates. Count successful deployments in a period. Lead time for changes is the time from a commit to that change running in production. Measure from the commit timestamp to the deployment success timestamp. Change failure rate is the share of deployments that cause a failure needing remediation, such as a rollback, a hotfix, or a failed health check that forced a reversal. Time to restore service is the time from the start of a failure to the return of normal service.

Each definition needs a decision. Is a failed deployment caught before users saw it a failure? Is a rollback that restored service in ten minutes a failure or a recovery? The class agrees on the answers and writes them down, because a number is comparable only when definitions match. The lab states its definitions in its instructions.

The DORA research reports the four measures as a system, with performance bands drawn from survey data. The bands change between reports, so teach them only from the current report.

## Lecture Content: Computing the Metrics from Pipeline Runs

Students compute the four measures from their own pipeline history. The sources are commit timestamps in the repository, run start and finish times in the CI platform, and the deployment records the pipeline produces. Students also keep a short incident record for each failed deployment: when the failure began and when service returned.

Samples are small. A student with five deployments has five data points, and one failure moves the change failure rate by a large amount. Students report the count beside every rate.

The common errors are predictable. Students measure lead time from pull request opening instead of from the commit. They count failed runs as deployments. They treat a manual rerun of a failed job as a new change, which inflates frequency and shortens lead time.

> **Teaching note:** Have students compute the metrics before they see any benchmark. If they see a benchmark first, they will work backward to it. The point is to measure their own system, not to match a target.

## Lecture Content: The Blue-Green Lab's Teaching Points

The lab runs two containers on the Ubuntu Server Docker host, one for blue and one for green. A small reverse proxy or switch configuration decides which container receives traffic. Students deploy version one to blue, switch traffic to blue, deploy version two to green, check green, switch traffic to green, and roll back to blue. Each step has a verification.

The teaching points are the reasons behind each step. Pin image tags so green runs what the student built, not whatever the registry returns later. Check green before the switch, because switching to an unhealthy version exposes users to the fault. Keep blue running after the switch, because that is what makes rollback fast. Record the time of each switch, because the switch is the start of the measured rollback time.

Ask students what a passing verification proves and what it does not. A health check that returns a page proves the container answers. It does not prove the page is correct, that a database write succeeded, or that a user can log in. This is the same limit the security content names for scanners and tests.

## Classroom Exercises

**Exercise 1: Choose a strategy for a scenario.** Describe a fictional web store that must change its checkout flow without downtime. Ask students to pick one strategy, name its tradeoff, and say how they would roll back. Expected answer: blue-green gives the fastest rollback but needs double capacity; a canary limits exposure but needs enough traffic to show a signal; a feature flag lets the team turn the change off without redeploying. Draw out that a strong answer names the fault the team fears most.

**Exercise 2: Compute the four measures from a small log.** Give the class a fictional log of ten deployments with commit times, deploy times, and two failures with start and restore times. Ask them to compute each measure and state the definitions used. Expected answer: frequency is the count over the period; lead time is a median or mean of commit-to-deploy times, and the answer says which; change failure rate is two in ten; time to restore is restore time minus failure start. Draw out that definitions were chosen before the numbers, and that ten points is a small sample.

**Exercise 3: Explain why a team should not be ranked by these numbers.** Ask: if a manager ranks developers by deployment frequency, what behavior does the ranking reward? Expected answer: it rewards small, frequent, low-value changes and penalizes the person who takes a hard change that fails and is then fixed. The measures describe the system the team works in, so the team is the unit of measurement. Draw out that a number used for ranking stops being an honest measure.

## Lab Setup and Scaffolding

Prerequisites from earlier weeks: a working CI pipeline that builds and publishes a versioned image, a repository with commit history, and access to the Ubuntu Server Docker host. The container work from earlier in the course covers running and removing containers.

The lab is titled Deployment strategies and DORA. Part one is the blue-green switch on two containers. Part two is the four DORA measures from the student's own pipeline runs. Both parts are graded together.

Expected trouble spots and fixes:

- Port conflicts. Two containers cannot publish the same host port at once. Publish each on its own internal port and let the proxy route between them.
- Unpinned images. A floating tag leaves the student unsure which version is running. Require the tag that the pipeline produced.
- Snapshots. Take a snapshot of the Ubuntu Server VM before the lab. The rollback step assumes a known-good state.
- Thin run history. A pipeline with few runs gives a weak rate. Students state the sample size and explain the limit.
- Wrong start points for timing. Name the start and stop points in the instructions and check them with the first student who asks.

## Dependencies and Interactions

The lab depends on the CI pipeline, which produces the image tags and run records the DORA measures need. It depends on the Docker host, which must be reachable from the pipeline's deploy step and from the student's workstation for the browser check.

Deployment strategies depend on monitoring. A canary or a blue-green switch is only as safe as the signal that says the new version is unhealthy. This week's lab uses a simple health check, which is the minimum.

Rollback depends on data. A switch that changes a database schema may not be reversible by moving traffic back, so a rollback plan must cover data as well as code.

## Security Considerations

A deployment strategy is a security control in two directions. It limits how much damage a bad change can cause, and it creates a path into production. The switch must be restricted to the people and pipeline identities allowed to make it. A student who can switch traffic from a laptop can also redirect users to a container of their choosing.

Do not put secrets in the switch file, the proxy configuration, or health check output. The lab's configuration files are committed to the repository, so they must pass the same secret scan as the rest of the course.

Feature flags need an owner and a removal date. A flag that controls a security check is configuration of that check, and anyone who can change the flag can change the check. Ask students who can change each flag in their design.

DORA metrics can be gamed. A team judged on deployment frequency may split changes so failures go uncounted, or label rollbacks as configuration changes. Require every failure to appear in the incident record, and ask students how they would detect an unrecorded change.

Mistakes that weaken security here: leaving the old version running with ports open after rollback; publishing blue and green ports to the whole network when only the proxy needs them; and treating a passing health check as proof that the new version is safe.

This topic supports PLO3 through the controls it names and PLO1 through the delivery model comparison.

## Modern Context

Feature flags have grown into managed systems with targeting rules and audit logs. Flags that control access or security checks belong under change control.

The DORA research has run for more than a decade and has changed its reports over time. Teach the four measures as a common vocabulary and check the current report before citing a band.

## What's Current

- **Blue-green deployment:** A standard pattern supported by most container and hosted deployment tools. Rollback speed remains its main strength, and double capacity its main cost.
- **Canary releases:** Widely supported in hosted platforms. Teams need monitoring that compares the canary with the baseline to get a useful signal.
- **Feature flags:** Managed flag systems are common. Flags that affect security or access need owners, reviews, and removal dates.
- **DORA metrics:** The four measures remain the common core of the research, and the definitions a team states before counting matter more than any single band.

## Reference Links

- https://docs.docker.com/ (container run, publish, and inspect commands used in the blue-green lab)
- https://www.jenkins.io/doc/ (pipeline run history used for the DORA computation)
- https://git-scm.com/doc (commit timestamps used for lead time)
- https://dora.dev/ (current DORA metric definitions and bands)
