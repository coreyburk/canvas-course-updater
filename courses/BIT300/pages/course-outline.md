---
template: instructor
title: Course Outline (Instructor Only)
---

## Course Overview

This is a 3-credit, 10-week course on the DevOps delivery cycle. Each week adds one layer to a delivery pipeline: planning and SDLC models, Git and GitHub, configuration management with Ansible, CI/CD with Jenkins and GitHub Actions, containers and OpenTofu provisioning, a security week, the Three Ways in depth, monitoring with Zabbix and SLOs, and a course final project on governance and a business decision memo.

Students work on their own laptops with no cloud accounts. The lab virtual machines run locally. The instructor sets machine requirements for each term.

Each week pairs a reading block with one or more labs, and most labs build on Git, the lab machines, and tools from earlier weeks. Students who fall behind in one week usually struggle in the next, so the instructor should check setup status at the start of each unit.

The follow-on course builds on this one. It drops the repeated setup, Git, Docker, and Jenkins content and gives that time to project work. This course owns setup, Git, Docker basics, and Jenkins basics. The instructor sets class sessions per week for each term.

## Learning Outcomes

PLO numbers refer to the IS degree Program Outcomes, cited by number only. Products and frameworks appear only in the "Assessed by" column.

| Outcome | PLO | Assessed by |
|---|---|---|
| 1. Define DevOps and understand why DevOps is needed by enterprises. | PLO1, PLO4 | Week 1 quiz, SDLC Comparison (week 2), Week 8 quiz, decision memo (week 10) |
| 2. Learn the concepts and practices behind the DevOps methodology. | PLO2 | Group Git (week 3), Jenkins pipeline with pytest stage (week 5), Week 8 quiz |
| 3. Analyze, compare and contrast traditional software and infrastructure deployment methods with the most common DevOps deployment methods. | PLO1, PLO4 | SDLC Comparison (week 2), Manual vs Automated (week 4), Deployment strategies and DORA lab (week 8), decision memo (week 10) |
| 4. Understand and implement release management, configuration management and monitoring in DevOps. | PLO2 | Ansible Setup and Ansible Playbooks (week 4), Jenkins pipeline and GitHub Actions hosted pipeline (week 5), Zabbix labs (week 9) |
| 5. Gain hands-on experience with varying DevOps applications and toolsets used within the enterprise. | PLO2, PLO3 | Systems Setup (week 1), Docker and OpenTofu labs (week 6), Security lab and AI pipeline lab (week 7), governance mapping lab (week 10) |

## Weekly Structure

Each week also carries one weekly participation assignment, described under Attendance and Participation. Points for every graded item are listed in the Assessment Model.

| Week | Module name | Graded items | Reading or discussion | Outcome numbers |
|---|---|---|---|---|
| 1 | Foundations and Setup | Systems Setup; Week 1 quiz. SSH keys only, no password logins | Read Chapters 1-6 of The Phoenix Project | 1, 5 |
| 2 | SDLC and the Three Ways | SDLC Comparison; Week 2 quiz | Phoenix Discussion 1 due. Chapters 1-6 | 1, 3 |
| 3 | Git and GitHub | Git Exercises; Group Git with branch protection and PR review; Week 3 quiz | Read Chapters 7-16. Phoenix Discussion 2 due | 2 |
| 4 | Configuration Management | YAML for Automation; Manual vs Automated; Ansible Setup with SSH hardening; Ansible Playbooks with Ansible Vault; Week 4 quiz | Chapters 7-16 | 3, 4, 5 |
| 5 | CI/CD | Jenkins pipeline with pytest stage; GitHub Actions hosted pipeline with GHCR publish; Week 5 quiz | Read Chapters 17-29 | 2, 4 |
| 6 | Containers and IaC | Docker Basics; Docker Web Server with pinned, non-root image (part 2 is homework); OpenTofu lab with policy scan; Week 6 quiz | Chapters 17-29 | 5 |
| 7 | Security | Security lab; AI pipeline lab; Week 7 quiz | Read Chapters 30-35 and Handbook Part VI. Phoenix Discussion 3 due | 5 |
| 8 | The Three Ways in Depth | Week 8 quiz; Deployment strategies and DORA lab on two containers. Kanban is an in-class Trello demonstration with no points | Phoenix Discussion 4 due. Chapters 30-35 | 1, 2, 3 |
| 9 | Monitoring and SLOs | Zabbix core lab: install, hosts, triggers; Zabbix metrics and web lab. Zabbix workstation lab is optional; Week 9 quiz | None | 4 |
| 10 | Governance and the Decision Memo | Governance mapping lab; Decision memo (course final project); Week 10 quiz | Course final project | 1, 3, 5 |

Notes for the instructor:

- Week 6 has three labs. If it runs long, move one lab to homework.
- Re-time every lab in class before the term starts. Any lab that cannot be finished in class moves to homework, and the homework load is stated in the syllabus.
- Phoenix Discussion format: one prompt, one initial post (15 points), and two peer replies (5 points each), with no word count.
- Week 9 has no reading. The Zabbix workstation lab is optional and carries no points by default.
- Phoenix Discussion prompts ask one question per reading chunk, with no single right answer. Grade the post on specific engagement with the reading, not on length.
- Grade each weekly participation assignment against its Criteria for Success. Attendance sets the base, but attendance alone does not earn full credit.

## Assessment Model

Default points; adjust per term. Points are listed on this page only.

| Item | Week | Points |
|---|---|---|
| Lab 1.1: Systems Setup | 1 | 20 |
| Weekly quizzes (five questions, two points each) | 1 to 10 | 10 each (100) |
| Lab 2.1: SDLC Comparison | 2 | 15 |
| Lab 3.1: Git Exercises | 3 | 10 |
| Lab 3.2: Group Git Collaboration | 3 | 25 |
| Lab 4.1: YAML for Automation | 4 | 15 |
| Lab 4.2: Manual vs Automated | 4 | 35 |
| Lab 4.3: Ansible Setup | 4 | 15 |
| Lab 4.4: Ansible Playbooks | 4 | 25 |
| Lab 5.1 and 5.2: Install Jenkins; Jenkins Jobs and Git Integration (pytest stage) | 5 | 40 |
| Lab 5.3: GitHub Actions Pipeline and GHCR Publish | 5 | 20 |
| Lab 6.1: Docker Basics | 6 | 20 |
| Lab 6.2: Docker Web Server | 6 | 25 |
| Lab 6.3: OpenTofu Plan, Apply, and Drift Detection | 6 | 30 |
| Lab 7.1: Pipeline Security | 7 | 25 |
| Lab 7.2: AI Pipeline | 7 | 25 |
| Lab 8.1: Deployment Strategies and DORA Metrics | 8 | 25 |
| Lab 9.1 and 9.2: Install Zabbix; Zabbix Hosts, Items, and Graphs | 9 | 40 |
| Lab 9.3: Zabbix Triggers and Web Monitoring | 9 | 30 |
| Lab 10.1: Governance Mapping | 10 | 15 |
| Lab 10.2: Decision Memo | 10 | 50 |
| Phoenix Discussions 1 to 4 | 2, 3, 7, 8 | 25 each (100) |
| Weekly participation | 1 to 10 | 10 each (100) |
| Attendance quizzes | Each class session | 0 (ungraded) |
| Kanban | 8 | 0 (in-class activity) |
| Zabbix workstation lab | 9 | 0 (optional) |
| **Default total** | | **805** |

Labs, the decision memo, and the weekly quizzes total 605 points across all ten weeks. The Phoenix Discussions and weekly participation total 100 points each.

## Attendance and Participation

**Weekly participation assignment.** Each week has one assignment, Participation - Week N, worth 10 points. It uses the three-box template: Purpose, Task, and Criteria for Success. The Purpose box carries a Program Outcomes line. Attendance is the base for the points. Engagement in labs and discussion, preparation, and peer help make up the rest. Full credit requires the attendance quizzes for that week to be answered. Criteria for Success are: attends the week's class sessions, prepares from the week's reading and lab, contributes specific technical points to lab work and discussion, and helps a classmate when asked or offers help unprompted.

**Attendance quizzes.** Each class session has one attendance quiz. The instructor publishes the sessions each week, on the day of each class. Each quiz is a survey with one attempt, anonymous submissions off, no points, and no due date. Each class has one unique multiple-choice question tied to that session's topic, and no question repeats across the course.

**Codes.** Each quiz uses a topic keyword shared in class. Keep keyword codes on an unpublished instructor page. Do not print them in this outline.

## Module Structure

The course has one instructor module and one module per week. Keep new modules and pages unpublished until the instructor approves them.

- **Instructor module:** this outline and the instructor notes. Unpublished.
- **Week 1 to Week 10 modules:** one module per week, named for the week's module name in the Weekly Structure table.

Item order inside each week module:

1. **Resources** subheader: the student resource pages for the week.
2. **Assignments** subheader: that week's labs and quizzes, the Phoenix Discussion where the week has one, the decision memo or governance lab in week 10, and Participation - Week N.
3. **Attendance Quizzes** subheader: that week's attendance quiz set, which stays unpublished until the instructor publishes each class session.

The week 8 Kanban activity has no Canvas item.

## Prerequisites and Companion Course

**What this course assumes.** There is no formal course prerequisite. The course assumes the following, which the labs use from week 1:

- A laptop that can run the lab virtual machines and use snapshots.
- Basic IP, port, and DNS concepts, which week 1 reviews.
- A free GitHub account for code hosting.
- Accounts for the AI tool used in the week 7 AI lab, where institutional policy allows.
- No cloud accounts. The cloud target is a local container.

## Reference Links

- https://docs.docker.com/
- https://opentofu.org/docs/
- https://www.jenkins.io/doc/
- https://git-scm.com/doc
- https://www.nist.gov/cyberframework
