---
template: instructor
title: Instructor Notes - Week 2 | Page 4 - The Dev and Ops Role-Play
week: Week 2 - SDLC and the Three Ways
---

## Learning Objectives

- Run the Dev and Ops role-play with clear roles, a fixed starting announcement, and a debrief that gets the most class time.
- Identify the questions Operations asks before a release and explain what each one protects.
- State what the Dev side and the Ops side should each learn from the exercise.
- Explain where Operations fits in an agile team and name at least three viable models, with the trade-off of each.
- Connect the role-play to the wall-of-confusion idea from the SDLC models topic.

## Key Teaching Points

- The role-play gives the class a concrete version of the wall of confusion, built around a request that sounds reasonable.
- The Dev team has a finished feature, a deadline, and a request to deploy. The Ops team has unanswered questions about dependencies, configuration, and testing.
- Neither side is the villain. Each is right about something, and each is missing something.
- Good Ops questions are specific: dependencies, configuration changes, test environment, rollback, and who is on call.
- A deployment changes a running system. It deserves the same care as a code change.
- The agile model does not say where Operations belongs. Teams answer that with structure, not slogans.
- Common models for Operations in agile teams are an embedded member, shared production ownership, a platform team, and operations criteria inside the definition of done. Each has a cost.
- The debrief is the lesson. Plan to spend more class time on the debrief than on the role-play itself.
- The point is not to decide who was right. The point is to find what the release process was missing.
- Keep the role-play fictional. Use the "Dev team" and "Ops team" labels, not names of real people or systems.

## Lecture Content: Setting Up the Role-Play

Divide the class into a Dev team and an Ops team. Small groups work well when the class is large. Give each team a short card before the scene starts.

**Dev card:** the team has finished a new feature. It is ready to ship, and leadership wants it live by the end of the week. The card states what the feature does, in one or two sentences, and that the team has tested the feature on its own machines.

**Ops card:** the team has a list of questions to ask before it agrees to deploy. The questions are the ones in the table below. The card also says that Ops is responsible for the system the feature will run on.

**Hidden card (instructor only):** give this card to the Dev team privately. It states that the feature needs a newer version of a shared library, and that a configuration file on the production host must change. Neither fact is in the Dev team's announcement. The Ops questions should be able to find this if the Dev team answers honestly.

Open with the Dev team's announcement, as written: the team finished the feature, here is the code, deploy it by the end of the week. The Ops team responds with questions. The Dev team answers from its card and, if it has the hidden card, must decide whether to reveal the dependency and the configuration change.

> **Teaching note:** Let the scene run for a short time, then stop it. The most useful moment is usually when the Ops team asks a question the Dev team cannot answer on the spot. Stop there and go to the debrief.

## Lecture Content: The Questions Operations Asks

The questions below are the ones the Ops card should contain. Each one protects against a specific kind of failure. Use the table during the debrief to show students that the questions are not obstruction. They are checks.

| Question | What it protects | What a good answer looks like |
|---|---|---|
| What dependencies does this need, and at what versions? | Missing or mismatched packages that break the release | A written list with versions and sources, stored with the code |
| What configuration changes does the release require? | Undocumented settings that cause outages or drift between environments | A written list of every change, kept in version control |
| Was it tested on a system that matches production? | Failures that only appear in production-like conditions | A named test environment and the test results from it |
| How do we roll back if it fails? | Damage that stays in place because no one can undo the change | A rollback step that has been written down and tried |
| Who is responsible if it fails after release? | Incidents with no owner | A named person or role, and a clear hand-off |
| Where do the credentials and secrets for this come from? | Secrets pasted into code, chat, or configuration files | A reference to a secret store, never the secret itself |

## Lecture Content: The Debrief

The debrief is where the lesson lands. Use the questions below in order, and let students answer before you do. Each one has an expected answer that you should draw out, not announce.

1. **What did the Ops team know that the Dev team did not?** Expected answer: production constraints, the configuration that is actually running, and past incidents with similar changes. The point to draw out is that the release process depends on knowledge that sits with the people who run the system.
2. **What did the Dev team assume?** Expected answer: that testing on its own machines was enough, that the configuration would be handled by someone else, and that deployment was a separate job. The point to draw out is the gap between "done" and "deployed."
3. **Where did the deadline come from?** Expected answer: a request without a shared definition of ready. The point to draw out is that a date does not make a release safe, and that the date should follow from a checklist, not replace one.
4. **What would have made the request safe in one step?** Expected answer: a shared checklist covering dependencies, configuration, tests, and rollback, or a repeatable deployment process that both teams can read. Accept any answer that moves the check earlier and makes it visible.
5. **Whose job is it to know the release is safe?** Expected answer: both teams, with a named owner for each part. The point to draw out is shared responsibility, which the DevOps model makes explicit.

**What the Dev side should learn:** deployment is part of delivering the feature. Record dependencies and configuration changes where Ops can read them. Test on conditions close to production. Say what has changed, not only what the feature does.

**What the Ops side should learn:** ask questions early and ask for information in a form that can be checked. Do not block a release without describing what would make it acceptable. Offer a path to yes, such as a checklist or a test that would satisfy the concern.

> **Teaching note:** Ask each team to name one concession it will make in a real project. Students who can name a concession have understood the exercise. Students who only name what the other team did wrong have not yet.

## Lecture Content: Where Operations Fits in an Agile Team

The Agile Manifesto does not assign Operations to a place in the team. Teams have answered the question in several ways, and each answer has a cost. Present these as options with trade-offs, not as a correct answer.

- **Embedded operations member.** An operations specialist sits in the team, joins planning, and reviews changes as they are built. The benefit is early input. The cost is that a single specialist can become a bottleneck or lose touch with the wider operations group.
- **Shared production ownership.** Every member of the team carries some responsibility for production, reads the monitoring data, and takes a share of on-call duty. The benefit is that the team that writes the change also feels the result. The cost is that it needs training, tooling, and a realistic on-call load.
- **Platform team.** A separate team builds the tooling, pipelines, and standard environments that product teams use. The benefit is consistency and less repeated work. The cost is that the platform team can become a new queue if product teams cannot serve themselves.
- **Operations criteria in the definition of done.** The team's definition of done requires that a change is deployable, monitored, and documented before the story is complete. The benefit is that the sprint cannot close on an undeployable change. The cost is that it adds work to every story and only works if the team agrees to it.

> **Teaching note:** Ask students which of these models their workplace uses, and what it costs them. Students who have worked in a queue-based operations group will recognize the wall of confusion in their own experience. Ask them what would have to change for the queue to disappear, and let the class debate the answer.

## Classroom Exercises

**Exercise 1: Run the role-play and the debrief.** Use the cards and the scene described above, then run the five debrief questions. Expected answer: the class arrives at a short release checklist that both teams would accept. The point to draw out is that the checklist is the output, not the argument.

**Exercise 2: Choose a model for Operations.** Put students in small groups. Ask each group to pick one of the four models for Operations in an agile team and defend the choice against a constraint, such as team size, uptime needs, or skills. Expected answer: groups choose different models for different constraints. The point to draw out is that the best model depends on the constraint, as it did in the SDLC Comparison scenarios.

**Exercise 3: Who deploys in Agile?** Return to the question from the SDLC models topic: in Agile, who deploys the code to production, and is that part of the sprint? Expected answer: students name the team, a separate group, or nobody, and the discussion surfaces whether deployment is in the definition of done. The point to draw out is that the answer is a team decision, and that the team should make it explicit.

## Lab Setup and Scaffolding

- **Prerequisites:** the SDLC models topic earlier this week. Students need the wall-of-confusion idea before the role-play. No environment, accounts, or software are needed.
- **Preparation:** write the Dev card, the Ops card, and the hidden card ahead of the session. Keep the hidden card private until the Dev team plays its role.
- **Expected trouble spot:** the scene turns into a joke, or the Ops team refuses everything. Fix it by giving each team a goal: Dev must get an agreed release path, and Ops must say what would make the release acceptable.
- **Expected trouble spot:** the Dev team ignores the questions. Fix it by asking the Dev team to answer each question with a yes, no, or "we do not know," which the Ops team then records.
- **Tool neutrality:** the role-play is tool-neutral by design. Name no deployment tool or course lab during the session.
- **Scaffolding:** the question table above is enough. Do not give students a finished checklist to copy. Let them build it during the debrief.

## Dependencies and Interactions

- Depends on the SDLC models topic, especially the wall-of-confusion idea and the definition-of-done question.
- The configuration-management labs later in the course take up the configuration question in this role-play and answer it with version-controlled definitions.
- The CI/CD and deployment-strategy labs later in the course automate the tests and rollback questions raised here.
- No infrastructure dependency.

## Security Considerations

- **The hidden configuration change is a security point.** Undocumented configuration is how debug settings, weak access rules, and credentials reach production. Use the hidden card to show why an undocumented change is a control failure, not only a process gap. This maps to PLO3.
- **Ask who can deploy and with which credentials.** The Ops questions should extend to access. Least privilege applies to the people and accounts that perform a release, not only to the application.
- **Do not paste real credentials into the role-play or into any shared chat.** If the scene needs a secret, the card names the secret store and the secret stays off the card.
- **A release without a tested rollback is an availability risk.** Students should treat the rollback question as a security control as well as an operations one.
- **Keep the scene fictional.** Do not use real company names, hostnames, or systems.

## Modern Context

The tension between development and operations has been described since the late 2000s. Today it is addressed through automated pipelines, infrastructure defined in code, and shared on-call duties, but the underlying questions have not changed. Someone still has to ask about dependencies, configuration, testing, rollback, and ownership.

Platform teams and reliability teams are common in larger organizations in the 2020s. Their structures vary widely, and job titles do not map cleanly onto the four models above.

## What's Current

- **Shared production ownership:** many product teams carry on-call duties, and the expectation that developers read production data is common.
- **Platform teams:** common in larger organizations. The scope and reporting lines differ from one organization to the next.
- **Definition of done (agile practice, ongoing):** many teams now include deployability and monitoring in it. The practice is not universal.

## Reference Links

- https://agilemanifesto.org/ (the Agile Manifesto)
- https://www.itrevolution.com/ (publisher of the course texts and DevOps resources)
- https://www.nist.gov/cyberframework (NIST Cybersecurity Framework, used later for governance)
