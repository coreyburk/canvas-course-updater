# Rubric Spec: 10B - AI-Assisted SOC Alert Triage

**Total Points:** 100 (sum of Excellent ratings)
**Reusable:** Yes
**Canvas assignment:** 40586715 (unpublished)
**Standard:** rubrics v3.1. Well Formatted Document is Criterion 1 at 15-16 pts. Good = about 70% of Excellent. Three levels only.
**Status:** Draft spec. Not yet entered in Canvas. The `create_rubric` API tool is disabled (returns 500), so enter it in the Canvas UI or confirm another route first.

---

## Criterion 1: Well Formatted Document (16 pts)

**Criterion description:** The submission is professionally formatted, clearly identified, and organized so each part can be found and graded.

- **Excellent (16):** Cover page includes name, course, and assignment. All five deliverable parts appear in the required order with clear section titles. Every screenshot and table is labeled. Formatting is consistent and professional.
- **Good (11):** Cover page is present but missing one item, or one section is not clearly titled. Most screenshots are labeled. Minor formatting inconsistencies.
- **Unacceptable (0):** Cover page missing or lacks identification. Sections are out of order or unlabeled. Most screenshots unlabeled. Hard to grade.

## Criterion 2: Tier 1 Triage (22 pts)

**Criterion description:** Each of the eight alerts is classified (true positive, false positive, or needs escalation), mapped to the best-fitting MITRE ATT&CK technique where one applies, and supported by log evidence.

- **Excellent (22):** At least 7 of 8 alerts are classified correctly. ATT&CK IDs are accurate and specific. Each evidence sentence cites a real log event from the dataset.
- **Good (15):** 5 or 6 of 8 alerts are classified correctly. Some ATT&CK IDs are too broad or slightly off. Evidence is present but thin on some alerts.
- **Unacceptable (0):** Fewer than 5 alerts correct, or the triage is missing, or evidence is not drawn from the logs.

## Criterion 3: AI Output Verification (22 pts)

**Criterion description:** The student checks the AI assistant's output against the raw logs, runs every SPL query, and identifies and corrects errors or unsupported claims.

- **Excellent (22):** At least two AI errors, unsupported claims, or invented fields are identified. Each one cites the log evidence that shows the problem and states the correction. Every SPL query was run and its result reported.
- **Good (15):** Two errors identified, but one correction is incomplete or its evidence is thin. Most SPL queries were run and checked.
- **Unacceptable (0):** No verification shown, or the AI output was accepted without checking, or fewer than two problems identified.

## Criterion 4: Tier 2 Escalation Handoff (22 pts)

**Criterion description:** The one-page handoff gives the next shift a complete, accurate picture and clearly separates what was verified from what was not.

- **Excellent (22):** Timeline is accurate and includes timestamps. Verified evidence is separated from unverified claims. A specific containment action is recommended. Open questions are specific and actionable.
- **Good (15):** Timeline and evidence are present. The verified/unverified split is partial. Containment is recommended but general.
- **Unacceptable (0):** Handoff is missing, incomplete, or mixes unverified AI claims in as facts.

## Criterion 5: AI Use Log and Data Handling (18 pts)

**Criterion description:** Every AI interaction is logged with prompt, output, verification, and changes. No real or personal data was entered into any tool.

- **Excellent (18):** Every AI interaction is logged in the required fields. Verification and changes are recorded honestly, including AI outputs that were wrong. No data-handling rule was broken.
- **Good (13):** Most interactions logged. Some fields are blank or vague. No data-handling rule broken.
- **Unacceptable (0):** Log is missing or incomplete, or a data-handling rule was broken (real logs, credentials, or personal data entered into a tool).

---

**Point check:** 16 + 22 + 22 + 22 + 18 = 100.

## Canvas entry steps (UI)

1. Open the 10B assignment in Canvas, then Edit.
2. Under Rubric, click + Rubric. Name it "10B - AI-Assisted SOC Alert Triage (100 pts)" and check Reusable.
3. Add the five criteria above in order. For each, enter the criterion description and three ratings (Excellent, Good, Unacceptable) with the points shown.
4. Check Use this rubric for grading. Click Create Rubric.
5. Confirm the total shows 100 and the assignment still shows 100 points.
