---
template: page-f2
title: Week 8 | Page 1 - The Three Ways and Making Work Visible
week: Week 8 - Three Ways in Depth
---

## Learning Objectives

- Describe the First Way (flow) in your own words, and explain how work in progress, batch size, and wait time affect how quickly a change reaches users.
- Draw a value stream for a short process, separate process time from wait time, and calculate flow efficiency.
- Explain how telemetry and fast correction make the Second Way (feedback) possible, and name the signals a team watches after a change.
- Write a blameless post-mortem that separates what happened from who was involved, and explain the difference between a blameless review and a review with no accountability.
- Build a Kanban board for a set of work items, and state what each column, card, and work-in-progress limit tells a team.

## Why This Matters

Most delivery problems are not caused by a lack of skill. They come from work that waits in queues, from problems that are found weeks after they were introduced, and from teams that never look closely at what went wrong. The Three Ways give a compact vocabulary for these problems. The First Way asks how work moves. The Second Way asks how quickly a team learns that something is wrong. The Third Way asks whether the team gets better after each failure.

The pipelines, containers, and monitoring tools from earlier weeks are the mechanisms. The Three Ways explain why they matter. A pipeline that runs in four minutes but waits three days for approval is still slow, and an alert that fires after customers complain is still late.

## The First Way: Flow

Flow means work moves from idea to user without piling up. In a software or operations setting, flow covers every step from a request or code change to the moment a user can actually use the result. The people who work on those steps are only part of the picture. The rest is the queue between the steps.

### Value streams

A value stream is the full set of steps, both the active work and the waiting, that a team takes to deliver one unit of value. A value stream map records each step, how long the work takes when someone is doing it (process time), and how long the item waits before the next step begins (wait time). Lead time is the total from request to delivery. Most lead time is usually wait time, which is why the map matters more than the work itself.

Flow efficiency is the share of lead time spent on active work:

```text
flow efficiency = total process time / total lead time
```

A low number does not mean people are working slowly. It means the item spends most of its life sitting still.

### Worked example: badge reprints at a made-up office

Halvorsen Office Services is a fictional company used only for this example. Its staff request replacement badges through a form. The value stream has five steps, and the team recorded each one:

| Step | Process time | Wait before this step | What causes the wait |
|---|---|---|---|
| 1. Request submitted through the form | 5 min | 1 day | Nobody checks the form inbox until the next morning |
| 2. Manager approval | 2 min | 2 days | Managers approve in batches when they remember |
| 3. Print and laminate | 15 min | 3 days | The printer runs once a week |
| 4. Quality check | 3 min | 0.5 day | Only one person is trained to check badges |
| 5. Delivery to the desk | 10 min | 1 day | Deliveries wait for the next courier run |

Total process time is 35 minutes. Total wait time is 7.5 days, which is 10,800 minutes. Lead time is therefore 10,835 minutes, or about 7.5 days. Flow efficiency is 35 divided by 10,835, about 0.3 percent.

The number tells the team where to look. Changing how fast the staff member fills in the form saves nothing, because that step is only 5 minutes. The gains are in the waits: the once-a-week print run, the batch approvals, and the single trained checker. Each of those can be shortened without anyone working harder.

### Work in progress

Work in progress (WIP) is the number of items that have been started but not finished. WIP is the most useful lever in a flow system, because of a simple relationship. When the work moves at a steady rate, average lead time equals average WIP divided by throughput. This is Little's Law, and it holds for any stable queue.

Put in plain terms, if a team finishes three items per day and keeps six items open, the average item takes two days from start to finish. If the team starts ten items and still finishes only three per day, the average lead time grows to more than three days, and nothing about the individual work got slower. Starting more work does not make a team faster. It makes every item wait longer.

A WIP limit is a rule that caps how many items can be in a given state at once. The team agrees on the number and stops starting new work when the limit is reached. The limit is uncomfortable at first, because it exposes the queues that were hidden before. That discomfort is the point.

### Batch size

A batch is a group of changes that moves through the value stream together. Batch size controls how long items wait and how much risk each release carries. A release with 40 changes takes longer to test, longer to review, and longer to diagnose if it fails. When something breaks, the team has to search 40 changes to find the cause. A release with two changes is quick to review and easy to roll back, and a failure points to one of two places.

Smaller batches need automation. Automated tests and scripted deployments are what make frequent small releases affordable.

**Common misconception:** a faster pipeline is the same thing as a faster value stream. A pipeline is one step. If the item waits two days before it enters the pipeline, the pipeline's speed is a small part of the lead time.

## The Second Way: Feedback

The Second Way is about shortening the time between a problem and the team's awareness of it. A fast feedback loop lets the team correct a change while the author still remembers it, while the change is small, and before users are affected. A slow feedback loop turns a small defect into an incident.

### Telemetry

Telemetry is automated collection of measurements from running systems and from the delivery pipeline. It is the raw material for feedback. Three families of data matter most for a service:

- **Traffic and usage:** how many requests arrive, and which features are used.
- **Errors:** how many requests fail, and with what status or message.
- **Latency:** how long requests take, usually reported at the median and at a high percentile such as the 95th or 99th.

Saturation, how close a resource is to its limit, is often added as a fourth signal. The questions behind all of these are the same: is the service receiving work, is it succeeding, is it fast enough, and is anything about to run out? Pipeline data, such as build and test failures, counts as telemetry too.

### Fast correction

Feedback only helps if someone acts on it. A team that gets an alert at 3 AM and has no runbook gets the feedback and still cannot correct anything quickly. A useful feedback loop has three parts: a signal that fires for a real problem, a person or automated action who receives it, and a known next step. Alerts that fire constantly for no reason train people to ignore them, so the signal has to be tuned as carefully as the service.

Fast correction also depends on rollback. If a team cannot undo a bad change in a few minutes, every change carries a higher risk, and the team hesitates to release. The deployment strategies on the next page exist to make correction cheap.

## The Third Way: Continual Learning

The Third Way is about building a culture that learns from failure and turns that learning into better practice. Two ideas carry most of the weight: blameless post-mortems and just culture.

### Blameless post-mortems

A post-mortem is a written review of an incident, held after service is restored. A blameless post-mortem asks what happened and why the system allowed it, rather than who made the mistake. The reasoning is practical. People who fear punishment hide information, and the team then learns less from the incident. People who are sure they will be treated fairly describe what they saw, including their own errors.

A useful post-mortem contains these sections:

1. **Summary:** what failed, who was affected, for how long, and how service was restored.
2. **Timeline:** a sequence of timestamped events, from the first signal to the restore, with the source of each entry (log, alert, chat message).
3. **Contributing factors:** the conditions that made the failure possible or made it worse. Good factors describe conditions: a missing check, an unclear runbook, a test that did not cover a path, a dashboard nobody watched.
4. **What went well:** the detection, response, or rollback steps that worked.
5. **Action items:** specific changes, each with an owner and a due date, and each linked to a contributing factor.

Action items are where learning becomes practice. A post-mortem that ends with "be more careful" has produced nothing. An action item such as "add a check that rejects the deployment when the configuration file is missing a required value" changes the system.

### Just culture

Just culture is a way of sorting human behavior after an incident. It separates three kinds of action. Human error is an unintended slip, and the response is to improve the system so the slip is harder to make. At-risk behavior is a shortcut that people take because the system rewards it, such as skipping a review because the queue is long. The response is to change the incentives and remove the pressure that caused the shortcut. Reckless behavior is a conscious decision to ignore a known, serious risk. That is the case where accountability through a formal process is appropriate.

Most incidents are the first two kinds. A team that treats every error as reckless stops reporting errors. A team that treats no behavior as ever reckless cannot hold anyone to a safety rule. Just culture is the middle position: examine the system first, and reserve individual accountability for real disregard of known risk.

## Kanban: Making Work Visible

Kanban is a method for making work visible and controlling how much of it is in progress at once. It is an in-class activity in this course, and it is not graded. The point is to see the flow described in the First Way on a board in front of you, and to feel what a WIP limit does to a team.

### What the board shows

A Kanban board is a set of columns, each representing a state that work passes through. Each item is a card that moves from column to column as it progresses. The board answers three questions at a glance: what is being worked on, what is waiting, and what is finished.

| Element | What it is | What it tells the team |
|---|---|---|
| Column | A state, such as Backlog, Ready, In progress, Review, Done | Where work sits and where it waits |
| Card | One unit of work, such as a request, a bug, or a change | What the work is and who owns it |
| WIP limit | A number written on a column, such as "In progress: 3" | The most items the team agrees to hold in that state |
| Swimlane | An optional row group, such as expedited work or routine work | Different kinds of work that need different handling |
| Policy | A written rule for the column, such as "a card enters Done only when its checks pass" | The definition of done for that state |

A card that stays in one column for a long time is a signal. It usually means the next step is blocked, the work is too large, or nobody owns the decision. The board does not fix that by itself. It makes the problem visible so the team can discuss it.

### Building a board in Trello

The class builds one shared board in Trello, a free web tool for boards, lists, and cards. The instructor runs the board on a projected screen and moves cards at the class's direction. You do not need an account to take part. The steps are the same as on a whiteboard:

1. Create lists from left to right in the order work actually moves. Include a waiting list before each active list, because waiting is part of the process.
2. Write the work in progress limit in each active list name, such as "In Progress (limit 2 per person)". Trello does not enforce limits, so the team does.
3. Add each sample item as its own card. Keep the wording short and specific enough that the team can tell what "done" means.
4. Place the cards in the Waiting list. Do not start more work than the limits allow.
5. Move cards one at a time. When a list is at its limit, the next card waits, and the team records how long it waited.
6. After several moves, review the board. Note which lists filled up, which cards sat longest, and which limit felt wrong.

Keep the log on paper with the card name, the start time, the finish time, and any block. The log supports the discussion afterward.

If you want to practice on Trello, you can create a free account with your own email address. That step is optional and not graded. Use only the fictional card text from this activity, and set any board you create to private.

The review at the end is the learning. A limit that blocks the team for no reason should be adjusted. A list that never fills may be unnecessary. A card that keeps coming back from Review to In progress points to a gap in the definition of done.

### What the cards and limits mean outside the room

The same board works for a real team. Cards can represent requests, incidents, or changes. A card in a waiting column is delayed work. A column with a WIP limit that is always full is a bottleneck, and the team should decide whether to shift work away from it or add capacity. Expedited work, such as a production outage, may use a separate swimlane so it does not queue behind routine work. That is a policy choice, and it should be written down so the team applies it the same way each time.

**Note:** the most common mistake is to treat the WIP limit as a suggestion. A limit only works when the team stops starting new work at the limit. A board with limits that nobody enforces is a to-do list with extra columns.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up process, the approval of a shared-drive folder request at a fictional company named Brightwater Dental Lab. It is not the course lab data. Work through the steps on paper or in a spreadsheet before you use any tool.

**Step 1: List the steps.** Write the steps in order, from the moment a request is submitted to the moment the requester can open the folder:

1. Request submitted by email
2. Owner of the folder reviews the request
3. IT adds the requester to the access group
4. IT confirms access works and tells the requester
5. Requester confirms the folder opens

**Step 2: Record process time and wait time.** Use a sample of five requests. Suppose the averages are:

| Step | Average process time | Average wait before the step |
|---|---|---|
| 1. Request submitted | 3 min | 0 hours |
| 2. Owner review | 4 min | 1 day |
| 3. IT adds access | 5 min | 6 hours |
| 4. IT confirms | 2 min | 1 day |
| 5. Requester confirms | 1 min | 2 days |

**Step 3: Calculate totals.** Process time is 15 minutes. Wait time is 4 days and 6 hours, which is 102 hours or 6,120 minutes. Lead time is 6,135 minutes. Flow efficiency is 15 divided by 6,135, which is about 0.2 percent.

**Step 4: Find the largest waits.** The largest waits are the requester's confirmation (2 days) and the owner's review (1 day). Both are waits for a person to notice a message. The IT steps are fast.

**Step 5: Propose one change and predict its effect.** A reasonable change is to have IT send the confirmation to the requester automatically after step 3, so the requester does not have to be notified manually. Predict the effect: removing the two-day wait at step 5 would cut lead time from about 6,135 minutes to about 3,255 minutes. Then check the prediction against a few real requests after the change. A prediction you never test is only an opinion.

**Step 6: Set a WIP limit and re-test.** If the owner reviews requests in batches, set a limit of two open reviews at a time and see whether lead time falls. Record the result. If it does not fall, the batch was not the constraint, and the team should look at another step.

**Step 7: Write the result as a short note.** State the baseline lead time, the change, the new lead time, and the sample size. Do not claim a result the sample cannot support. Five requests are enough to find a bottleneck, but not enough to prove a precise average.

## Security Considerations

Visibility is useful, but it can also expose information. A board, a value stream map, or a post-mortem can carry details that should stay private, including hostnames, IP addresses, account names, customer records, and credential values. Keep these out of shared boards and in-class materials. Use placeholder names such as `app-host-01` or `example-user` in any document that more than one person can read.

Post-mortems are a common place for accidental leaks. The timeline often includes the exact command that was run, the output of that command, and the configuration it changed. Redact secrets, tokens, and personal data before the document is shared. If a credential appeared in a log during the incident, it must be rotated, and the post-mortem should record that action as an item, not just mention the exposure.

Blameless review does not mean unaccountable operations. A security incident, such as a deliberate bypass of an approval gate or a repeated disregard of an access rule, is reckless behavior under just culture. It should go through the formal process that the organization has defined, and the post-mortem should point to that process rather than replace it. This is the PLO3 point: security depends on people following controls, and the review process must respect both the people and the controls.

Noisy alerts also weaken security. An alert that fires constantly trains people to dismiss it, and a real intrusion can hide in the noise.

## Real-World Context

Value stream mapping and Kanban both come from manufacturing, and software teams adopted them when they found that most lead time was waiting. Blameless post-mortems are now common in large online services, and many organizations use similar section templates. Just culture comes from safety research in aviation and healthcare, where punishing reported errors drives reporting underground.

What has changed is the tooling. Telemetry and shared boards are now built into most platforms. What has not changed is the core problem: work waits, failures are found late, and teams that do not learn repeat their mistakes. The tools make the Three Ways cheaper to practice, but they do not practice them for you.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Measuring only the time people spend working | Most lead time is usually waiting, so the largest gains are in the queues | Record process time and wait time for each step, then compare them |
| Starting more work to look busy | Little's Law shows that more work in progress lengthens every item's lead time | Set WIP limits and stop starting work when a limit is reached |
| Writing post-mortems that name a person as the cause | People hide information when they expect blame, so the review learns less | Describe the conditions and the system gap, then name the controls that would have caught it |
| Writing action items such as "be more careful" | An intention cannot be tested, and nothing in the system changes | Write a specific change with an owner, a due date, and a link to a contributing factor |
| Treating a Kanban board as a status report only | A board that is updated for show does not reveal bottlenecks or enforce limits | Move cards in real time, enforce the limits, and review the board at the end of each activity |
| Posting real hostnames, tokens, or customer data on a board or in a post-mortem | Shared documents spread further than intended and can leak the data they contain | Use placeholder names, redact secrets, and rotate any credential that appeared in shared material |

## Resources

- Kanban and value stream concepts: https://trello.com/
- Site Reliability Engineering practices, including postmortem and alerting guidance: https://sre.google/
- DORA research and delivery performance: https://dora.dev/
- Git concepts used in delivery workflows: https://git-scm.com/doc
- Jenkins pipeline documentation: https://www.jenkins.io/doc/
