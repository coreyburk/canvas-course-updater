# Course Prep Checklist

Topic file. Linked from [CLAUDE.md](../CLAUDE.md). Use it at the start of any course build, rebuild, or term. Each step names the hard rule or standard it protects. Work top to bottom. Do not skip the confirmation steps, even when the change looks small.

Mark each item done with its date in the course's `courses/{CODE}.md` file.

---

## 0. Confirm the target

- [ ] Canvas ID and term confirmed. Name the live shell (for example BIT300 is 3664301, the 2027 run; 3602377 is last year's run and is not used).
- [ ] Start date, end date, and class schedule recorded in `courses/{CODE}.md`.
- [ ] Dependencies noted (for example BIT300 is the prerequisite for PRO300).

## 1. Approve decisions before building

- [ ] Outcome set approved in writing. Guidance: [COURSE-OUTCOME-GUIDELINES.md](../courses/COURSE-OUTCOME-GUIDELINES.md). Each outcome maps to a PLO and an assessment.
- [ ] Point values approved for every graded item. Rubric point changes need explicit confirmation (hard rule 3).
- [ ] Tools approved by the instructor (for example OpenTofu, moto, a cloud target, a sandbox).
- [ ] Accounts and data policy checked. Students will use third-party services: GitHub, a Student Developer Pack, an AI tool, or a cloud emulator. Confirm the institution approves each, and write down the fallback when it does not.
- [ ] Open items in the course plan closed or explicitly deferred, with a reason.

## 2. Verify the facts the course will cite

- [ ] Licence and current version of each tool, checked on the official site (not a search snippet). Record the date checked.
- [ ] Pricing and service limits checked on the official page. Cloud pricing changes, so note the date.
- [ ] Reading ranges checked against the book. Use the LMS copy only for chapter structure; reproduce no text.
- [ ] Framework names and function names checked against the publication (for example the NIST CSF 2.0 function list).
- [ ] Any claim in a student-facing page that a source supports is recorded with its source in the course file.

## 3. Audit the live Canvas course (read-only)

- [ ] List modules with their items, and list assignments with points. Use the read tools (`list_modules`, `list_module_items`, `list_assignments`, `list_pages`). Do not pull full page bodies unless rewriting them.
- [ ] Note orphan items (in no module), placeholder titles (for example `??/??`), duplicate titles, and stray published pages.
- [ ] Note the publish state of every module and item. Record anything published that should not be.
- [ ] Compare the live structure against the course plan. Write down every difference.

## 4. Clear hygiene, with confirmation

Each change below is structural or destructive. Confirm it with the instructor first (hard rule 3).

- [ ] Delete or merge orphan items, after checking submissions. Check for submissions before deleting.
- [ ] Set real titles and points for placeholders.
- [ ] Move or unpublish stray pages into the right module.
- [ ] Create or repoint missing guide pages.
- [ ] Replace instructor placeholders (for example `[INSTRUCTOR_GITHUB_HANDLE]`).
- [ ] Remove or archive pages that are not student content.
- [ ] Run `python tools/emdash_sweep.py --course <ID>` as a dry run. Review every hit. Then run with `--apply`. Check that `<pre>` blocks are unchanged.
- [ ] Run `python tools/canvas_sync.py lint-course --course <ID>`. Fix the reported errors per item, with `tools/canvas_lint.py --fix` for mechanical cases.

## 5. Build content in the repo first

- [ ] Draft every new page, lab, and rubric in Markdown or HTML under `courses/{CODE}/`. Nothing goes to Canvas from a draft that has not been reviewed.
- [ ] Build HTML with `tools/canvas_build.py`. Check the output with `tools/canvas_lint.py`.
- [ ] Each lab is tested on a clean build of the lab environment. Record the time it takes.
- [ ] Each lab is timed against the class period. A lab that cannot be finished in class moves to homework, and the syllabus states the homework load.
- [ ] Every AI or cloud tool step has tested instructions a student can follow. Include the troubleshooting steps.

## 6. Review

- [ ] Instructor reviews each draft. No Canvas write happens before this (hard rule 2).
- [ ] Rubrics checked: point totals match the graded item, and the rubric lists criteria the lab actually grades.
- [ ] Discussion prompts checked: one prompt per reading unit, with no single right answer.

## 7. Build the Canvas course (unpublished)

- [ ] Confirm the approved structure in writing before creating or deleting modules (hard rule 3).
- [ ] Send every page or assignment update as the complete body in one call (hard rule 4). See [canvas-api-limits.md](canvas-api-limits.md).
- [ ] Module order set with the reposition technique in [canvas-api-limits.md](canvas-api-limits.md). Check with `list_module_items` after each move.
- [ ] Every new item is created unpublished.
- [ ] Re-fetch each changed item after the write and confirm the content is there. Canvas can show stale data right after a write.
- [ ] Points, due dates, and rubric links set on each graded item.

## 8. Publish week by week

- [ ] Publish one week at a time, after the instructor approves that week (hard rule 2).
- [ ] After each publish, check the student view of the week: links, downloads, and due dates.
- [ ] Hidden items (Lesson Plans, instructor pages) stay unpublished.

## 9. Pre-term checks

- [ ] Every link in the course opens from a student account, not only the instructor view.
- [ ] Every student-facing tool step has been run from start to finish by someone who has not seen it before, on a clean environment.
- [ ] Accounts for students are confirmed for each third-party tool, or the fallback is in place.
- [ ] The course evaluation and extra-credit items are checked.
- [ ] Syllabus and schedule match the Canvas structure.

## 10. Close the session

- [ ] Update `courses/{CODE}.md` with the status, decisions, and open items, dated.
- [ ] Add a CHANGELOG entry (newest first).
- [ ] Commit and push only after the instructor says to. Commit only the files from this work; leave unrelated changes alone.
