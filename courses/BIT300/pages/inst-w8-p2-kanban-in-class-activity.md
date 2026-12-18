---
template: instructor
title: Instructor Notes - Week 8 | Page 2 - The In-Class Kanban Activity
week: Week 8 - Three Ways in Depth
---

## Learning Objectives

- Set up a Trello board with lists, cards, and a work in progress limit written into each active list name, for a short simulated workload.
- Explain how a work in progress limit changes the time an item takes from start to finish, using the class's own measurements.
- Draw a value stream for work the students do in this course and mark the waiting time between steps.
- Identify the constraint on the board and state one change that would move it.
- Connect what the board shows to the First Way of flow.

## Key Teaching Points

- The Kanban activity happens in class. It is not graded, and no submission is collected for it.
- The purpose is to make work visible. A team that cannot see its queue cannot tell where its time goes.
- Cards represent work items. Each card has a start, a finish, and one owner at a time.
- Columns represent states. Keep the set small and make each column mean one thing.
- A work in progress limit caps how many cards may sit in a column. It limits open items, not who may start work.
- Measure the time each card spends from start to done. Those times are the data for the debrief.
- A value stream drawn from the class's own work turns an abstract diagram into a map of real waiting.
- The longest queue on the board is usually the constraint. Speeding up work that is not constrained does not finish items sooner.
- The debrief matters more than the board. Ask what the board made students notice and what they would change first.
- The same logic applies to pipelines. A card can stand for a pipeline run, a failed test, or a deployment.

## Lecture Content: Why a Kanban Board Is Used Here

The Kanban board is the simplest tool for the First Way. It shows the work that has started, the work that is waiting, and the work that has finished. Its value is visibility. A class working from a shared board can see that three people are blocked on the same review, which an email thread hides.

The activity runs on Trello, projected for the class and moved by the instructor at the students' direction. The point is not the tool. The point is that the team agrees on the states a card can be in, and each card moves only when its state changes. A physical board with sticky notes is an acceptable fallback if the room has no projector or network connection.

The Handbook calls this making invisible work visible. Work that is not on the board cannot be scheduled. Ask the class how much of their week is on a list. Most will say very little, which is the problem the novel's characters face.

> **Teaching note:** Do not present the activity as the Kanban method. It is a simplified exercise for seeing flow. Full practice adds policies, service classes, and metrics. Say so in the set-up so students do not treat the board as the whole method.

## Lecture Content: Set-Up of the Activity

Create one Trello board and set its visibility to private. Create four lists: Waiting, In Progress (limit 2 per person), Review (limit 2), and Done. Write the limits in the list names. Trello does not enforce a work in progress limit, so the class enforces it by agreement, and the list name is the reminder. Keep the set of lists small and make each one mean one thing.

Prepare the cards. Each card is one unit of work that a student can finish in a single round. Good cards are concrete: summarize one reading section, answer one checklist question about a fictional server, or draft one line of a fictional configuration file. Avoid cards that are really projects. Prepare at least thirty cards for three rounds, numbered and labeled.

Keep a log with columns for card number, start time, finish time, and any block. The log is what makes the debrief possible.

Assign roles. One student keeps the log. One student moves cards and enforces the limits. The rest do the work. Rotate roles between rounds.

Run three rounds. In round one, set no limits. In round two, set limits on In Progress and Review. In round three, keep the limits and add a disruption, such as a card returned from review for a required change. Record times for every card in every round.

Keep the rules simple. A card moves only when its owner finishes its current state. A card moves backward only with a written reason. A student holding two in-progress cards cannot start another. The debrief refers back to these policies.

## Lecture Content: Drawing a Value Stream from the Class's Own Work

After the rounds, draw a value stream on the whiteboard using the states the board showed: waiting, work, review, and done. Under each step, write the median time cards spent there, taken from the log and not from memory. Students are usually surprised by how much elapsed time sits in the waiting column.

Then extend the drawing to a process the class knows well, such as submitting a lab through the course site. Draw the steps from first draft to grade and ask students to estimate the waiting at each step. Students often find the waiting is at the handoff, not in the work.

The value stream bridges to the pipeline work from earlier in the course. A commit that waits for a runner, a review that waits for a reviewer, and a deployment that waits for approval are the same kind of waiting as a card in a column. Ask students to find that shape in their own pipeline runs.

> **Teaching note:** Median is a better summary than average here. One card that waited a full round pulls the average up and hides the typical pattern. Teach the difference briefly so the number means something.

## Lecture Content: The Debrief and Tying the Board to Flow

The debrief is the main learning event. Give the class a short pause to compare the logs from round one and round three side by side. Then ask three questions in order.

First, ask where the cards waited. The answer will name a column or a handoff. Second, ask what the limit did to the time from start to done. Expect the class to find that the limit shortened the time for finished cards, even though it looked like idle time at the start of the round. Third, ask what the round-three disruption did to the queue. A returned card usually lengthens review and delays other cards.

Then tie the board to flow. The constraint is the column with the longest queue. Ask what change would move it: a second reviewer, smaller cards, a rule that review starts before development finishes, or a change in who owns the work. Ask which changes reduce batch size and which only add capacity. Each answer maps to a First Way idea.

Finish by asking how the board would look if it measured a pipeline. The columns would be stages, the cards would be commits or runs, and the limits would be concurrency limits on build agents. This prepares students for the DORA lab, which asks them to measure a real pipeline.

Connect back to the novel. The Phoenix Project's characters work from requests that arrive by many routes and are not tracked. Ask whether the class would have seen the constraint without the board.

## Classroom Exercises

**Exercise 1: Predict, then measure.** Before round two, ask each student whether a work in progress limit will make the average card finish sooner or later. Record predictions on the board and compare them with the log. Expected answer: most cards finish sooner, because work is not split across many open items. Draw out that the first prediction is often wrong, which is why measurement matters.

**Exercise 2: Find the constraint.** Give the class the round-three log and ask them to name the column with the longest queue and one change that would reduce it. Expected answer: review is usually the constraint because it has the smallest limit and the most handoffs. A good change is to split the review into smaller units or add a second reviewer. Draw out that adding capacity at a non-constraint does not change the finish time.

**Exercise 3: Draw the stream from a process the class uses.** Students draw a value stream for a course process they know and estimate the waiting at each step. Expected answer: the largest estimate is usually at a handoff to an instructor or a peer. Draw out that the same shape appears in a pipeline, where a commit waits for a runner or a reviewer.

## Lab Setup and Scaffolding

This activity depends only on the First Way lecture on the preceding page. It requires no software and no lab machines.

Materials: a projector and a Trello board that the instructor owns, at least thirty cards written as fictional tasks, a log sheet, a timer, and a marker for the whiteboard value stream. No student account is required. Students keep the log on paper, and the instructor moves cards at their direction. A student who wants to practice on Trello may create a free account with their own email address. That step is optional, not graded, and limited to the fictional card text in this activity. Set the board to private, and remove it after the activity.

Expected trouble spots and fixes:

- Students start too many cards to look busy. Enforce the limit visibly, and ask the student who breaks it to explain why.
- The log has gaps because students forget to record times. Assign one student to the log in every round.
- The debrief runs long. Keep the three questions and move on. The board is the material.
- Students treat the activity as graded. State at the start that it is not graded, and that the log is used only to discuss flow.

The Kanban activity is in class only. It is not graded, and no homework link accompanies it. The week's graded items are the Three Ways quiz, the Deployment strategies and DORA lab, and Discussion 4.

## Dependencies and Interactions

The activity depends on the First Way concepts from the lecture: value streams, work in progress limits, batch size, and constraints. It depends on no software, so a classroom with no working lab machines can still run it.

The board's logic maps onto the pipeline. Concurrency limits on build agents are work in progress limits. A failed test that returns a commit to its author is a rework loop. An approval step is a queue with a possible constraint.

The activity also depends on honest logs. A team that records only the cards it finished will see a flow that looks better than it is.

## Security Considerations

A shared board can expose information. Card labels should not contain real names, hostnames, credentials, or customer data. Use fictional tasks and fictional systems. If a digital board is used, check who can view it and remove it after the activity.

The review column is a small version of a security control. A card that moves to Done without review is the same kind of bypass as a pipeline that deploys without an approval gate. Ask what the review column protects and what happens to the measurements when review is skipped. A skipped review shortens the queue and hides a risk.

Logs can carry sensitive content. If a student writes a real detail in a log entry, remove it and restate the rule.

Mistakes that weaken the learning here: turning the board into a ranking of students, which discourages honest reporting of blocks, and recording names beside times, which turns a flow exercise into monitoring of individuals.

## Modern Context

Kanban boards are used widely in software, operations, and support teams. Most hosted project tools include a board view. The core ideas have not changed: make work visible, limit work in progress, and manage flow.

What has changed is the source of the work. Many boards now hold work generated by automated systems, such as failed builds, vulnerability alerts, and scheduled maintenance. The same columns and limits apply, and the constraint is often the approval or review step rather than development.

Teams also read flow from pipeline data now. Lead time and throughput come from run history, and the board remains useful for seeing the queue and the people behind it.

## What's Current

- **Kanban boards:** A standard tool for visualizing work in software and operations. Hosted tools include board views, so the activity can run digitally with no installed software.
- **Work in progress limits:** Widely used in delivery teams. The principle is stable, and teams tune the numbers to their own capacity.
- **Value stream mapping:** A common practice for finding waiting time. Many teams draw the map once and then rely on pipeline data.
- **Flow metrics:** Cycle time and throughput are reported by many tools. Definitions differ, so the class should agree on one before measuring.

## Reference Links

- https://git-scm.com/doc (version control context for the pipeline comparison)
- https://www.jenkins.io/doc/ (build queues and concurrency settings used in the pipeline comparison)
- https://docs.docker.com/ (container workflow referenced in the pipeline comparison)
- https://dora.dev/ (flow and delivery measures used later in the week)
- https://trello.com/ (the board tool used for the in-class demonstration)
