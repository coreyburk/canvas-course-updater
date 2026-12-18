---
template: instructor
title: Instructor Notes - Week 1 | Page 1 - Course Orientation
week: Week 1 - Foundations and Setup
---

## Learning Objectives

- Explain the five course outcomes and the Program Outcome (PLO) each one maps to, in your own words.
- Present the grading categories and say where each graded item sits in the course.
- Run the attendance quiz and weekly participation routine without confusion about codes, publishing, or credit.
- Confirm that every student has a laptop with enough memory, virtualization enabled, and the VM media ready before Week 1 labs.
- Describe the discussion structure and state that Discussion 1 opens in Week 2.

## Key Teaching Points

- The course has five outcomes. Each one is assessed by several graded items, so students should see which assignment assesses each outcome, not only the outcome wording.
- Week 1 is a setup week. Its graded items are the Systems Setup lab and the DevOps Fundamentals quiz.
- Graded work falls into three categories: labs and quizzes, four Phoenix Discussions, and a weekly participation assignment.
- Participation is one graded item per week. Attendance is the base, and full credit depends on answering that week's attendance quizzes.
- Attendance quizzes are ungraded, single-attempt surveys. Their access codes are shared in class and never posted to the course or the repository.
- The Week 1 reading is Chapters 1-6 of The Phoenix Project, plus the "About The Phoenix Project" guide. Discussion 1 uses that reading and opens in Week 2.
- Each student runs two virtual machines on one laptop: Linux Mint as the control and workstation node, and Ubuntu Server 24.04 as the target.
- Most setup failures are not course content. They come from virtualization turned off in firmware, a bad or missing ISO, too little memory, or a network mode that the campus blocks.

## Course Intro Notes

### Course outcomes

Five outcomes is within the usual guideline range. Each outcome is assessed by several graded items, and the assessment column tells students where each one is tested.

| # | Outcome | PLO | Assessed by |
|---|---|---|---|
| 1 | Evaluate traditional and DevOps delivery models for a scenario and recommend one. | PLO1, PLO4 | SDLC Comparison, Three Ways quiz, decision memo (Week 10) |
| 2 | Build a continuous integration pipeline that runs automated tests and produces a versioned, deployable artifact. | PLO2 | Group Git, Jenkins pipeline, GitHub Actions lab |
| 3 | Configure systems idempotently from version-controlled definitions. | PLO2 | Ansible Setup and Ansible Playbooks labs |
| 4 | Provision infrastructure from version-controlled code and detect and correct configuration drift. | PLO2, PLO4 | OpenTofu lab |
| 5 | Use production telemetry to detect service failures and respond with a documented procedure. | PLO2 | Zabbix core and metrics labs |
| 6 | Apply security and governance controls to a delivery pipeline and document the evidence each control produces. | PLO3, PLO5 | Security lab (Week 7), governance mapping lab (Week 10) |
| 7 | Evaluate AI-generated pipeline changes before merge, applying approval gates and permission limits. | PLO2, PLO3 | AI pipeline lab (Week 7) |

> **Teaching note:** Students tend to read the outcomes as abstract goals. Ask them to match each outcome to one assessment. Outcome 1 asks students to define DevOps and explain why enterprises need it. It is assessed in four places, so students should recognize it across the term.

### Grading categories

| Category | Items |
|---|---|
| Labs and quizzes | The graded labs and quizzes across Weeks 1-10. Week 1: Systems Setup lab, DevOps Fundamentals quiz |
| Phoenix Discussions | Discussion 1 (Week 2), Discussion 2 (Week 4), Discussion 3 (Week 6), Discussion 4 (Week 8) |
| Weekly participation | Participation - Week 1 through Participation - Week 10 |

Point values are set in the course outline, not on this page.

### Attendance quizzes and the weekly participation routine

- **Participation - Week N** is one assignment per week, placed in that week's module. Attendance is the base. Engagement in labs and discussion, preparation from the reading and lab, and help offered to classmates make up the rest.
- **Attendance quizzes** are ungraded surveys. Each allows one attempt, has no due date, and anonymous submissions are off. Each class session gets one unique multiple-choice question tied to that session's topic.
- **Publishing:** the instructor publishes the sessions each week. Publish only the quiz for each session you meet, when you meet. Share the access code in person.
- **Codes:** one topic keyword per quiz, shared in class. Do not put codes in the course, a shared repository, or a published page.
- **Week 1 quiz topics:** SSH key login, the VirtualBox network modes, snapshots before configuration changes, what a successful SSH login proves, and which key file is the public one. Teach the reasoning behind each question. The answer choices are in the quiz itself.

### Discussion structure

- One prompt per reading chunk, posted at the start of the week. The prompts are drafted separately and are not on this page.
- **Initial post:** a reasoned insight that draws on the reading. A summary of the chapter, or "I agree," earns partial credit at most.
- **Two peer replies:** each reply responds to a specific point a classmate made.
- The initial post is due midweek and replies are due by the end of the week. No word count.
- Discussion 1 covers Chapters 1-6. It opens in Week 2, so Week 1 students read it but do not post yet.

### What students need before Week 1

- A laptop with **32 GB of RAM**. Keep one line for any student with less memory: run one VM at a time and use snapshots.
- Hardware virtualization turned on in firmware (Intel VT-x or AMD-V).
- VirtualBox installed from the vendor's download page.
- Two ISO files: Linux Mint Cinnamon, and Ubuntu Server 24.04 LTS. Students should download from the publishers' own sites and check the SHA256 checksum against the value the publisher lists.
- A free GitHub account, with a username chosen now. Group work in Week 3 needs it.
- The GitHub Student Developer Pack, if the student is eligible through a school email. Do not make the course depend on it. Eligibility and included Actions minutes change, so check the education site for current terms.
- No cloud account. The course runs on local machines and free GitHub accounts only.

## Lecture Content: Running the First Session

Open with the shape of the course. Ten weeks, a set of class sessions each week, and a lab each week that builds on the last. The same lab machines carry through the course and into the follow-on course, so a broken Week 1 VM costs the student the rest of the course, not one assignment. That is the reason the first session spends real time on setup.

Explain the grading in plain terms. Labs and quizzes carry most of the points. Discussions reward reasoning, not volume. Participation rewards showing up and contributing, and it is the only category that depends on being present. Say that plainly, because students will ask.

Then walk through the lab machines. One laptop runs two VMs. The Mint VM is the control and workstation node. It holds Git, the later Jenkins and Ansible control tools, the Docker and OpenTofu clients, and the Zabbix web console. The Ubuntu Server VM is the target. It runs Docker, receives Ansible changes, and later runs the Zabbix agent. Students need to see why two machines exist: a control node that changes another machine has to be separate from that machine, or a mistake on one changes both.

> **Teaching note:** Students who skim this section will think the two VMs are a convenience. They are a model of a real split between the system that makes changes and the system that receives them. Name that split whenever a later lab depends on it.

## Lecture Content: The Reading and the Discussion Calendar

The Phoenix Project is a novel, and students read it in chunks across the term. Chapters 1-6 are the Week 1 reading. Have students read the "About The Phoenix Project" guide first. It sets up the book's characters and vocabulary, and it helps students read a story for its ideas rather than for its plot.

Tell students the reading runs alongside the labs, not ahead of them. Each discussion asks them to connect a chunk to what they built that month. Discussion 1 is the first one, and it opens in Week 2.

> **Teaching note:** Do not turn the first session into a plot recap. Students who arrive with the story already known tend to skip the reading. Ask what the Dev and Ops teams want, not what happens next.

## Classroom Exercises

**Exercise 1: Outcome matching (about the first ten minutes).** Put the five outcomes on the screen and the assessment names beside them, shuffled. Ask students to match each outcome to its assessment. Expected answers come from the outcomes table above. The point to draw out: outcome 5 is assessed by many labs across the term, and outcome 1 is assessed in four places.

**Exercise 2: Attendance quiz dry run.** Publish one sample quiz in a test course, or show the sample question on a slide, without the access code. Ask students how they would know a quiz is live and what happens if they miss one. Expected answer: the quiz is ungraded but counts toward participation, and a missed session cannot be made up with a late answer. Make the rule clear before the first graded week.

**Exercise 3: Equipment check.** Ask students to raise a hand if they have a laptop with 32 GB, virtualization enabled, VirtualBox installed, both ISOs verified, and a GitHub account. Do not collect identifying information. Expected answer: most students meet the memory rule but many have not checked virtualization. Name the firmware setting and send anyone who is unsure to check it before the Systems Setup lab opens.

## Lab Setup and Scaffolding

Week 1 has no earlier-week prerequisites. The only prerequisites are the laptop, the VirtualBox install, the two verified ISOs, and a GitHub account. A student missing any of these cannot start the Systems Setup lab, so check them in the first session.

Expected trouble spots for the first session:

- **Virtualization disabled.** VirtualBox reports that hardware virtualization is unavailable. Fix in firmware, not in VirtualBox.
- **Unverified ISOs.** A corrupted download fails halfway through the installer. Have students recheck the checksum before they blame the lab.
- **Memory pressure.** A host with too little free memory starts a VM slowly or refuses to start it. Have students close other programs and run one VM at a time while they set up.
- **Windows security features.** On Windows 11, the Windows hypervisor can be active. VirtualBox can still run in that mode, but more slowly.
The Systems Setup lab is a graded lab. Give class time to work on it. Watch for students who finish early and rush past the snapshot step.

## Dependencies and Interactions

- The Week 1 lab machines carry every later week. Git (Week 3), Ansible (Week 4), Jenkins and GitHub Actions (Week 5), Docker and OpenTofu (Week 6), the security labs (Week 7), and Zabbix (Week 9) all run on the same two VMs.
- Participation and attendance depend on how the quizzes and participation items are set up in the course site. A quiz that is published on the wrong session gives students a false record.
- The Phoenix Discussion schedule depends on the reading calendar. A late Discussion 1 prompt delays every later discussion.
- The follow-on course builds on this course's machines and Git, Docker, and Jenkins basics. A student who fails setup here is behind there too.

## Security Considerations

- Students will be tempted to keep a copy of the lab files, keys, or VM disks on a shared drive or in a cloud folder. Tell them not to. VM disks and snapshots contain private keys and any password typed into the VM.
- GitHub repositories are public unless a student sets them otherwise, and screenshots shared in class can expose details. Remind students not to show a private key, a password, or a real campus address in a screenshot or a commit.
- Discussion posts and participation answers are a place where students may paste text generated by an AI tool. The course addresses AI use in Week 7 and in the decision memo. In Week 1, set the expectation that posts reflect the student's own reading and lab experience.
- Students using a personal laptop on campus Wi-Fi should not expose their lab VMs to that network. Explain why in the lab setup walk-through, and tie it to PLO3, which covers security for servers and networks.

## Modern Context

Laptop memory has grown, and 32 GB is now a reasonable minimum for two VMs plus a host operating system. Virtual machine tools have changed too: VirtualBox 7 is the current major line for this course, and it runs on Windows 11 with the Windows hypervisor active. Ubuntu Server 24.04 LTS is the target release, with long-term support. Linux Mint 22 is built on the Ubuntu 24.04 base, which keeps package commands the same across the two VMs.

What has not changed is the reason for the course. Teams still split work across roles, and the delivery gap between development and operations is still the central problem. Tools change faster than the problem does.
## What's Current

- **VirtualBox:** the hypervisor for both lab VMs. Point releases change host compatibility, so use a current release.
- **Ubuntu Server 24.04 LTS:** the target release for the course, with standard support for the life of the course.
- **Linux Mint 22:** built on the Ubuntu 24.04 base. The Mint VM uses the same package commands as the target.
- **GitHub Student Developer Pack (ongoing):** eligibility and included Actions minutes change, so check the education site for current terms.
- **Free GitHub accounts (ongoing):** the course depends on them for code hosting and the hosted CI runners. No paid plan is required for Week 1.

## Reference Links

- https://www.virtualbox.org/
- https://ubuntu.com/
- https://www.linuxmint.com/
- https://education.github.com/
- https://git-scm.com/doc
