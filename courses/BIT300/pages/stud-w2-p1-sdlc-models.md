---
template: page-f2
title: Week 2 | Page 1 - SDLC Models: Waterfall, Agile, and DevOps
week: Week 2 - SDLC and the Three Ways
---

## Learning Objectives

- Name the phases of the software development life cycle (SDLC) and describe what each phase produces.
- Explain how the Waterfall model sequences work, and identify the conditions where its strengths matter and where its weaknesses appear.
- Describe how Agile organizes delivery into short iterations, and what it improved over Waterfall.
- Identify the gap that remains when operations is left out of a development model, and explain how DevOps closes that gap.
- Compare Waterfall, Agile, and DevOps across at least five dimensions, including where security gates sit in each.

## Why This Matters

Every change to a piece of software, from a one-line fix to a new product, passes through a life cycle: someone decides it is needed, someone builds it, someone tests it, and someone runs it for real users. The model a team follows decides how those steps are ordered, when feedback arrives, who makes the release decision, and what counts as "done." Those choices shape cost, quality, and how quickly a team can respond when something goes wrong.

Lab 2.1: SDLC Comparison asks you to compare these models and reason about how they fit different situations. This page gives you the vocabulary, the comparison dimensions, and a worked example on a made-up project so you can do that reasoning yourself. It does not reach conclusions for the lab's scenarios. The Discussion 1 reading uses the same vocabulary, so the terms you learn here will appear again when you read.

## The Software Development Life Cycle

### The common phases

Most SDLC descriptions name the same core phases, although teams differ in how many they list and what they call them:

- **Planning.** The team decides what problem the software should solve, who it is for, and what it will cost. The output is a scope statement or a backlog of goals.
- **Requirements analysis.** The team turns goals into specific needs: what users must be able to do, what data must be kept, and what rules apply. The output is a requirements list, sometimes with acceptance criteria.
- **Design.** The team decides how the system will be structured. Design covers the components, the data model, the interfaces between parts, and the infrastructure they run on. The output is a set of design documents or diagrams.
- **Implementation.** Developers write the code and configuration. The output is a version of the software that can be built.
- **Testing.** The team checks the software against the requirements. Testing includes unit tests, integration tests, user acceptance tests, and checks for performance and security. The output is a record of what passed, what failed, and what was accepted.
- **Deployment.** The software is installed in the environment where real users will use it. The output is a running service.
- **Maintenance and operations.** The service is monitored, patched, and changed over its life. Problems found in production create new work that flows back into planning or implementation.

The last phase is the one that many older models treated as an afterthought. As you read the sections below, notice how much of the model each approach gives to operations and how often the output of production feeds back into earlier work.

### Why the model matters more than the list

The phase list alone does not say how a team behaves. The model answers three questions. First, does the team move through the phases once, in order, or many times in small loops? Second, when does the team learn that something is wrong? Third, who decides that a change is ready to reach users? Two teams can use the same phase names and get very different results because they answer those questions differently.

## Waterfall

### What Waterfall is

The Waterfall model describes development as a sequence of phases, where each phase finishes before the next one starts. Requirements are gathered and approved first. Design begins only after requirements are signed off. Implementation begins after design is approved, and testing begins after implementation is complete. The name comes from the picture people draw: each phase sits below the one before it, like water falling down a set of steps.

The model is often traced to a 1970 paper by Winston Royce, although that paper described the risks of a simple linear approach and recommended iteration and early testing. Many organizations later adopted a simplified sequential form, which is what most people mean when they say Waterfall today.

### Strengths of Waterfall

Waterfall has real strengths, and they explain why it is still used:

- **Clear documentation.** Each phase produces a written artifact, so a new team member can read the requirements and design before touching the code.
- **Predictable scope and budget.** When requirements are fixed up front, the team can estimate cost and schedule with more confidence.
- **Audit trail.** Sign-offs at each phase give regulators and auditors a clear record of who approved what and when.
- **Suitability for stable domains.** When the rules do not change much, such as a set of legal calculations that a regulator defines, locking requirements early is a reasonable choice.

### Where Waterfall breaks

The weaknesses of Waterfall come from the same sequencing that gives it strengths. Consider a general scenario. A team spends several months writing detailed requirements for a records system. The design is approved, and development takes most of a year. Only when testing begins does someone realize that a key requirement misreads how the organization handles retention periods. Fixing it means revisiting design, changing code across several components, and retesting everything that depends on them. The cost of the error grows with every phase the mistake passes through.

Four problems follow from that pattern:

- **Late feedback.** Users see working software only near the end, so misunderstandings surface when they are most expensive to fix.
- **Rigid requirements.** The world changes during a long project. A competitor launches a feature, a law changes, or users ask for something different. Waterfall treats those changes as exceptions to be managed rather than as normal input.
- **Integration risk.** Components built in isolation often fail when they meet for the first time during the testing phase.
- **Deployment as an event.** Release is a single large step at the end. A large release is hard to test completely and hard to roll back.

Waterfall does not fail because its authors were careless. It fails when the cost of change is high and the requirements are not stable, which describes many software projects.

## Agile

### Iterations and working software

Agile is an umbrella term for approaches that deliver software in short cycles, usually called iterations or sprints. A sprint commonly lasts one to four weeks. At the end of each sprint, the team aims to have working software that it can show to the people who will use it. Planning, design, building, and testing happen within each cycle rather than in separate, sequential stages. The team then uses what it learned to plan the next cycle.

The Agile Manifesto, written in 2001 by a group of software practitioners, states four value preferences and twelve principles. The values favor individuals and interactions, working software, collaboration with customers, and responding to change, in each case over the more rigid alternative. The principles stress frequent delivery of working software, close cooperation between business and developers, and regular reflection on how to work better. You do not need to memorize the document. The important idea is that the team treats feedback from working software as the main source of direction.

### What Agile improved

Agile addressed several specific weaknesses of Waterfall:

- **Feedback arrives early.** Working software is shown at the end of each iteration, so a misunderstanding is found in weeks rather than in months.
- **Requirements can change.** The backlog is reordered as the team learns. A change in priority is an ordinary event, not a formal exception.
- **Risk is reduced in small pieces.** Each iteration is a small batch of work. A bad iteration costs less than a bad release.
- **Customers stay involved.** A product owner or representative reviews progress regularly, so the team builds what the customer needs rather than what was described in a document long ago.

These improvements are large, and many teams that adopted Agile saw real gains in responsiveness and in the quality of what they built.

### What Agile leaves out

Agile is organized around the development team. Its ceremonies, such as sprint planning, daily check-ins, reviews, and retrospectives, are designed to coordinate people who build the product. The definition of "done" in many Agile teams means the code is complete and tested in a development or test environment. Who deploys that code to production, how the production environment is configured, and how the service is monitored after release are often outside the sprint.

That is the gap. A team can produce a finished, tested feature every two weeks and still wait several weeks for a release, because the deployment step belongs to a separate group that has its own approval process, its own schedule, and its own priorities. The feature is "done" from the developers' view and "not released" from the user's view. The gap is not a failure of Agile teams. It reflects the fact that Agile, as originally described, did not define how deployment and operations work together with development.

## DevOps and the Operations Gap

### The wall between build and run

Many organizations have a structure that separates the people who build software from the people who run it. Developers are measured on delivering new features. Operations staff are measured on keeping services stable. Each group has a reasonable goal, and each can see the other as the source of delay. Developers see approval steps and release freezes as obstacles. Operations staff see rushed changes, poor documentation, and configuration surprises as the source of outages.

The term DevOps came into common use around 2009 as a name for practices that bring these two groups into a shared process. It is not a job title or a product, and it does not describe one specific tool. It describes a set of working practices in which development and operations share goals, share feedback, and automate the steps between building and running software.

### How DevOps closes the gap

DevOps extends the Agile idea of short feedback loops past the point of deployment. In a typical DevOps approach:

- **Changes move in small batches.** Developers merge small changes often, so each change is easy to understand and easy to reverse.
- **Testing is automated and runs on every change.** Failing tests stop a change before it reaches users.
- **Deployment is automated and repeatable.** The same steps run every time, so a release is not a special event that depends on one person's memory.
- **Configuration is version controlled.** Infrastructure and settings are written as files and reviewed the same way application code is reviewed.
- **Monitoring feeds back to the team that made the change.** Errors and performance problems in production reach the people who can fix them quickly.

The result is that the path from a committed change to a running service becomes short and visible. The team can measure it, and it can improve it.

### What DevOps does not mean

DevOps is often misunderstood as a list of tools. A team can install a build server, a container platform, and a monitoring system and still have a Waterfall process with a new name, because the approval steps, the separate teams, and the late feedback remain. Tools make DevOps practices possible, but they do not create shared responsibility by themselves. Another common mistake is to believe that DevOps removes controls. Good DevOps replaces slow, manual controls with fast, automated ones, and it keeps the controls.

## Comparison: Waterfall, Agile, and DevOps

The table below compares the three models across seven dimensions. Each cell describes a typical tendency. Real teams blend these approaches, and the label "Agile" or "DevOps" on a team does not guarantee any particular cell.

| Dimension | Waterfall | Agile | DevOps |
|---|---|---|---|
| Requirements | Gathered and approved before design; changes are formal exceptions | Refined continuously through a prioritized backlog | Refined as in Agile, with operational needs (uptime, recovery) included as requirements |
| Feedback | Mostly at the end, when users first see working software | Each iteration, from working software shown to stakeholders | Continuous, from automated tests, deployments, and production monitoring |
| Testing | Large test phase near the end | Tests written and run within each iteration | Automated tests run on every change |
| Release frequency | Rare; often one large release per project or major version | Often one release per iteration or less often | Frequent; small releases can occur many times a day |
| Who owns deployment | A separate release or operations group, late in the project | Often outside the sprint, with a separate group | Shared; the team that builds the change participates in running it |
| Risk handling | Managed through upfront analysis and phase sign-offs | Managed through small batches and early feedback | Managed through small changes, automated checks, and fast rollback |
| Security gates | Reviews at phase boundaries, often late | Security acceptance criteria and checks within each iteration | Automated checks in the pipeline, plus policy gates before deployment |

Two patterns stand out. First, the distance between "code is done" and "users have it" shrinks as you move from left to right. Second, the number of checks does not necessarily fall. In DevOps, checks often run more often, but each check is automated and cheap to repeat.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up project. A community sailing club runs a small web application called Tidewater Booking, which lets members reserve time on the club's two boats. The team is three people: a product lead, a developer, and an operations volunteer who manages the club's single virtual server. The team wants to add one feature: members can cancel a reservation up to two hours before the slot starts.

Follow the steps below. Each step asks a question about the model, not about a graded lab.

1. **Trace the planning and requirements.** Write the requirement in one sentence: "A member can cancel a reservation more than two hours before its start time, and the boat slot becomes available to others." Add one question the team must answer, such as what happens to a reservation made less than two hours before the start.
2. **Trace the design and implementation.** Sketch the change. It touches the booking table, a cancellation endpoint, and a notification email. Note which parts depend on the others.
3. **Trace the testing.** List three checks: a cancellation inside the window is refused, a cancellation outside the window frees the slot, and a notification is sent once. Ask: when does the team first run these checks?
4. **Trace the release.** Ask who clicks "deploy," how long the change waits, and what the team does if members report a problem on the first evening.

Now trace the same feature through the three models.

- **Waterfall.** The requirement is written and signed off in the first month. Design follows. The developer builds the feature over several weeks. Testing happens after the whole booking system is finished. The operations volunteer installs the new version during a planned maintenance window. If the two-hour rule was misunderstood, the club learns about it only after members complain.
- **Agile.** The requirement becomes a backlog item. The developer builds and tests the feature within a two-week sprint, and the product lead reviews it at the end of the sprint. The feature is "done" in the sprint. The operations volunteer deploys it later, when the club's schedule allows. The misunderstanding about the two-hour rule may be caught in the review, but the feature still waits for deployment.
- **DevOps.** The developer adds automated tests for the three checks, and every change runs them before merge. The change is deployed with the same scripted steps used for every release. The operations volunteer watches the cancellation logs and error rate for the first hours after release. If something is wrong, the developer sees the error in the same system used for the change, and the rollback is a scripted step rather than a manual rebuild.

Notice what changed. The requirement was the same in all three versions. The difference was when the team learned whether it was right, and who was responsible for getting the change to members.

## Security Considerations

Security work must happen somewhere in each model. The question is where, and how long it takes to learn that a control was missed.

- **Waterfall.** Security requirements are written during requirements analysis, and a security review usually happens at the design sign-off. Penetration testing and vulnerability review often happen near the end, just before release. A flaw found then is expensive to fix, and teams under schedule pressure may accept a known risk rather than delay the release.
- **Agile.** Security is handled as part of the work. The team can add threat modeling to planning, write security acceptance criteria into each backlog item, and run security tests within each iteration. The gap is deployment. A feature can pass every sprint review and still reach production with a misconfigured server, an exposed administrative port, or a credential stored in a file.
- **DevOps.** Security checks run in the pipeline on every change. Common examples are dependency scanning (checking libraries for known vulnerabilities), secret scanning (finding credentials committed by mistake), static analysis of the code, and scanning of built container images. Policy gates can block a deployment that fails a check. Deployment credentials should follow least privilege, meaning the pipeline has only the permissions it needs, and every deployment should leave an audit record.

Common mistakes weaken the security gates in every model. A check that runs but whose failures are ignored is no better than no check. A gate that is a human sign-off with no written criteria becomes a rubber stamp. Storing a deployment key in the repository, as a convenience, defeats least privilege completely. These issues connect to PLO3.

## Real-World Context

Organizations still use all three approaches. Waterfall-style phases remain common where requirements are fixed by law or contract, where hardware and software are developed together, or where a formal audit trail is the main product. Agile is widely used for product teams that build and change applications. DevOps practices, including continuous integration, automated deployment, and production monitoring, are common in companies that run web services and need to release changes often.

Some things change as a team moves from one model to another. Release frequency, tooling, and the size of each change tend to change. Other things stay the same. Requirements still need to be understood. Testing still needs to be done. Someone still has to decide what "done" means and accept the risk of a release. A team that changes its tools without changing its shared goals usually keeps the same problems.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Treating "Agile" as the same thing as fast delivery | Agile describes how work is organized in iterations. A team can be Agile and still release once a quarter. | Ask when a finished feature reaches users, and measure that delay, not only sprint velocity. |
| Calling Waterfall "bad" without context | Waterfall suits fixed requirements and regulated work. Judging it only by its weaknesses misses why it is used. | Name the conditions under which the model's strengths matter, then name where its weaknesses appear. |
| Equating DevOps with a toolset | Tools do not change how teams share responsibility. A new tool on an old process keeps the old problems. | Describe the shared goals, the feedback loop, and the approval steps, then ask which of them changed. |
| Placing security only at the end | Late security reviews find expensive problems and create pressure to accept risk. | Name at least one security check in each stage of the model and say when it runs. |
| Ignoring operations in a development model | A feature that is "done" but not deployed has not reached users, and its risk is still unmanaged. | Trace the path from a committed change to a running service, and name who owns each step. |

## Resources

- https://agilemanifesto.org/
- https://www.scrum.org/
- https://dora.dev/
- https://owasp.org/
- https://www.nist.gov/
