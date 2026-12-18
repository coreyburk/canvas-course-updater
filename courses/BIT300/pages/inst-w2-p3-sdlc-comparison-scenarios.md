---
template: instructor
title: Instructor Notes - Week 2 | Page 3 - Facilitating the SDLC Comparison Lab
week: Week 2 - SDLC and the Three Ways
---

## Learning Objectives

- State the purpose of the SDLC Comparison lab and the course outcomes it assesses (Outcomes 1 and 3).
- Describe the three scenario types and the constraints that point students toward each delivery model.
- Describe the features of strong reasoning in a comparison, without a model answer to match against.
- Identify common weak justifications and the question that corrects each one.
- Grade a comparison against the lab's own criteria without adding criteria the lab does not state.

## Key Teaching Points

- The lab assesses Outcomes 1 and 3. Outcome 3 is to analyze, compare, and contrast traditional deployment methods with the most common DevOps deployment methods. The lab's comparison and recommendation are the evidence for it.
- The lab asks for a comparison and a recommendation. A table on its own does not meet the lab.
- The three scenario types are a regulated system, a fast-moving app, and a high-uptime service. Each one pushes toward a different model, and each has trade-offs.
- A scenario can have more than one defensible answer. The grade depends on whether the reasoning uses the scenario's constraints, not on matching the instructor's preferred model.
- Strong reasoning names the constraints, maps each one to how a model handles it, states what the recommendation gives up, and says what would change the recommendation.
- A hybrid recommendation is acceptable when the reasoning says which parts of the process take which model, and why.
- Weak justifications rely on fashion ("Agile is modern"), on dismissal ("Waterfall is outdated"), or on a single tool or practice ("DevOps solves everything").
- The lab is not a recall test. Definitions support the reasoning. They are not the grade.
- Grade against the lab's criteria as written in the assignment. Do not add word counts, extra sections, or a point scale that the lab does not state.

## Lecture Content: Purpose of the Lab

The lab teaches a habit that the course returns to in Week 10, when the decision memo adds cost and governance to the same question. The habit is matching a delivery model to the constraints of a real situation, and being able to say what the choice costs.

Students often read the lab as a worksheet that checks whether they learned the definitions. Correct that early. The definitions come from the reading and the Week 2 framing. The lab asks what a delivery model does to a particular organization, and whether the organization can live with the result.

> **Teaching note:** Ask students to state the recommendation for their scenario in one sentence before they write anything else. A student who cannot do that has not yet made a decision, and the rest of the comparison will read as description.

## Lecture Content: The Three Scenario Types

The lab uses three scenario types. The descriptions here identify the constraints each scenario type presents. They are not answers.

**Regulated system.** An organization must follow documented approvals and keep records that show each change was reviewed. A government compliance system is the classic case. The constraints that matter are change approval, audit trail, fixed requirements, and evidence of testing. Students usually see Waterfall-style gates as the natural fit. The better answers notice that automation can produce the evidence the regulator asks for, so a regulated organization can still use iterative build and automated pipelines inside its gates. The question to press on is who approves each change and what evidence exists when the approval happens.

**Fast-moving app.** A small team builds a mobile app for users it does not yet understand well. Requirements change often, and feedback from real users is more valuable than a long specification. The constraints that matter are uncertain requirements, frequent change, and the value of early user feedback. Students usually see Agile as the natural fit. The better answers add that Agile needs a release path that works, or the team produces working code that never reaches users. Ask what happens after the sprint ends.

**High-uptime service.** An online store or similar service is expected to stay available, and outages cost money and trust. Changes are frequent, and a bad release affects customers within minutes. The constraints that matter are the uptime target, the cost of an outage, change frequency, and the need to detect and recover quickly. Students usually see DevOps as the natural fit. The better answers name a measurable uptime target and explain how the team would know it was missing that target. A development-only view misses the operations constraint completely.

> **Teaching note:** Do not present the scenario types as a sorting exercise with one correct label each. Present them as sets of constraints. A student who names the constraints and reasons from them has done the lab, even if the label differs from the one you expected.

## Lecture Content: What Strong Reasoning Looks Like

Describe the features of strong reasoning rather than a correct answer. A strong comparison usually does these things:

- **Names the constraints from the scenario.** The first sentence of each justification says which fact in the scenario drives the choice, such as a regulator, a release frequency, or a stated uptime target.
- **Maps each constraint to model behavior.** It explains how a model handles that constraint, for example how feedback timing differs, how large the release batches are, or where approval gates sit.
- **States the cost of the recommendation.** It says what the chosen approach gives up, such as speed, flexibility, or documentation effort, and who bears that cost.
- **Says what would change the answer.** It names one or two facts that would make the recommendation wrong.
- **Uses terms correctly.** It defines a term when it first uses it and does not treat "DevOps" as a tool or a job title.

> **Teaching note:** A comparison that recommends a hybrid can be strong or weak. It is strong when each part of the process is assigned to a model and the assignment follows from a constraint. It is weak when "use both" appears with no assignment at all.

## Lecture Content: Common Weak Justifications

The table below lists justifications that appear often and the question that moves a student from each one to stronger reasoning. Use the questions in feedback and in class.

| Weak justification | Why it is weak | Question to ask |
|---|---|---|
| "Agile is newer, so it is better." | Age is not a constraint. The argument ignores the scenario. | What in this scenario makes early user feedback valuable? |
| "Waterfall is outdated." | Ignores regulation, fixed scope, and contracts. | What does the regulator or contract require, and where would the evidence come from? |
| "DevOps solves everything." | No cost, staffing, or skills are named. | Who runs the pipeline, and who is called when it fails? |
| "The team can just do both." | No ordering, no assignment, and no governance. | Which steps stay manual, which become automated, and which need approval? |
| A restatement of the scenario with no analysis. | Summary, not evaluation. | What would have to be true for your recommendation to be wrong? |
| A recommendation with no trade-off. | Every choice has a cost, and the student has not named it. | What does this option give up, and who pays for that? |
| Definitions copied from the reading. | Recall, not reasoning. | How does this definition change what the team does during a release? |

## Lecture Content: Grading Against the Lab's Own Criteria

Grade against the criteria stated in the assignment description. This page does not define a rubric, and graders should not invent one.

**Process:**

- Read the assignment description and list its criteria before you read any submission.
- Score each submission against each stated criterion. Mark a criterion as missing when the submission does not address it.
- Write comments that tie to the criterion text. A comment such as "this does not show the constraint for the regulated scenario" is more useful than "weak."
- Do not add criteria such as length or formatting unless the lab states them.

**Calibration:** before grading the full set, have two readings of three or four submissions, one strong and one weak. Discuss where your scores differ. Differences usually come from what counts as evidence, and that is worth settling before the rest of the set is graded.

> **Teaching note:** Partial credit should follow the lab's own wording. If the lab asks for three scenarios and a submission covers two, the missing one is a gap in the lab requirements, not a reason to lower the score on the other two.

## Classroom Exercises

**Exercise 1: Constraint sort.** Give students six short constraint cards, such as regulation, change frequency, uptime target, team size, budget, and skills. Ask them to match each card to a model and say why. Expected answer: regulation and documented approvals point toward phased gates. Change frequency and uncertain requirements point toward Agile. The uptime target points toward DevOps practice, because operations is part of the constraint. The point to draw out is that one constraint can point in more than one direction.

**Exercise 2: Weak-justification repair.** Put three weak sentences from the table on the board. Ask students to rewrite each one so it names a fact from a scenario. Expected answer: each rewrite names a specific scenario constraint and says how a model handles it. The point to draw out is that a stronger justification is usually a more specific sentence, not a longer one.

**Exercise 3: Calibration on two comparisons.** Use two instructor-written comparisons, one strong and one weak, and ask students to score them against the lab criteria. Expected answer: students agree on which criteria are met and disagree on whether a thin argument counts as evidence. The point to draw out is what counts as evidence in an operations decision.

## Lab Setup and Scaffolding

- **Prerequisites:** the SDLC models topic earlier this week and this week's reading. Week 1 Systems Setup is not required for this lab.
- **Environment:** none. The lab is a written comparison.
- **Expected trouble spot:** over-long writing with no recommendation. Fix it by requiring the one-sentence recommendation first, as described above.
- **Expected trouble spot:** claims about cost or vendor features that the student cannot support. Fix it by asking for a source or by asking the student to say the claim is an assumption.
- **Expected trouble spot:** submissions generated with an AI tool. Handle them with the same approach used for discussion posts. Check the submission against the scenario and ask the student to explain a specific choice.
- **Scaffolding:** a list of the common constraints (regulation, change frequency, uptime target, team size, budget, skills) is enough. If the assignment includes a template, use it as written.

## Dependencies and Interactions

- Builds on the SDLC models topic earlier this week, which sets out Waterfall, Agile, and the gap for operations.
- Feeds the Week 10 decision memo, which asks the same question with cost and governance added. The vocabulary here should carry forward unchanged.
- The high-uptime scenario depends on operations concerns: monitoring, rollback, and who is on call. Those concerns return in the later monitoring and deployment labs.
- No infrastructure dependency.

## Security Considerations

- **Regulated scenarios name controls.** Change approval, separation of duties, and audit records are security controls, not paperwork. Reward students who say what each control protects. This maps to PLO3, and the governance link is assessed in Week 10 under PLO5.
- **Reject recommendations that remove approvals to hit a date.** A recommendation that speeds delivery by dropping review should be marked down for the missing control, even when the speed argument is strong.
- **Scenarios stay fictional.** Students should not use workplace systems, real company names, or real architecture details in the comparison.
- **Data rule for AI tools.** The lab is individual work. Students should not paste workplace or institutional material into an AI tool to draft the comparison.

## Modern Context

Hybrid delivery is the norm in larger organizations. Most regulated organizations now automate parts of their change evidence, so the question is not whether to have approvals but where the approval record comes from. Agile and DevOps are the common vocabulary in job postings and team practice. Phased approaches remain in use where requirements are fixed or regulated.

What has changed is that automation can produce evidence as a side effect of delivery. Pipelines record test results and approvals, so compliance evidence can come from the delivery system. What has not changed is the need to say who owns the decision and what it costs.

## What's Current

- **Hybrid delivery (ongoing):** most organizations mix phase gates with iterative work. A recommendation should say which parts of the process take which model.
- **Automated change evidence:** pipelines record tests and approvals, so audit evidence can come from delivery tooling.
- **Measured uptime targets:** teams set service targets and measure them. A high-uptime answer should name a target and the measurement.

## Reference Links

- https://www.nist.gov/cyberframework (NIST Cybersecurity Framework, used later for governance)
- https://www.itrevolution.com/ (publisher of the course texts and DevOps resources)
- https://agilemanifesto.org/ (the Agile Manifesto)
