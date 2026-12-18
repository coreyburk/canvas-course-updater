---
template: page-f2
title: Week 1 | Page 3 - DevOps Fundamentals
week: Week 1 - Foundations and Setup
---

## Learning Objectives

- Define DevOps as a combination of working practices, shared responsibility, and tools, and explain why buying a tool does not create DevOps by itself.
- Describe the traditional split between development work and operations work, and the pressures that make the two groups clash.
- Classify a tool into one of the seven toolchain categories (planning, coding, building, testing, releasing, configuring, monitoring) and name a real tool for each.
- Distinguish Continuous Delivery from Continuous Deployment by identifying where a human decision sits in the pipeline.
- Explain what this course will build toward, and why the early labs supply the parts that later labs depend on.

## Why This Matters

The Week 1 lab gives you a working pair of machines. The DevOps Fundamentals quiz checks that you know the vocabulary the rest of the course uses. Those words appear in job postings, in team meetings, and in the labs themselves, so a loose definition of a term such as Continuous Deployment will cause confusion in every later week.

The course is built around one idea: a change to software or infrastructure should move from a developer's idea to a running service quickly, safely, and with feedback that comes back to the people who made the change. Each lab adds one part of that path. Understanding the whole path early makes it easier to see where a later lab fits and why its checks matter.

## What DevOps Means in Practice

### A working definition

DevOps is a set of working practices in which the people who build software and the people who run it share responsibility for getting changes into production and keeping them working. It has three parts:

- **Culture.** Teams share goals, share the consequences of a change, and treat failures as something to learn from rather than something to blame on one group.
- **Practices.** Changes are made in small batches, tested automatically, released frequently, and monitored after release.
- **Tools.** Automation carries out the repeatable steps, so people spend their time on judgment and not on copying files by hand.

Tools alone do not create DevOps. A team can install a build server and still release once a quarter, with each release managed by hand. A team with the same tools and shared goals can release many times a day. The tools make the practices possible, but the practices are the point.

### The goal: a shorter path from change to production

A common way to measure DevOps progress is lead time, which is the time from a committed change to that change running in production. A shorter lead time lets a team learn from real use sooner. The goal is not speed for its own sake. A fast path that breaks production every week is not a success. The aim is short lead time with quality, which means automated checks have to keep pace with the speed of change.

### What the three ways mean

The course reading describes three principles that DevOps teams use to organize their work. In your own words, they are these:

1. **Flow.** Work moves from left to right, from the first idea to the customer, without piling up at a bottleneck.
2. **Feedback.** Problems found in production are reported quickly back to the people who can fix them, so errors are caught early.
3. **Continual learning.** Teams experiment, learn from failures, and repeat useful practice until it becomes routine.

Read the assigned chapters with these three principles in mind. The point of the reading is to see the principles applied to a specific organization, and to notice the friction that appears when they are missing.

## Development and Operations Work

### What developers and operators are trying to do

Traditionally, development and operations have been separate groups with different goals. Developers are rewarded for delivering new features. Operations staff are rewarded for keeping services stable and available. Both goals are legitimate, and each group can see the other's behavior as the obstacle.

The table below compares the usual priorities. Treat it as a simplified model. Individual teams vary, but the pattern shows up often enough to plan around.

| Concern | Development usually focuses on | Operations usually focuses on |
|---|---|---|
| Main goal | Delivering new behavior to users | Keeping services available and predictable |
| Typical measure | Features shipped, bugs fixed | Uptime, incident count, response time |
| View of change | Change is the work itself | Change is the most common cause of outages |
| Preferred release size | Large enough to be worth shipping | Small enough to be understood and reversed |
| Main risk | Code that works in development but fails in production | Stability achieved by blocking all change |

### Where the friction comes from

Operations teams often respond to outages by slowing change. They add approval steps, freeze releases, and ask for documentation before any deployment. Developers experience those steps as delay, so they hold changes until the release is large and risky. Large releases are harder to test and harder to diagnose when they fail. That raises the cost of the next incident, which leads operations to add more steps. The cycle reinforces itself.

When an incident happens under that cycle, each group tends to point to the other. Developers say the deployment process was wrong. Operations says the code was not ready. The debate becomes about blame, and nobody works on the shared problem of how changes get into production.

### What DevOps changes

DevOps does not remove the difference between development and operations work. It changes how the two groups share the work:

- Developers take part in running what they build, including watching production signals and responding to incidents.
- Operations staff write their configuration as code, store it in version control, and review it the same way developers review application code.
- Automated checks replace many manual approvals, so a change that passes the checks can move forward without waiting in a queue.
- Monitoring data flows back to the people who made the change, so the feedback loop is short.

Security belongs in the same loop. Teams that add security checks to the pipeline, rather than at the end of the project, catch problems while they are still cheap to fix. This is the reason the course includes security controls throughout, not only in one unit. The practice is sometimes called DevSecOps, but the important idea is that security work happens during delivery, not after it.

## The Toolchain Categories

### How a toolchain is organized

A toolchain is the set of tools that carry a change through each stage of its life. The course uses seven categories. A tool can fit more than one category, and a single pipeline can use several tools for the same category. The category describes the job a tool does in your pipeline, not the brand of the tool.

| Category | What the work is | One real tool for this category |
|---|---|---|
| Planning | Recording what should change, why, and who owns it | GitHub Issues |
| Coding | Writing changes and keeping a history of them | Git, with GitHub as the shared host |
| Building | Turning source code into a runnable or packaged result | Jenkins |
| Testing | Running automated checks that decide whether a change is safe to continue | pytest |
| Releasing | Packaging a tested result as a versioned artifact and making it available | GitHub Actions publishing to GitHub Container Registry |
| Configuring | Describing and applying the state of servers and services from version-controlled files | Ansible |
| Monitoring | Measuring how a running service behaves and alerting people when it does not | Zabbix |

### Planning and coding

Planning tools hold the list of work. A good planning record states what the change is, what outcome it should produce, and how the team will know it worked. GitHub Issues is one example. It is attached to the repository, so the discussion stays next to the code it concerns.

Coding tools record every change. Git stores snapshots of your files and their history, so you can see what changed, when, and why. Branches let you work on a change without disturbing the main line of the project. GitHub hosts a shared copy of the repository so a team can review and combine each other's work.

### Building and testing

Building turns source files into something that can run. For a compiled language, that means producing a binary. For a web application, it may mean installing dependencies, bundling assets, and packaging the result. Jenkins is a widely used automation server that runs these build steps on a schedule or whenever a change arrives.

Testing decides whether a built change is safe to continue. Automated tests run the same checks every time, so a regression is found the moment it appears. pytest is a Python test runner that discovers test functions, runs them, and reports which ones passed or failed. A failed test should stop the pipeline. A pipeline that continues after failures is only producing noise.

### Releasing and configuring

Releasing packages a tested result with a version, so that you know exactly what is running. A versioned artifact, such as a container image, can be copied to any environment and checked against its version. GitHub Actions can run the release steps automatically and publish the artifact to a registry such as GitHub Container Registry.

Configuring describes the state a server should have, and a tool applies that state. Ansible connects to servers over SSH, checks their current state, and changes only what differs from the description. Because the description lives in files under version control, anyone can review it, and the file records what the server is supposed to look like.

### Monitoring

Monitoring measures how the running service behaves. It collects metrics such as CPU use, disk space, and response times, and it raises an alert when a value crosses a threshold that someone has defined. Zabbix is an open-source monitoring platform that collects data from agents on servers and from checks on services, then shows that data in graphs and triggers alerts. Monitoring closes the loop. Without it, the team learns about a problem from users, not from its own systems.

## Continuous Integration, Delivery, and Deployment

Three terms appear together in DevOps material, and people use them loosely. Each one names a different level of automation.

### Continuous Integration

Continuous Integration means developers merge their changes into a shared branch often, and each merge triggers an automated build and test run. The aim is to find integration problems within minutes rather than at the end of a long project. CI does not say anything about where the change goes after it passes.

### Continuous Delivery

Continuous Delivery means every change that passes the automated stages is kept in a state where it could be released at any time. The pipeline builds, tests, and packages the change, and the result is ready for production. The decision to release to production is made by a person. That decision point is an approval gate, and it is what separates Continuous Delivery from the next term.

### Continuous Deployment

Continuous Deployment means a change that passes every automated stage goes to production with no human approval step. The pipeline is the release decision. This is a stronger claim, and it requires tests, monitoring, and rollback procedures that a team trusts enough to run without a person watching each release.

| Practice | Does a change reach production automatically? | Who decides when to release? | What it requires |
|---|---|---|---|
| Continuous Integration | No, it stops after build and test | Not addressed | Automated build and test on every merge |
| Continuous Delivery | Not automatically. The result is ready for production | A person, at an approval gate | Automated pipeline and a release-ready artifact |
| Continuous Deployment | Yes, every passing change | The pipeline | Strong automated tests, monitoring, and rollback |

A teaching note: many job postings and articles use Continuous Delivery to mean both ideas. The clearest test is to ask where the approval gate sits. If a person approves the production release, the practice is Continuous Delivery. If the pipeline releases without that approval, the practice is Continuous Deployment. Regulated organizations often choose Continuous Delivery with approval gates, because the gate produces a record of who approved each release.

## What This Course Builds Toward

The course follows one application through the path described above. Each stage adds a capability that the next stage depends on:

- You begin with a reliable lab environment, secure remote access, and the basic Linux skills needed to run it.
- You move on to version control so every change has a history and a reviewer.
- You then automate configuration, so servers are described in files rather than set up by hand.
- You build a continuous integration pipeline that runs automated tests and produces a versioned, deployable artifact.
- You package applications as containers and describe infrastructure in code, including detecting when a real system has drifted from its description.
- You apply security and governance controls to the pipeline and document the evidence each control produces.
- You use monitoring to detect failures in a running service and respond with a documented procedure.
- You finish by evaluating a delivery approach for a business scenario and recommending one, with the costs, risks, and AI-related decisions stated.

The first course outcome states the final skill this way: Evaluate traditional and DevOps delivery models for a scenario and recommend one. Each lab in the course contributes evidence toward that skill, and the early labs are the foundation for all of them.

## Applied: Hands-On Walkthrough

This walkthrough follows one change through the toolchain. It uses a sample application called notes-app, not any lab repository. Work through it on paper or in a notes file, then compare your answers with the categories table.

**Step 1. Plan the change.** A user asks for a search box. Write a planning record that states the change, the expected outcome, and how you will know it works. In this course the planning record is a GitHub issue.

**Step 2. Code the change.** Create a branch, make the change, and commit it with a clear message. Git records the change so a reviewer can see exactly what changed.

```bash
git switch -c sample-search-box
git add search.py test_search.py
git commit -m "Add search box filter to notes list"
```

**Step 3. Build the change.** The build stage turns the source into a runnable package. Here, the build server installs dependencies and packages the application.

**Step 4. Test the change.** The test stage runs pytest. A passing run looks like this:

```
============================= test session starts ==============================
collected 3 items

test_search.py ...                                                       [100%]

============================== 3 passed in 0.04s ===============================
```

If one test fails, the pipeline stops and the change does not move on. The failure output tells you which test failed and why, and you fix the change and push it again. Stopping at a failure is the purpose of the test stage.

**Step 5. Release the change.** After tests pass, the release stage tags the build with a version and publishes the artifact to a registry. The version lets you say exactly which build is running in production.

**Step 6. Configure the environment.** A configuration tool applies the desired state to the target server, so the new version is installed the same way every time.

**Step 7. Monitor the result.** Monitoring checks response time and error rate after the release. If the error rate rises, an alert reaches the team, and the team opens a new planning record for the fix. That completes the feedback loop.

**Step 8. Decide on the gate.** Write one sentence stating whether a person must approve the production release in your design. If yes, the practice is Continuous Delivery. If no, it is Continuous Deployment. Explain the reason in one more sentence.

## Security Considerations

Security is part of every stage of the path above. Several points matter most at this level.

- **Secrets stay out of the code.** Passwords, tokens, and private keys do not belong in a repository, a build log, or a container image. Store them in the pipeline's secret store and grant each job only the access it needs.
- **Every stage runs with least privilege.** A test job does not need permission to deploy. A monitoring agent does not need administrator rights on the host it watches.
- **Approval gates are controls, not formalities.** An approval gate creates a record of who approved a release and when. A gate that a team clicks through without reviewing provides no protection.
- **Know what you deploy.** A versioned artifact lets you check exactly which code and which dependencies are running. An unversioned deployment makes incident response slower and harder.
- **Monitoring is also a security signal.** Unexpected changes in traffic, login failures, or configuration drift can indicate an attack, not only a fault.

These points support PLO3, which asks students to apply security to servers, networks, and emerging systems. The governance work later in the course extends the same ideas to documented controls.

## Real-World Context

Most organizations that build software use some version of this toolchain, although the tools differ. Some use hosted build services and some run their own. Some deploy to virtual machines, others to containers or managed platforms. The categories remain the same across those choices. A planning system, a version control system, a build step, tests, a release step, a configuration step, and monitoring are still the stages a change passes through.

What changes: the specific tools, the scale of automation, and the degree of hosting in the cloud. Many tools from earlier years have been replaced in newer shops, and new concerns such as supply-chain security have grown. What stays the same is the logic. Smaller changes are easier to test and easier to undo. Automated checks catch problems earlier than manual review. Feedback from production should reach the people who made the change.

Job titles also vary. You will see DevOps engineer, site reliability engineer, platform engineer, and systems administrator used for overlapping work. Each title emphasizes a different mix of the same stages. Knowing the categories helps you read a job posting and decide which parts of the path it asks you to own.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Treating DevOps as a list of tools | Tools do not change how teams share goals, responsibility, or feedback | Describe the practice and the people involved, then name the tool that supports it |
| Using Continuous Delivery and Continuous Deployment as synonyms | The two differ on whether a person approves the production release | Ask where the approval gate sits in the pipeline |
| Assuming DevOps removes the operations role | The operations work still exists. It moves into code, shared on-call, and automated checks | Name who owns each stage of the path, including monitoring and configuration |
| Assigning each tool to only one category | Many tools cover more than one stage, and a category describes a job, not a product | Classify a tool by the job it does in a specific pipeline |
| Leaving out the feedback loop | Without monitoring, the team learns about failures from users, and the loop is open | Connect every release to a measure that shows how it behaves in production |

## Resources

- https://git-scm.com/doc
- https://www.jenkins.io/doc/
- https://docs.ansible.com/
- https://www.zabbix.com/documentation/
- https://www.nist.gov/cyberframework
