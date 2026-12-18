---
template: instructor
title: Instructor Notes - Week 2 | Page 1 - SDLC Models: Waterfall and Agile
week: Week 2 - SDLC and the Three Ways
---

## Learning Objectives

- Define the software development life cycle (SDLC) and name the stages that most delivery models share.
- Describe the Waterfall model's phases, the conditions where it fits, and the failure pattern that pushes teams away from it.
- Describe Agile's iterations and feedback loops, and state what Agile changed compared with Waterfall.
- Explain the gap Agile leaves for operations and how DevOps extends the Agile model to close it.
- Prepare students to apply the same model comparison to a scenario in the SDLC Comparison lab.

## Key Teaching Points

- The SDLC is the set of stages a change passes through, from identifying a need to retiring the system. Models differ in how they order and repeat those stages, not in whether the stages exist.
- Waterfall moves in sequential phases with a sign-off between each one. Its strength is predictability when requirements are fixed and documented. Its weakness is that testing and integration come late, when errors are most expensive to fix.
- Waterfall fits fixed scope, heavy documentation, and regulated work where a documented approval trail is required.
- Agile breaks work into short iterations, often one to three weeks, and aims for working software at the end of each one. User feedback arrives early enough to change direction.
- Agile changed the loop between customers and developers. Its core values do not, by themselves, change how software reaches production or who runs it there.
- The "wall of confusion" is the gap between the team that builds a system and the team that runs it. Agile can make development fast while deployment stays slow and manual.
- DevOps extends the Agile idea across that boundary. It treats building, testing, deploying, and monitoring as one flow with shared responsibility for the result.
- Neither model is right in every case. Students should defend a choice with the scenario's constraints, not with a preference for a model.
- Waterfall is not a synonym for bad process. Teams that follow it can deliver well when requirements really are stable.
- Operations is not a stage that appears at the end of an Agile sprint by default. Whether it is in the sprint depends on the team's definition of done.

## Lecture Content: The Software Development Life Cycle

The SDLC gives the course a shared vocabulary. A typical cycle covers planning and requirements, design, building, testing, deployment, operation, and maintenance through to retirement. Textbooks and organizations label these stages differently. Pick one set of labels for the course and use it on every page, so that a student comparing two models is comparing the same stages.

The useful question for every model is when each stage happens and how many times the cycle repeats. A model answers that with its ordering and its feedback loops. Once students see that, the difference between Waterfall and Agile stops being a list of buzzwords and becomes a question about timing.

> **Teaching note:** Students often assume the SDLC is a single correct sequence. Ask them to name a stage that a small team skips and say what risk the skip creates. This gets them thinking about stages as work that must happen somewhere, even when no one schedules it.

## Lecture Content: The Waterfall Model

Waterfall runs the stages in order. Requirements are gathered and documented first. Design follows, then implementation, then verification and testing, then deployment, and finally maintenance. Each phase closes with a review or sign-off before the next one starts. The name describes the flow: work moves down through the phases and does not normally flow back up.

Waterfall fits well when the requirements are stable, the scope is fixed under contract, the product is bound to hardware, or a regulator requires a documented record of each phase. A government compliance system is a common example. The approvals and documentation are part of what the organization is buying.

Waterfall fails when the requirements change, when users cannot describe what they need until they see something working, or when testing finds a serious problem after most of the budget is spent. The rework crosses back through earlier phases, schedules slip, and the team learns about defects at the point where they cost the most. Students should be able to explain this failure in their own words, using a concrete example of a requirement discovered wrong during testing.

> **Teaching note:** Royce's 1970 paper is often cited as the origin of the phased model, but it argued for iteration and for testing earlier than the simple sequence suggests. Students who read the model as a recipe for a single pass have missed that point.

## Lecture Content: The Agile Model

Agile emerged from a 2001 statement of values and principles, the Agile Manifesto. Its key ideas are short iterations, a prioritized list of work, working software at the end of each iteration, close collaboration with the customer, and a willingness to change plans as new information arrives. Scrum and Kanban are the common practices that teams use to put those ideas into routines.

Agile fits unclear requirements, products where users give feedback, and markets that change quickly. A startup building a mobile app is the usual example. The team can release a limited version, learn from users, and change direction within weeks rather than years.

Agile's typical limits matter for the rest of the course. A sprint can end with code that works in a development environment and still cannot reach production because nobody on the team owns the release. Many teams call themselves Agile while running two-week sprints that end in a batch handed to another group. The model does not require that handoff, but it does not prevent it either.

> **Teaching note:** Ask students to describe what their last sprint, or a team they have seen, actually delivered to production. The answers usually reveal whether deployment was part of the definition of done. That is the bridge to the next section.

## Lecture Content: The Gap Agile Leaves for Operations

Operations is the team that keeps systems running: provisioning servers, applying configuration, deploying releases, watching for failures, and responding to incidents. In a Waterfall project, operations often learns about a release at the end, when the deployment package arrives with little context. In an Agile project, the development team may release frequently, but the operations group may still be a separate queue that receives requests, applies them by hand, and pushes back on anything it did not expect.

This is the wall of confusion. The development side is measured on features delivered. The operations side is measured on stability. Each side optimizes its own number, and the change between them is where failures start. Dependencies that were never written down, configuration that differs between environments, and tests that never ran on production-like systems all live in that gap.

DevOps closes the gap by bringing operations into the flow earlier and by automating the steps that used to be manual. Deployment becomes a repeatable process, environments are described in code, and monitoring data flows back to the people who build the system. Shared responsibility for uptime means that the team that writes the change also cares whether it runs. The Week 2 lab asks students to place DevOps on the same timeline as Waterfall and Agile and to say what each step improved and what gap remained.

> **Teaching note:** Do not present DevOps as the final answer that replaces the other two. Present it as the model that addresses the gap Agile leaves. Some scenarios in the lab still favor a phased or hybrid approach, and students who learn "DevOps wins" will misjudge them.

## Classroom Exercises

**Exercise 1: Draw both models.** Draw Waterfall as a staircase that steps down through phases, and Agile as a repeating cycle of short iterations. Ask: "What happens in Waterfall if you discover that a requirement was wrong during testing?" Expected answer: the change crosses back through design and build, the schedule slips, and the cost of the defect rises. The point to draw out is that late discovery is expensive in any sequential model.

**Exercise 2: Who deploys?** Ask: "In Agile, who deploys the code to production? Is that part of the sprint?" Expected answer: responses differ. Some students say the development team, some say nobody on the team, and some say it depends. The point to draw out is the definition of done. If deployment is not in it, the sprint can end with code that is not delivered, and operations inherits the gap. This exercise sets up the Operations question in the Dev and Ops role-play later this week.

**Exercise 3: Why Waterfall lasted, and where it still fits.** Ask: "Why was Waterfall the dominant model for so long, and what kinds of projects might still benefit from it?" Expected answer: fixed contracts, procurement cycles, regulation, hardware dependencies, and the need for documented approvals. Accept any answer that names a real constraint and explains why the phased model handles it.

**Exercise 4: Why the Manifesto left out operations.** Ask: "The Agile Manifesto was written in 2001. Why do you think it did not address operations directly?" Expected answer: a reasoned guess. The Manifesto focused on developers and customers. Frequent production releases and automated infrastructure were not yet routine, so the gap was smaller in the teams it described. Accept any answer that ties the omission to the conditions of the time.

## Lab Setup and Scaffolding

- **Prerequisites:** students should have the Week 1 setup and the reading for Discussion 1 in progress. The SDLC Comparison lab needs no virtual machines, no accounts, and no software beyond a document editor.
- **Expected trouble spot:** students write comparison tables that list generic pros and cons for Waterfall and Agile, with no link to the scenario. Fix it by asking for one constraint from the scenario in each row of the table.
- **Expected trouble spot:** students recommend DevOps for every scenario. Fix it by asking what that recommendation gives up and what it would cost the organization to adopt.
- **Expected trouble spot:** students confuse "Agile" with "fast." Agile is about feedback and iteration. Speed follows only when the release path is also fast.
- **Scaffolding:** a short list of the constraints that usually drive a model choice (regulation, change frequency, uptime target, team size, staffing, budget, skills) is enough. Do not hand out a finished answer. Grade against the lab's own criteria only.

## Dependencies and Interactions

- This topic depends on the Week 1 course orientation, which set up the lab environment and the discussion format. It has no infrastructure dependency of its own.
- The idea of the wall of confusion sets up the Dev and Ops role-play later this week.
- The handoff problem in this topic is what the later manual-versus-automated and configuration labs address with automation and version-controlled definitions.
- The decision memo in Week 10 asks the same question as this lab, with cost and governance added. Plan the Week 2 vocabulary so students can carry it forward.
- Operations concerns in this topic affect infrastructure choices. Once students see deployment as a shared responsibility, the later pipeline and deployment labs make more sense.

## Security Considerations

- **Late security review is the Waterfall problem in security form.** A security review or penetration test held at the end finds defects when fixing them is most expensive and most disruptive. This maps to PLO3. Ask students where security work sits in each model and what happens when it is scheduled last.
- **Agile can skip security work silently.** If the definition of done does not include security checks, sprints can close with unreviewed changes. Ask students to name what their team's definition of done includes.
- **Approval trails are controls, not overhead.** In regulated scenarios, documented approvals and change records are the evidence that a change was reviewed. Governance content is assessed later under PLO5.
- **Common mistake to correct:** students propose removing approval steps to hit a delivery date. The correct answer names what the control protects and proposes a faster way to meet the control, not a way around it.
- **No credentials or real systems this week.** Keep scenarios fictional. Do not let students build scenarios from workplace systems with real names or addresses.

## Modern Context

Waterfall has not disappeared. It remains common in regulated programs, fixed-scope contracts, and hardware-bound projects, usually in a hybrid form that keeps phase gates and builds iteratively inside them. Agile became the default for most software product teams after 2001, and frameworks such as Scrum and Kanban are now standard vocabulary. DevOps practices, with automated pipelines and production feedback, became common in product teams from the late 2000s onward.

What has changed most is the tooling. Automated testing, infrastructure defined in code, and continuous delivery pipelines make the operations gap smaller in teams that adopt them. What has not changed is the underlying constraint: someone has to own whether a change is safe to run in production, and that question is still easy to skip.

## What's Current

- **Waterfall in regulated and fixed-scope work (ongoing):** still used where documented phases and approvals are required. Many programs combine phase gates with iterative building inside each gate.
- **Agile frameworks:** the Manifesto remains the reference. Teams adopt Scrum, Kanban, and scaled frameworks with varying fidelity to the original values.
- **DevOps delivery (late 2000s to present):** automated tests, pipelines, and production telemetry are a common baseline in product teams. Adoption varies widely between organizations.
- **Platform and reliability teams:** many organizations give operations expertise to a dedicated team that builds tools for product teams, instead of a separate release queue. The structures vary and change often.

## Reference Links

- https://agilemanifesto.org/ (the Agile Manifesto: values and principles)
- https://www.itrevolution.com/ (publisher of the course texts and DevOps community resources)
- https://www.nist.gov/cyberframework (NIST Cybersecurity Framework, used later for governance)
