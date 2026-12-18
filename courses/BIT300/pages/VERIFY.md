# BIT300 page sources: verify list (repo only, not for Canvas)

Status after the 2026-12-14 restore pass. Lab commands, exact steps, paths, and config lines were restored from the pre-sanitization Canvas copies (`scratchpad/bit300-pre/`). The items below are what is still open. Each needs a decision or a check before the pages go to Canvas.

## Lab gaps: content is missing in the Canvas source too (write it, then test it)
- stud-w5-p2 (GitHub Actions to GHCR): no build, docker login, or push steps appear anywhere in the Canvas version.
- stud-w5-p1 (Jenkins with pytest): Step 2 never gives the JUnit report path or arguments. The text points to an "Applied walkthrough" that does not contain them.
- stud-w5-p1 Step 1: output shows tests/test_converter.py:4, but the assertion is on line 5 of the file as written.
- stud-w8-p2 Step 5 and inst-w8-p3 (deployment lab): no proxy config file, reload command, or concrete switch commands in the Canvas version.
- inst-w9-p2 (Zabbix install, hosts, triggers): no install, host, item key, trigger expression, or menu steps. "Show the form in a code block" has no code block.
- inst-w9-p3 and inst-w9-p4 (metrics analysis, web monitoring, alerting, optional workstation lab): no executable steps, only "Verify at build" notes.
- inst-w10-p1: the approval setting name is unnamed in the Canvas version.
- stud-w3-p3 and inst-w3-p3 (gitleaks and git filter-repo): no install command for gitleaks or git-filter-repo, and no pre-commit command. The restored scan commands omit --redact, though the text says to redact every run.
- stud-w3-p3 walkthrough Step 6: the filter-repo path weather-alerts/config.local.toml does not match the history (config.toml was committed in Step 2).
- stud-w1-p1: the Ubuntu drop-in file name is never specified ("a file name you choose"), so the hardening step cannot be completed as written.
- stud-w1-p2: port-forwarding fallback has no field-level steps (rule name, protocol, ports).
- stud-w7-p2 and inst-w7-p2: the pytest==8.3.3 pin is unverified; the lab's "exact steps are not yet written" line looks out of date.

## Canvas text that may be wrong (kept as-is; verify and fix)
- inst-w6-p2: "Jenkins work in the follow-on course" is wrong for this course; Jenkins is Week 5.
- inst-w3-p1: "commits with no author name" is wrong; Git refuses or fills in the identity.
- inst-w1-p2: "in older versions it is under the File menu" may be out of date.
- stud-w1-p3: "separates Continuous Delivery from the next term" is unclear; "A teaching note:" label appears on a student page.
- stud-w4-p2: "A restart would end them" (sshd reload vs restart) may be inaccurate on Ubuntu.
- stud-w5-p2: actions/checkout@v4 may be superseded; checkout version is now a pinned placeholder.
- stud-w6-p3: provider version "~> 2.5" restored but not checked against the registry.
- stud-w6-p1: Docker Desktop licensing sentence (time-sensitive) was not restored.
- inst-w10-p1: the Mint runner and Ubuntu deploy target gate note reads as history; may be out of date.
- inst-w10-p2: Canvas numbers Exercise 1 and Exercise 3 only; there is no Exercise 2.
- stud-w10-p2: the restored DORA claim cites a source that is no longer on the page (unsourced). The Source Hygiene sample entries were not restored because they carried dates.
- stud-w8-p1: a restored "three days" lead time in the Three Ways table is unclear.
- inst-w8-p4: Discussion 4 "Chapters 30 to 35" is unverified against the book.
- inst-w2-p2: chapter ranges (1 to 6, 7 to 16, 30 to 35) and the 35-chapter count are unverified.
- Placeholder left in Canvas text: [INSTRUCTOR_GITHUB_HANDLE] appears in inst-w3-p1, inst-w3-p2, and inst-w3-p4. Replace with the instructor's handle or the generic wording.

## Decisions for Corey
- Prose years kept as industry facts (the year-tag bullets are removed, but these prose lines still carry years): inst-w2-p2 (publication years 2013 and 2016); inst-w7-p1 ("since 2021," "Years matter here" paragraph); inst-w7-p4 ("from about 2023," "Years matter here" paragraph); inst-w10-p1 ("released in 2024"); stud-w10-p1 ("published ... in 2024"). Remove or keep.
- Cross-page references to other weeks (for example "Week 9 monitoring work" in inst-w10-p2, "the Week 8 discussion" in inst-w9-p1, "the governance lab" links) conflict with the no-cross-page-references rule. Keep as course-structure references or reword.
- Renamed: the Week 10 Page 3 source file now has a neutral name (inst-w10-p3-course-close-and-follow-on-handoff.md).
- Attendance quiz count and schedule (50 built, Monday to Friday, versus a three-session plan).
- Week 7 reading (Handbook Part VI or Phoenix chapters 30 to 35).
- Track A data-policy approval for the AI pipeline lab; the institutional approval for the AI tool is an open item.
- Week 5 OIDC comparison (needs a cloud account).
- Week 6 Docker Basics part 3 as homework; OpenTofu policy scan as a graded deliverable.
- Zabbix points in Canvas (10, 25, 25, 18, 20) versus the plan (40, 30).
- Kanban (Canvas assignment 40498717) is still graded in Canvas; the plan says in-class with no points.
- inst-w10-p2 budget and availability figures and discount terms were dropped; decide whether to restore any.
- Week 2 discussion point value and rubric wording (open item).
