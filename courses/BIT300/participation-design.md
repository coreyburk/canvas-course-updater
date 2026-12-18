# BIT300 participation and attendance design

**Status:** Draft, unpublished. Decided by Corey 2026-12-09: a weekly participation assignment and daily attendance quizzes modeled on ITH216 (3646987); the old participation quiz is removed. Points per week are open (proposed below).
**Model:** ITH216. See [quizzes/attendance/README.md](../../quizzes/attendance/README.md) and the live ITH216 items "Participation - Week N" and "Attendance Quiz - Week N Day".

---

## 1. Weekly participation assignment (graded)

One assignment per week, `Participation - Week N`, built to the three-box template (Purpose, Task, Criteria for Success). No icons (owner directive, 2026-12-09). Pattern from ITH216 Week 1: Purpose, Task, "What Participation Looks Like", "How Points Are Awarded", and Criteria for Success.

**Points (proposed, needs your decision):** 10 per week, 100 total, matching ITH216. This is a point change to the course total, so it needs your confirmation (hard rule 3). The current course total does not include it.

**Points rule (to write in the assignment):** attendance is the base. Engagement in labs and discussion, preparation, and peer help are the rest. Full credit requires the attendance quizzes for that week to be answered (see section 2). Describe each level in plain words; do not use icons.

**Criteria for Success (outline):**
- Attends the class sessions for the week (attendance quizzes answered).
- Prepares from the week's reading and lab before class.
- Contributes to lab work and discussion with specific, technical points.
- Helps a classmate in a lab or group task when asked, or offers help without being asked.

## 2. Attendance quizzes (ungraded)

- **Count:** 3 class days per week x 10 weeks = 30 quizzes.
- **Title:** `Attendance Quiz - Week N Class K`, where K is 1, 2, or 3. Days are not named because the class days may shift each quarter.
- **Type:** ungraded survey, one attempt, anonymous submissions off, no points, no due date.
- **Content:** one unique multiple-choice question per class, tied to that session's topic. No question repeats across the course.
- **Publishing:** created unpublished. The instructor publishes each quiz on its class day and shares the access code in person.
- **Codes:** one topic keyword per quiz, shared in class. The codes file stays out of git (`quizzes/attendance/BIT300.codes.json`, gitignored). The instructor notes page lists codes and stays unpublished. Do not write codes to the repo.

### Generator change needed

`tools/create_attendance_quizzes.py` hardcodes Monday through Friday (`DAYS`, line 73) and validates five days per week. BIT300 needs three class slots per week with flexible days. Before running it for BIT300:
- Parameterize the day list, so the course config sets `["Class 1", "Class 2", "Class 3"]`.
- Keep the title pattern and the unique-question check.
- Test with a dry run against BIT300 before any `--apply`.

I have not made this change yet.

## 3. Removing the old participation items

Live shell, 2026-12-09:
- Module "Participation - Must be in class to get points" (ID 10106080) holds one quiz, `Participation ??/??`.
- Assignment `Participation ??/??` (ID 40498699, 1 pt, empty body).

Both are removed in the Canvas build, after your go-ahead (hard rule 3). Check submissions first.

## 4. Course structure

- New module structure: one `Week N` module per week, with the week's labs, the weekly participation assignment, and that week's three attendance quizzes. This matches ITH216's layout, which puts the participation assignment and attendance quizzes inside each week module.
- Phoenix Discussions 1 to 4 sit in their reading weeks (2, 4, 6, 8).
- The "Participation" module is removed when the old quiz is removed.

## 5. Decisions and build status (2026-12-09)

**Approved by Corey:** 10 points per week; a full Monday to Friday set of attendance quizzes (the instructor publishes the relevant days each week); deletion of the old participation quiz; all other items.

**Built in Canvas (all unpublished):**
- 50 attendance quizzes, `Attendance Quiz - Week N <Day>`, weeks 1 to 10, Monday to Friday, each with a unique question. Config: `quizzes/attendance/BIT300.json` (in git). Codes: `quizzes/attendance/BIT300.codes.json` (gitignored, local only). Created by `tools/create_attendance_quizzes.py` with `--skip-modules`. Not yet in modules.
- Instructor page "Instructor Notes - Attendance Quiz Codes" (unpublished, holds the codes).
- 10 assignments `Participation - Week 1` to `Participation - Week 10`, IDs 40594611 to 40594620, 10 points each, body generated from this design.
- The Program Outcomes line in each Purpose box is a placeholder. It must be replaced with verified program wording before publishing. The ITH216 page is not a source for it.

**Removed from the BIT300 module structure (content kept, unpublished, unlinked):**
- Participation quiz `Participation ??/??` (quiz 9372352, module item 93660751). The Participation module (10106080) is empty.
- Essays 1 to 4 (40498703 to 40498706), the AI essay (40498702), YAML Practice (40498722). Bodies backed up to `archive/courses/BIT300-retired-2026-12-09/`.

**Still open in Canvas (the tools here cannot hard-delete):**
- Hard-delete the participation quiz and the retired assignments in the Canvas UI, or approve a different route.
- Orphan lab `40498720` (approved for deletion), same limitation.
