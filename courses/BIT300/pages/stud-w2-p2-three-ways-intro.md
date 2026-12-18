---
template: page-f2
title: Week 2 | Page 2 - The Three Ways: A First Look
week: Week 2 - SDLC and the Three Ways
---

## Learning Objectives

- Define the three ways of flow, feedback, and continual learning in your own words.
- Describe what each way looks like in a non-software setting, and name the signal that shows whether it is working.
- Explain how the three ways relate to one another, and why improving one without the others usually stalls.
- Apply the three ways as a reading lens to a chapter of the Discussion 1 reading.
- Write three questions to bring into the reading and discuss in Discussion 1.

## Why This Matters

The Discussion 1 reading covers the first six chapters of The Phoenix Project, a novel about an IT organization under heavy strain. The story is built around ideas that most readers meet for the first time there, and the vocabulary can feel scattered until you have a frame for it. The three ways give you that frame. They are a short set of principles that the course returns to in later weeks, when you read more of the Handbook and apply its ideas to pipelines and deployments.

This page is a first look, not a summary. It introduces the three ways, gives you examples from outside software, and gives you questions to carry into the reading. You will go deeper into the three ways in a later week. For now, the goal is to recognize them when they appear in the chapters, and to notice where the characters' problems fit the framework.

## The Three Ways at a Glance

The three ways are a framing used by the DevOps community to describe how work moves through an organization that delivers software or services. They are usually presented as three principles:

1. **Flow.** Work moves from the first request to the customer without waiting in piles, and without being pushed in batches too large to manage.
2. **Feedback.** Information about problems moves quickly and clearly from where they happen back to the people who can fix them.
3. **Continual learning.** The organization builds a habit of experimenting, reflecting on failures, and repeating what works until it becomes routine.

The three ways are linked. Flow without feedback sends work faster into a system that cannot tell whether the work is correct. Feedback without learning produces alarms that people silence rather than fix. Learning without flow produces lessons that never reach the people who need them because the work moves too slowly for changes to matter. The strongest improvements usually come from working on all three together.

## The First Way: Flow

### What flow means

Flow describes how smoothly work moves through a system. In a healthy flow, each step hands its output to the next step without a long wait. The work is also divided into pieces small enough that a problem in one piece does not block everything behind it. Flow is measured in time: how long it takes from the moment a request is accepted to the moment its result is in use.

Two things usually slow flow down. The first is waiting, often in a queue in front of a busy person or a shared resource. The second is large batches. A batch of work that is too large takes a long time to finish, and any error in it is hard to find. Reducing batch size and removing waiting are the two most common ways to improve flow.

### A non-software example

Consider a neighborhood bakery. Dough is mixed, shaped, proofed, baked, cooled, and boxed. Suppose the oven is the slowest step, and the shaping station keeps producing loaves faster than the oven can bake them. The loaves pile up on a rack, and by the time they reach the oven, some have over-proofed. The bakery could hire more shapers, but that would only make the pile bigger. The useful change is to match the shaping rate to the oven's capacity and to bring the bottleneck into view, so everyone can see where the wait is.

What to watch for: a pile in front of the slowest step, and a long time between mixing and boxing even when each step is quick. In a software team, the same pattern shows up as tickets that sit in a review column for a week, or as a release that waits for a single approver.

## The Second Way: Feedback

### What feedback means

Feedback is information that returns from a later stage of the process to an earlier one, so the earlier stage can adjust. In a healthy system, feedback arrives fast enough to matter, is specific enough to act on, and reaches the people who have the authority and the knowledge to change what went wrong. Feedback is measured in the time between a problem occurring and someone acting on it.

Feedback fails in familiar ways. The signal may arrive too late, as when a problem is discovered in a monthly report. It may be too vague, as when an alarm says "something is wrong." It may reach people who cannot fix it, as when an operations alert goes to a team that has no access to the code. Or it may be ignored because the people receiving it are overloaded, so alerts become background noise.

### A non-software example

Consider a teacher who gives a short exit ticket at the end of each lesson: three questions that show whether students understood the material. The teacher reads the answers that evening, notices that most students confused two related terms, and opens the next lesson by comparing them. The feedback is quick, it is specific, and it reaches the person who can act on it. Compare that with a teacher who waits for the end-of-term exam. The same misunderstanding would be found months later, when it is harder to correct.

What to watch for: how long the signal takes to arrive, whether the signal says what to fix, and whether the person who receives it can act. In a software context, the same questions apply to test results, error logs, performance dashboards, and user reports.

## The Third Way: Continual Learning

### What continual learning means

Continual learning is the habit of improving the system through experiments, reflection, and repetition. It does two things at once. It makes the organization willing to take a small, controlled risk to find out whether a change helps. It also makes the organization willing to look honestly at failures without searching for someone to blame, so the lesson spreads rather than being hidden.

The third way is often the hardest to see, because it does not produce an immediate output. It shows up in the way a team talks after a problem. A team that asks what allowed the problem to happen, and what would make it less likely next time, is practicing continual learning. A team that asks who caused it is usually practicing something else.

Repetition matters too. A lesson learned once is fragile. A practice repeated until it is automatic is durable. Good teams deliberately practice the skills they will need under pressure, so the response is routine when a real incident happens.

### A non-software example

Consider a volleyball team that reviews game video after each match. The coach notices that the team loses points on the same kind of serve reception. Rather than blaming one player, the coach designs a drill that repeats that exact situation many times in practice. The team tries a new positioning rule in the next match, watches the video again, and keeps the rule only if it helps. Over a season, the team builds a set of tested habits, and those habits become automatic under match pressure.

What to watch for: whether the team looks at failures as information, whether it changes something specific in response, and whether it checks the result. A learning team also shares what it learned, so other players can use it.

## How the Three Ways Connect

Return to the bakery and the volleyball team. In the bakery, a pile of loaves signaled a flow problem, and the feedback was visible to everyone. In the volleyball example, the video review was feedback, and the drill was the learning. The two examples show the same pattern in different settings. Flow determines how fast work reaches the point where a problem can be seen. Feedback determines whether the problem is seen in time. Learning determines whether the next version of the process is better than the last.

When you read the Discussion 1 chapters, look for places where a team has one of the three ways working and another missing. The reading depends on that imbalance, and noticing it will make the reading more useful.

## Three Questions for the Discussion 1 Reading

Bring these questions into the reading. Each one asks you to test the three ways against what you see in the chapters, rather than to recall plot details.

1. **Flow.** Where does work wait in the first six chapters, and what does the waiting cost the people involved? Pick one wait and describe what would have to change for it to shorten, without making the change larger.
2. **Feedback.** Which signal in these chapters arrives too late, or reaches someone who cannot act on it? What would the team have needed to know, and when, to respond earlier?
3. **Learning.** When something goes wrong in these chapters, does the response focus on finding a cause or on finding a person? What would a team that practices continual learning do differently in the same situation?

Keep notes on the page numbers or sections that support each answer. Strong contributions to the discussion tie a claim to a specific moment in the reading and explain how it connects to one of the three ways.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up project. A regional food bank runs a small web application called PantryPal, which volunteers use to sign up for shifts at its warehouse. The volunteer coordinator, a part-time developer, and a warehouse supervisor maintain it. Recently, volunteers have reported that the sign-up page sometimes shows a shift as open after it has filled. The coordinator wants to understand why and how the team can prevent it.

Use the three ways as a checklist. Work through the steps on paper or in a notes file. You are practicing a way of thinking, not producing a graded result.

1. **Map the flow.** Write the path a shift sign-up takes, from the volunteer's click to the coordinator's confirmation email. Mark each step that can wait, such as a manual check of the shift count. Estimate the wait at each step. Identify the largest pile.
2. **Find the feedback.** List every signal the team gets about the sign-up path: error logs, the coordinator's inbox, the supervisor's daily count, and volunteer complaints. For each signal, note how long it takes to arrive and who receives it. Ask which signal would have shown the overbooking first.
3. **Name the learning.** Write one change the team could test, such as adding a check that rejects a sign-up when the shift is full at the moment of confirmation. Describe how the team would know the change worked, and how it would share the result with the other people who maintain the page.
4. **Check the three together.** Ask whether the change reduces a wait, shortens a feedback loop, or both. Ask whether the team would learn from the next overbooking, or whether it would only fix this one.

A reasonable outcome of this exercise is that the team realizes the check happens after the sign-up is recorded, so the signal arrives late and reaches a person who has no way to stop the sign-up. The team then considers a change that moves the check earlier and makes the result visible to the volunteer. Your own reasoning may differ. What matters is the sequence: find the flow, find the feedback, then decide what to learn and test.

## Security Considerations

The three ways apply to security as much as to speed. In flow, security checks are part of the work, not a stop sign at the end. A check that is automated and runs on every change does not hold work in a queue, and a check that must be manually scheduled creates a wait that pushes teams to skip it. In feedback, security signals are a form of feedback. Failed authentication attempts, unusual privilege use, and scanner findings are useful only if they reach someone who can act, and if the team treats them as signal rather than noise.

In continual learning, security incidents are one of the most important sources of improvement. A blameless review of an incident asks how a control failed, not who failed to follow a rule. Teams that blame individuals tend to hide problems, and hidden problems leave the same weakness in place. Common mistakes include silencing an alert because it is frequent, skipping a check because it slows the queue, and reviewing an incident without changing any control. Each of those weakens the system the three ways are meant to strengthen. This connects to PLO3.

## Real-World Context

The three ways appear in many industries, including manufacturing, healthcare, and logistics, because the same problems of waiting, late signals, and repeated mistakes occur in any system that delivers something to people. In software, the three ways are used to describe the work of delivery teams, platform teams, and operations groups. They are also used to judge whether a process is improving over time.

Some things have changed since the ideas were first popularized. Automation makes it practical to measure flow and feedback continuously, and modern tools can show a team exactly where work waits. Other things have not changed. People still wait in queues, signals still arrive late, and teams still have to decide whether to learn from a failure or hide it. The tools change how quickly those problems can be seen. They do not remove the need for a team to act on what it sees.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Treating the three ways as a checklist of tools | The ways describe how work moves and how people respond to it. A tool is only useful if it changes flow, feedback, or learning. | For each tool, name which way it affects and how you would measure the change. |
| Reading the book only for the plot | The framework is the reason the story is included. Readers who track only events miss the patterns the course uses. | Note, for each chapter, which way is working well and which is missing. |
| Assuming more alerts means more feedback | Alerts that no one reads, or that go to the wrong team, add noise rather than information. | Ask who receives each signal, how fast, and what they are able to do about it. |
| Improving one way at the cost of the others | Faster flow without feedback sends defects downstream faster. Feedback without learning repeats the same alarms. | Check each proposed change against all three ways before deciding it is an improvement. |
| Looking for someone to blame after a failure | Blame hides the cause, which leaves the weakness in place for the next failure. | Ask what conditions allowed the failure, and what change would make it less likely. |

## Resources

- https://itrevolution.com/
- https://dora.dev/
- https://owasp.org/
- https://www.nist.gov/
- https://agilemanifesto.org/
