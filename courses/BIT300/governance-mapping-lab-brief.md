# BIT300 Week 10: Governance Mapping Lab (15 pts)

**Status:** Draft, unpublished. Point value approved by Corey 2026-12-09. Not yet in Canvas.
**Outcome:** 6 (apply security and governance controls to a delivery pipeline and document the evidence each control produces).
**PLO:** PLO5 (governance). Supports PLO3 (security controls).
**Framework:** NIST CSF 2.0 (six functions: Govern, Identify, Protect, Detect, Respond, Recover).
**Time:** one class session plus homework. Students work alone.

---

## Purpose

Students already built the gates in this course: branch protection and PR review, a secret scan, the pytest stage, a policy scan on the infrastructure plan, and an approval gate on AI-proposed changes. This lab asks students to name what each gate is for, which framework function it serves, and what proof it leaves behind. A control with no evidence is not governance, because nobody can check it later.

---

## Task

1. **Gate inventory.** List each gate in the course pipeline. Use only gates that exist in your own lab repository at the end of week 9. Each row gets one gate, the file or setting where it lives, and the week it was built. *Instructor check: confirm the final gate list against the labs as built. The plan lists gitleaks (week 3), pytest (week 5), the policy scan (week 6), and the AI approval gate (week 7).*
2. **Change-control example.** Describe one change-control situation from the assigned Phoenix reading. The change advisory board appears most in Chapters 4 and 8 of the book (Chapter 6 and Chapter 9 also discuss change approval). The instructor picks the scenario to assign before publishing. Write it in your own words in no more than 100 words. Do not copy text from the book.
3. **CSF mapping.** For each gate, pick the one CSF 2.0 function it serves most directly. A gate can serve more than one function, but pick one for the table and explain any second function in one sentence.
4. **Evidence.** For each gate, name the evidence it produces that someone could check later: a log line, a test report, an approval record, a scan report, a branch protection setting. Say where a reviewer would find it.
5. **Gap.** Name one function (Govern, Identify, Protect, Detect, Respond, Recover) that your gates do not cover well. Propose one control that would close it, and the evidence it would produce.

---

## Deliverable

A single Markdown file in your lab repository, `governance/mapping.md`, with these sections:

| Gate | Where it lives | Week built | CSF 2.0 function | Evidence produced | Where to find it |
|---|---|---|---|---|---|

Then:
- Change-control example (100 words maximum).
- Gap and proposed control (one paragraph).

---

## Rubric (15 pts)

| Criterion | Points | Full credit |
|---|---|---|
| Gate inventory matches the lab repository | 3 | Every gate listed exists in the student's own repo, with a file or setting |
| CSF function mapping | 4 | Each gate mapped to one function with a sound reason. A wrong function name is a partial |
| Evidence named and locatable | 4 | Each gate has a specific evidence item and where to find it |
| Change-control example and gap | 4 | Example is in the student's own words and linked to a gate. Gap names a real function and a control that would produce evidence |

---

## Instructor notes

- Chapter references checked 2026-12-09 against the LMS copy of the book (282 pages, Chapters 1 to 35 in order). The change-control and change-advisory-board material is in Chapters 4 and 8; the assigned scenario should be one of these.
- The CSF 2.0 function names above are the six functions in the framework. Confirm the wording against the NIST publication before publishing.
- Students use the gates in their own repo, so the grade does not depend on anyone else's setup.
