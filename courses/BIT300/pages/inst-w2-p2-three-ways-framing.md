---
template: instructor
title: Instructor Notes - Week 2 | Page 2 - The Three Ways and the Phoenix Discussion
week: Week 2 - SDLC and the Three Ways
---

## Learning Objectives

- Explain the Three Ways (flow, feedback, and continual learning) in plain language, as a framing lens and not a checklist.
- State the Discussion 1 prompt and the reading range, Chapters 1-6, and explain what the prompt asks students to do.
- Run Discussion 1 with the posting and reply deadlines the course uses.
- Distinguish a strong initial post and a strong reply from weak ones, using the criteria the course describes.
- Apply one consistent approach to posts that may be AI-drafted, without relying on detection tools.

## Key Teaching Points

- The Three Ways are flow, feedback, and continual learning. In Week 2 they are framing only. The DevOps Handbook covers them in depth in Week 8, when students have pipelines and deployment strategies to map them onto.
- Discussion 1 uses Chapters 1-6 of The Phoenix Project and the course's "About" guide. The prompt is fixed for the course. Facilitate it; do not rewrite it.
- Each discussion has one initial post and two replies, scored against the discussion rubric.
- An initial post is scored on whether it engages the prompt with a reasoned insight from the reading. A post that only summarizes the chapters, or says "I agree," earns partial credit.
- A reply is scored on whether it responds to a specific point the classmate made. A reply that says "great post" does not meet that standard.
- The prompt asks for a position. A student who answers "both are to blame" without explaining the mechanism has not taken a position.
- Discussion is not a quiz. Do not grade plot details or chapter recall. Grade the reasoning.
- Posts are due midweek and replies are due at the end of the week. The prompt is posted at the start of the week.
- AI tools can draft posts and replies. Requiring a reply to a specific classmate's point makes generic copy easy to spot. Use spot-checks and the reply rule, not detection software.
- Week 2 attendance questions cover the Three Ways and batch size. Teach the framing the same way the attendance questions define it, so students do not get two versions.

## Lecture Content: The Three Ways as Framing

The Three Ways are a lens from the DevOps literature for organizing what a delivery system needs. Each one names a kind of behavior. Students need the definitions now so they can read Chapters 1-6 with some vocabulary. They will not need the full model until Week 8.

- **Flow:** work moves from a request to the customer quickly and in small batches. Work is made visible, and the team finds where it waits. A quarterly release that bundles months of changes is a flow problem, because the batch is large and the feedback is slow.
- **Feedback:** signals from downstream, such as operations, production monitoring, and users, return quickly to the people who can act on them. Catching a defect in an hour is different from catching it in a quarter.
- **Continual learning:** the team experiments, practices the skills it needs, and treats failures and incidents as information. A culture that punishes the person who reported a problem will hear about fewer problems over time.

> **Teaching note:** Keep one example for each Way. Do not present the three as a checklist for a team to follow. Students who treat them as a checklist will apply them mechanically in Week 8. Ask instead which Way a specific behavior improves or weakens.

## Lecture Content: The Phoenix Reading for Week 2

Chapters 1-6 introduce the fictional company, its people, and a sequence of outages and change requests that show how work moves between departments. The recurring themes are departmental silos, the way blame gets assigned after a failure, firefighting in place of prevention, and change management that exists on paper but not in practice.

Keep the facilitation at the level of themes and mechanisms. Students should be able to name a specific moment in the reading and say what it shows. Do not walk through the chapters scene by scene. The discussion works when students find their own moments.

> **Teaching note:** Use "Chapters 1-6" everywhere, not "Chapters 0-6." The book has front matter before Chapter 1, so the numbering can differ between copies.

## Lecture Content: Running Discussion 1

**Timeline:** post the prompt at the start of Week 2. Initial posts are due midweek. Each student replies to two classmates, and the replies are due at the end of the week. The discussion closes at the end of Week 2.

**The prompt (reading range set to Chapters 1-6):**

> Do you think the blame culture at Parts Unlimited comes from the people in it, or from how their work is measured and handed off? Take a position, and support it with one specific moment from Chapters 1-6.

**Lab connection (optional hint):** the SDLC Comparison lab, which compares how Waterfall and Agile hand work between groups. Decide whether to share this hint with students. It is a suggestion, not a requirement.

**Facilitation in class:** open with a short recap of the two positions the prompt sets up, the person or the system. Ask for one moment from the reading that a student would use. Do not give the answer. The strongest classroom moments come when students disagree about the same scene and each side has evidence.

**What a strong initial post does:**

- Takes a clear position in the first sentence and keeps it.
- Picks one specific moment from Chapters 1-6 and describes what happened there.
- Explains the mechanism: how measurement or the handoff produced the behavior.
- Addresses the strongest counter-argument and says why the position still holds, or what evidence would change it.

**What a weak initial post does:**

- Lists who blamed whom, which retells the story and does not answer the question.
- Says "both are to blame" with no mechanism.
- Summarizes chapters in order.
- Makes a general claim about communication with no moment from the book.

**What a strong reply does:** names a specific point from the classmate's post and responds to it directly, for example by adding evidence, pointing out a gap in the argument, or offering a different mechanism. **What a weak reply does:** praises the post, restates the classmate's position, or changes the subject.

> **Teaching note:** Post a strong and a weak example from the instructor's own writing, not from student posts and not from the book. Ask the class to score each against the two criteria. Students usually agree on "specific moment" quickly. The harder part is seeing that a reply must engage a particular sentence.

## Lecture Content: Handling AI-Drafted Posts

Some students will use an AI tool to draft initial posts or replies. The reply rule and the specific-moment rule make generic drafts visible, and the instructor should rely on those, plus a short follow-up conversation, rather than on detection software. Detection tools produce false positives, and a grade should not rest on one.

**Practical approach:**

- State the course's AI policy in the syllabus and follow it consistently. Do not invent a new rule for this discussion. Follow the institution's academic integrity process for any formal concern.
- Spot-check posts that look generic. Ask the student to explain the moment they chose and why it supports their position, either in writing or in office hours.
- Look for replies that do not quote or name the classmate's specific point, and for details about the chapters that do not match the book. AI drafts often invent or misplace detail.
- Raise concerns privately. Do not call out a student in the discussion thread.

> **Teaching note:** A post that reads well but cannot be explained in a short conversation is a signal worth following up. A post that is clumsy but specific and accurate is the student doing the work. Grade the thinking the student can show, not the prose style.

## Classroom Exercises

**Exercise 1: Position line-up.** Ask students to mark a position on the prompt, from "the people" to "the system," and to move if a moment from the reading changes their mind. Expected answer: positions move with reasons. The point to draw out is that the same moment can support either position, and the strongest posts say which evidence would change their view.

**Exercise 2: Strong and weak post workshop.** Use the two instructor-written example posts described above. Ask the class to score each against the two criteria. Expected answer: the class agrees that the strong post names a moment and a mechanism, and that the weak one summarizes. The point to draw out is the difference between describing a scene and using it as evidence.

**Exercise 3: Name the Way.** Ask students to match one behavior from the reading to flow, feedback, or continual learning. Expected answer: one clear match for each Way, with a specific behavior named. If a student puts a whole chapter under one Way, push for the single behavior that shows it.

## Lab Setup and Scaffolding

- **Prerequisites:** the Week 1 course orientation, the Discussion 1 prompt posted at the start of the week, and the reading in the course's copy of the book.
- **Rubric:** the discussion rubric should match the two-part structure: one initial post and two replies.
- **Expected trouble spot:** students who have not read the chapters post general opinions. Fix it by asking for a named moment in the first sentence of the reasoning.
- **Expected trouble spot:** late posts. Apply the course's late policy as written. Do not extend the discussion for one student without a policy basis.
- **Participation link:** engagement in the discussion counts toward weekly participation credit. The discussion itself is graded separately.

## Dependencies and Interactions

- Depends on the Week 1 orientation for posting and grading format. No infrastructure dependency.
- The Three Ways framing introduced here is built on in Week 8, when Discussion 4 covers Chapters 30-35 and the Handbook maps the Ways onto deployment practice.
- Discussion 2 on Chapters 7-16 uses the same reply rule. Keep the expectations identical across all four discussions so students learn the standard once.
- The Week 2 attendance questions test the Three Ways definitions. The discussion and the attendance questions should use the same vocabulary.

## Security Considerations

- **Posts are visible to classmates.** When students draw on lab experience, they must not post real company names, internal hostnames, IP addresses, or anything resembling a credential. Say this in the discussion instructions. This is a PLO3 habit that starts in Week 2.
- **Blame culture is a security problem.** Teams that punish whoever reports a problem hear about fewer incidents, and security issues go unreported. The continual learning Way connects directly to incident reporting. Use this connection in the debrief.
- **Attendance codes stay out of the discussion.** The codes are shared in class only. Do not post them in the discussion thread, in course announcements, or in any shared file.
- **Student work stays in the course.** Do not share discussion posts outside the course or use them as examples without permission.

## Modern Context

The Phoenix Project was published in 2013 and The DevOps Handbook in 2016. Both are narrative or practical books rather than standards, and the Three Ways are a teaching framework from that literature. Teams and courses use them as shared vocabulary; no certification body owns them.

Discussion-based assessment is common in online and hybrid courses. Generative AI has changed how easily a generic post can be produced, so the assessment design has shifted toward specific, checkable claims and short follow-up conversations, and away from length.

## What's Current

- **The Three Ways:** still the common vocabulary in DevOps courses and teams. Treat them as a framing lens and avoid presenting them as a standard.
- **Discussion assessment with AI tools:** instructors rely on specific-moment and reply-to-classmate rules plus follow-up conversation, because detection tools are unreliable.

## Reference Links

- https://www.itrevolution.com/ (publisher of the course texts and DevOps resources)
- https://agilemanifesto.org/ (the Agile Manifesto, for the Waterfall and Agile comparison)
- https://www.nist.gov/cyberframework (NIST Cybersecurity Framework, used later for governance)
