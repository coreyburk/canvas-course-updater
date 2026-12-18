# BIT300 page build spec (2027 run, Canvas 3664301)

Shared rules for every page built for the new BIT300 structure. Read this file first, then the brief you were given.

## Sources (read what your brief names; do not work from memory of the product)
- Course plan, v2 (authoritative): `courses/BIT300.md`. Use the sections "v2 redesign", "Outcomes (syllabus five)", "Weekly map v2", "Tooling decisions", and "What moves to PRO300". Section 11 (week 6) and section 12 (discussions) are detail for those weeks; where they conflict with the v2 weekly map, the v2 map wins and you note the conflict in your report.
- Attendance and participation: `courses/BIT300/participation-design.md`.
- Week 10 memo brief: `courses/BIT300/decision-memo-brief.md`. Governance lab brief: `courses/BIT300/governance-mapping-lab-brief.md`.
- Week 7 AI lab and Track A sandbox: `courses/BIT300/ai-lab-sandbox.md`.
- Phoenix Discussion prompts: `courses/BIT300/discussion-prompts.md`.
- Retired v1 lesson plans (idea source only, not a structure to copy): `scratchpad/bit300-old-outline.txt`. It describes the 2026 course. Use its classroom exercises and discussion questions where they still fit v2. Drop anything tied to retired labs (YAML Practice, essays, the 12 Days of Christmas exercise, Module 9 AI essay).
- Attendance quiz questions by week: `quizzes/attendance/BIT300.json`. Keep instructor notes consistent with those topics.

## Hard rules (apply to every page)
1. **Unpublished.** Every page you build is for Corey's review. Do not add anything that suggests publishing.
2. **No em dashes.** Never write the literal character U+2014. Use space-hyphen-space (" - "). Check your draft for it before reporting.
3. **No icons or glyphs.** No checkmarks, warning signs, arrows, emoji, camera or screenshot icons, or symbols such as ✓ ⚠ → ✗ ★. Mark a screenshot in bold text, for example "**Screenshot required:** the Jenkins job page." Write "then" or "to" instead of arrows. Use ">" only inside code.
4. **No fabricated program outcomes.** Refer to PLO1 to PLO5 by number only. Do not write PLO wording of your own. Course outcomes are the five in the course syllabus, quoted here: (1) Define DevOps and understand why DevOps is needed by enterprises. (2) Learn the concepts and practices behind the DevOps methodology. (3) Analyze, compare and contrast traditional software and infrastructure deployment methods with the most common DevOps deployment methods. (4) Understand and implement release management, configuration management and monitoring in DevOps. (5) Gain hands-on experience with varying DevOps applications and toolsets used within the enterprise. Outcome-to-assessment mapping is in the "Learning Outcomes" table of the course outline.
5. **Copyright.** The Phoenix Project and The DevOps Handbook are copyrighted. Paraphrase. Use at most one short quote per page, under 15 words, with attribution. Never reproduce passages, chapter summaries that track the book's text, or discussion prompts that copy a book line. Refer to chapters by number and to ideas in your own words.
6. **Accurate tool facts.** Commands, versions, package names, and file paths must be ones you are confident in. Where you are not sure, write the step in general terms and add a line that starts "Verify at build:" so Corey can check it. Do not invent URLs. In Reference Links, link only to a domain's top-level documentation page (for example https://docs.docker.com/, https://docs.ansible.com/, https://www.jenkins.io/doc/, https://opentofu.org/docs/, https://git-scm.com/doc, https://www.nist.gov/cyberframework, https://www.zabbix.com/documentation/). Do not link to a Canvas page, a course file, or a video you have not checked.
7. **No time-box language.** No "50 min", "if time permits", "before class", "after class", or "Day 1". The course runs three class sessions a week on days that change each quarter, so do not name days.
8. **No point values** in student resource pages. Instructor notes may name the graded item and its points from the v2 weekly map, but no rubric detail.
9. **No cross-page references.** Do not write "see Week 3 page", "Looking Ahead", "Connects to", or "Student resource page:". Say "builds on Git from earlier weeks" in plain words instead.
10. **No solutions** to graded labs or quiz answers in student pages. Teach the technique on different sample data.
11. **Security thread.** Every week names at least one security point in its notes and resource pages, with the PLO3 link where relevant.

## Format

### Instructor Notes (template: `lecture`)
Write one Markdown file per page with this frontmatter:
```
---
template: lecture
title: Instructor Notes - Week N | Page M - Topic
week: Week N - Topic Area
---
```
Required H2 sections, in this order:
- `## Learning Objectives`: 4 to 6 short, measurable objectives (bullets).
- `## Key Teaching Points`: one flat bullet list, 8 to 14 points. No sub-headings inside the list.
- `## Lecture Content: <Section Title>` (one or more sections): explanation in paragraphs, with bullets where they help. Use `> **Teaching note:** ...` for classroom advice and common misconceptions.
- `## Classroom Exercises`: 2 to 4 exercises or discussion prompts, each with the expected answer or the point to draw out.
- `## Lab Setup and Scaffolding`: prerequisites from earlier weeks, environment needs, expected trouble spots and fixes. Name the lab items by their title.
- `## Dependencies and Interactions`: how this topic depends on and affects infrastructure, security, and other tools.
- `## Security Considerations`: risks, mitigations, and mistakes that weaken security.
- `## Modern Context`: what has changed recently and what has not, in plain terms. Use years where they matter, and avoid claims you cannot support.
- `## What's Current`: 3 to 5 bullets, each `**Topic (year range):** current state`.
- `## Reference Links`: 3 to 5 links, top-level domains only (see rule 6).

Week 1, page 1 also includes a `## Course Intro Notes` section (first-session housekeeping: the course outcomes, grading categories, the attendance and participation routine, and the lab machines).

Length: 1,200 to 2,500 words per page.

### Student Resource Pages (template: `page-f1`)
Write one Markdown file per page with this frontmatter:
```
---
template: page-f1
title: Week N | Page M - Topic
week: Week N - Topic Area
---
```
Required H2 sections, in this order:
- `## Learning Objectives`: 4 to 6 action-oriented objectives (bullets).
- `## Why This Matters`: 1 to 2 paragraphs tying the skill to real operations and to this week's lab.
- Core sections (`## <Concept>`, with `###` sub-headings): definitions, real command syntax with realistic output, and comparison tables where options are being weighed.
- `## Applied: Hands-On Walkthrough`: a step-by-step worked example on sample data that is not the graded lab data.
- `## Security Considerations`: risks and secure practice for this topic.
- `## Real-World Context`: how industry uses this, and what changes versus what stays the same.
- `## Common Mistakes to Avoid`: a table with the columns Mistake | Why It's Wrong | How to Fix (3 to 5 rows).
- `## Troubleshooting`: a table with the columns Problem | Cause | Solution, where the topic has install or runtime errors.
- `## Resources`: 3 to 5 links, top-level domains only (see rule 6).

Code blocks use fenced blocks with a language tag. Show expected output where it helps.

Length: 2,000 to 3,500 words per page.

## Output and checks
1. Write each page to `courses/BIT300/pages/<slug>.md`, where `<slug>` is `inst-wN-pM-topic` for instructor notes or `stud-wN-pM-topic` for student pages (lowercase, hyphens, no spaces).
2. Compile: `python tools/canvas_build.py courses/BIT300/pages/<slug>.md -o scratchpad/bit300-pages/<slug>.html`. Create the output folder first if it is missing.
3. Lint: `python tools/canvas_lint.py scratchpad/bit300-pages/<slug>.html`. Fix every error. Re-run until it reports zero errors.
4. Check your Markdown for the literal em dash character and for any glyph listed in rule 3. Grep the file. Fix any hit.
5. Do not push to Canvas. Corey's reviewer step and the wiring step are handled separately.

## Report back (keep it short)
Return one line per page: slug, word count, lint result, and any "Verify at build:" items. Then list any conflicts you found between sources and how you resolved them. Do not paste page content into your reply.

## Template-baseline rules (2026-12-14, applies to every page; overrides earlier notes where they conflict)

These pages are the baseline for future courses. Each new course copies them and edits them for its own term. The page text must hold only course content and teaching guidance that holds across terms.

Remove from the page text:
- Canvas IDs, course IDs, item IDs, Canvas URLs, repo paths, file names, folder names, and build-tool names.
- Years and dates: run years, start dates, first-meeting dates, and dated deadlines. A year is allowed only where it dates an industry fact (for example "as of 2024"), not where it places the course.
- Run and term words: "this run", "this term", "this quarter", "the 2027 run", "the current run".
- Decision history: "approved", "decided", "decision log", "Corey", "the plan", "v1", "v2", "retired", "superseded", "previously", "old outline", "earlier version", "open item", "conflict", "to confirm".
- Process notes and verification notes: "Verify at build", "Verify:", "Confirm before publishing", "to be verified". Do not leave these in the page. If a fact is uncertain, write the concept without the uncertain detail (a version number, a flag, a menu label, a price, a licence term). Do not put the uncertain detail in a caveat.
- Other course codes (PRO300, BIT221, and so on) and the institution name. Write "the follow-on course" or "later courses" where a reference is needed.
- Point values, in instructor notes and student pages. Write "graded lab" or "graded discussion" instead. Points belong only in the course outline, as baseline defaults.
- Day names and day counts. Write "one attendance quiz per class session; the instructor publishes the sessions each week".

Keep:
- Teaching content, concepts, examples on made-up data, lab scaffolding described in general terms, security points, modern-context points, and the section structure in SPEC.md.
- Canvas assignment names with their [L] or [Q] prefix. Lab names follow "[L] Lab W.N: Title", where W is the week and N is the lab order within that week (for example, "[L] Lab 4.2: Manual vs Automated"). Week 10 carries the decision memo as Lab 10.2.

Report back: the slugs you changed, one line per fact you could not verify (slug and item, in one line each), and any blocking problem. Do not edit any file other than the ones you were assigned. Do not call any Canvas tool.
