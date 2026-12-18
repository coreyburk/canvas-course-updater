---
template: instructor
title: Instructor Notes - Week 1 | Page 2 - DevOps Fundamentals and the Dev-Ops Tension
week: Week 1 - Foundations and Setup
---

## Learning Objectives

- Explain, in plain terms, why development and operations teams pull against each other, and why that pull slows delivery.
- Sort common DevOps tools into their toolchain categories and name the course tool for each category.
- Distinguish Continuous Delivery from Continuous Deployment by the release decision, not by the pipeline.
- Run the "wall of confusion" discussion so students reach the tension and the shared-goal answer without being led to it.
- Introduce The Phoenix Project reading as a tool for thinking about the tension, without summarizing the book.

## Key Teaching Points

- DevOps is a set of practices and a shared goal: shorten the time from a change to production while keeping the system reliable. It is not a job title or a single product.
- Development is rewarded for change. Operations is rewarded for stability. Both incentives are reasonable, and the conflict between them is the problem to solve.
- Slow, batched releases are the usual symptom. Small, frequent, automated releases are the usual cure.
- The toolchain has categories: coding, building, testing, releasing, configuring, and monitoring. A tool is an example of a category, not the category itself.
- Continuous Delivery means every change can reach production on demand. Continuous Deployment means every change that passes the pipeline reaches production automatically.
- The Continuous Delivery and Continuous Deployment difference is the release decision. The pipeline can be identical in both.
- The "wall of confusion" describes a handoff that causes blame and delay. Name the handoff, not the people.
- The infinity loop shows DevOps as a cycle. Feedback from Operate and Monitor returns to Plan.
- The DevOps Fundamentals quiz checks definitions, categories, and the delivery distinction. Give it after the reading and the lecture.

## Lecture Content: Why DevOps Exists

Start with the question students already know the answer to. A developer finishes a feature and wants it live. An operations engineer is responsible for the system that runs it, and that engineer has been paged at night by changes that broke things. Both are doing their jobs. Neither is wrong about the risk, and neither has a reason to care about the other's goal. Development measures success by features shipped. Operations measures success by uptime. A change that helps one can hurt the other.

Explain that the real cost is time. When releases happen rarely, each release is large. Large releases are hard to test, hard to roll back, and hard to diagnose when they fail. The team then delays releases to reduce risk, which makes each release larger. That loop is the origin of much of the friction.

DevOps is the attempt to break that loop. It works through three kinds of change: shared responsibility for the system from design to running, automation of the steps that used to depend on one person, and short feedback so problems surface while they are small. Tools support those changes. They do not replace them.

> **Teaching note:** Students often leave the first session believing DevOps means "install Jenkins and Docker." Correct that early. Ask which team in their own experience owned a production failure and whether that team could have prevented it.

## Lecture Content: The Toolchain Categories

Present the toolchain as six categories. Each category answers a question about the path from a change to a running system. The course tools are examples of each category.

| Category | Question it answers | Examples used in this course |
|---|---|---|
| Coding | Where does the change live, and who reviewed it? | Git, GitHub |
| Building | Can the code be turned into a runnable artifact automatically? | Jenkins, GitHub Actions, Docker images |
| Testing | Does the change behave as expected before anyone sees it? | pytest suites run in the pipeline |
| Releasing | How does a tested artifact get to users, and who decides? | Pipeline deploy stages, release gates |
| Configuring | How is a server or service set to a known state? | Ansible |
| Monitoring | How does the team learn the system is failing? | Zabbix |

OpenTofu also sits in the configuring and provisioning space. It is taught in Week 6 and belongs to the same discussion. Terraform is the same language and appears in job postings, so name both when the tool comes up.

> **Teaching note:** Do not let the table become a shopping list. Ask students which category a tool they already know belongs to, and why. A student who can place a new tool in a category can learn the tool later.

## Lecture Content: Continuous Delivery versus Continuous Deployment

These two terms are easy to confuse because the pipeline looks the same in both. A change is built, tested, packaged, and staged. The difference is the last step.

- **Continuous Delivery:** every change is kept in a releasable state, and the team can release it to production at any time. A person decides when. Often a manual approval gate sits in front of production.
- **Continuous Deployment:** every change that passes the automated checks goes to production without a human release decision.

Both depend on the same prerequisites: automated tests, a pipeline that stops on failure, and a repeatable deploy. A team that cannot release on demand is not ready for either practice.

> **Teaching note:** The common mistake is to treat Continuous Deployment as the goal and Continuous Delivery as a lesser version. Neither is the goal. The goal is fast, safe change. Continuous Deployment is correct for some systems, and a gate is correct for others, and a regulated system may need the gate permanently. Ask students which one a bank's payment system should use, and why. Expect the answer to depend on the approval and audit requirements, which is the point.

## Lecture Content: Running the Wall of Confusion Discussion

The wall of confusion is the image of development throwing work over a wall to operations, and operations throwing problems back. Use it to start discussion, not to assign blame.

Run the discussion in three steps.

1. **Ask the opening question.** "What happens when developers want to ship fast, but operations wants stability?" Let students answer without correction for about five minutes. Write their answers on the board under two headings: what development wants and what operations wants.
2. **Draw the wall.** Draw a vertical line between the two headings. Ask: where does the work cross from one side to the other, and what gets lost at that point? Expected answers include missing context, unclear ownership, undocumented configuration, and rushed handoffs.
3. **Ask for a story.** "Have you ever been on either side of work thrown over a wall?" Students who have can describe a handoff that failed. Keep the story about the handoff. If a student names a person, redirect to the process that let the failure happen.

Close the discussion by asking what would have to change for the handoff to stop being a wall. Expected answer: shared ownership of the running system, automated steps in place of manual ones, and feedback that reaches the people who made the change. That answer sets up the rest of the course.

> **Teaching note:** Do not present the wall as a failure of people. Students who hear that the problem is "bad developers" or "slow operations staff" will stop listening. The wall is a structure problem, and structure problems have structural fixes.

## Lecture Content: The Phoenix Project Reading

The Phoenix Project is a novel about an IT department in trouble. It is the course's running story. Students read it in chunks across the term. Chapters 1-6 are the Week 1 reading. They establish the conflict between the teams and the cost of how the company handles change.

Describe the reading as a way to see the wall of confusion from the inside. A novel shows what the tension feels like to the people caught in it. The course uses that feeling as material for analysis. Students should read for the ideas, not for the plot, and they should note what each team wants and what each team is afraid of.

Have students read the "About The Phoenix Project" guide first. It introduces the characters and the vocabulary they will meet. Do not walk through the chapters, and do not reveal events from later chunks. Discussion 1 will ask students to draw on Chapters 1-6 in Week 2, and the prompt will be posted then.

> **Teaching note:** Some students will want to know how the story ends. Tell them the reading is paced across the term so that each discussion can build on the one before, and that the ending is more useful when they have worked through the middle.

## Lecture Content: The Infinity Loop

Draw the DevOps infinity loop on the board and label the eight stages: Plan, Code, Build, Test, Release, Deploy, Operate, Monitor. Draw the arrows clockwise through the first six, then show Operate and Monitor feeding back into Plan. The loop, not the line, is the point.

Ask students what each feedback arrow carries. Expected answer: information about how the running system behaved, which then shapes the next plan. Connect this to the Second Way of the Three Ways, which the course covers in Week 8. Keep the Three Ways reference light this week. Students have not read the chapters yet.

## Classroom Exercises

**Exercise 1: Wall of confusion.** Use the discussion steps above. Expected answers: development optimizes for change and operations optimizes for stability, both are reasonable, and the handoff is where information and responsibility are lost. Draw out the shared-goal answer before ending the exercise.

**Exercise 2: Infinity loop drawing.** Ask one student to draw the loop and label the eight stages while the class watches. Expected answer: a loop with Plan at the top and feedback from Monitor returning to it. Ask what happens if the feedback arrow is missing. Expected answer: the team learns about failures late, and the next plan is made without evidence.

**Exercise 3: Tool categories.** Show five tools on the screen: Git, Ansible, Jenkins, Zabbix, and pytest. Ask students to name the category for each. Expected answers: coding, configuring, building, monitoring, and testing. Accept Git as coding and Jenkins as building, and point out that Jenkins can also run tests.

**Exercise 4: Release decision.** Present a change that passes every automated test. Ask who should decide whether it reaches customers. Expected answer: in Continuous Delivery, a person, using the release gate; in Continuous Deployment, the pipeline itself. Ask which the team should choose for a payroll system and why. The point to draw out: the choice depends on the approval and audit requirements, not on the tooling.

## Lab Setup and Scaffolding

This topic has no lab of its own. Its graded item is the DevOps Fundamentals quiz. It is auto-graded and covers definitions, the toolchain categories, and the Continuous Delivery and Continuous Deployment distinction. Give it after the reading and the lecture, not before.

Expected trouble spots:

- Students memorize tool names without the categories. The quiz asks about categories, so the exercise above is the fix.
- Students confuse Continuous Delivery with Continuous Integration. Continuous Integration is the frequent merging and automated testing of code. Continuous Delivery is the readiness to release. Say this distinction plainly.
- Students who missed the reading will guess. A short poll before the quiz opens shows who needs the reading again.

The Systems Setup lab runs in parallel with this topic. The DevOps concepts give the setup its purpose: the two VMs model the split between the system that changes and the system that receives changes.

## Dependencies and Interactions

- The toolchain categories are the spine of the course. Git (Week 3) is coding, Ansible (Week 4) is configuring, Jenkins and GitHub Actions (Week 5) are building and testing, Docker and OpenTofu (Week 6) are packaging and provisioning, and Zabbix (Week 9) is monitoring.
- Continuous Delivery depends on automated testing and a pipeline that stops on failure. Both appear in Week 5, and the release gate appears again in the Week 7 AI pipeline lab.
- The wall of confusion returns in the Phoenix Project discussions in Weeks 2, 4, 6, and 8, in different forms.
- Operations and security are often a third silo. This topic should prepare students for PLO3 content later in the term, not treat security as an add-on.

## Security Considerations

- A fast pipeline with no automated tests is a security risk as well as a quality risk. Speed without checks lets a bad change, including a malicious one, reach production quickly. Make this point before any pipeline lab.
- Security is often the forgotten third party in the wall of confusion. A change that is fast and stable can still expose a secret or open a port. Ask students who reviews a change for security in their experience. The usual answer is nobody.
- Shared responsibility is a security principle as well as a DevOps principle. The team that runs a system should also understand the risks it carries, and it should have the access it needs and no more.
- Do not let students run demo commands that change a real server or expose a service to the campus network. Demonstrations use the lab VMs only.
- This page ties to PLO2 for the toolchain and PLO3 for the security framing. Cite them by number only.

## Modern Context

The DevOps idea is now more than a decade old, and the term is used widely in job postings. Two changes matter for this course. First, the tooling has consolidated around hosted Git platforms and hosted CI runners, so students can build a real pipeline without running their own server. Second, the discipline has split into related roles, such as platform engineering and site reliability engineering. Those roles grew out of the same shared-goal idea.

What has not changed is the wall. Teams still split work and still lose information at handoffs. The tools give a team better ways to close that gap, and a team still has to choose to use them.

Avoid adoption or salary claims unless you can cite a dated source.

## What's Current

- **DORA research:** an industry research program that measures delivery performance. Its four metrics appear in Week 8. Quote only the current report.
- **The Phoenix Project:** the novel the course reads. Chapters are paced across the term.
- **The DevOps Handbook:** the practical companion to the novel. Read in Week 7 and Week 8.
- **Continuous Delivery:** the book that popularized the release-readiness idea. Cite it for the concept, not for current tooling.
- **Platform engineering:** the role that builds internal delivery platforms for other teams. Mention it as a career path, not as a course topic.

## Reference Links

- https://dora.dev/
- https://www.jenkins.io/
- https://git-scm.com/doc
- https://www.nist.gov/cyberframework
- https://docs.ansible.com/
