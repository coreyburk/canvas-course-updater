# BIT360 Week 10 Draft: 10A - AI-Assisted SOC Alert Triage

**Status:** DRAFT for Corey's review. Nothing in Canvas has changed. Unpublished until approved.
**Proposed replacement for:** 10A - Guest Speaker Write-up (Canvas 40244729, 100 pts, due 2026-12-11), which is a filler slot because guest speaker sessions are full.
**Also replaces:** nothing else. 10A Cybersecurity in the News - Extra Credit (40244728) stays as is.
**Points:** 100. **Due:** 2026-12-11 (same as the item it replaces).
**Constraint:** The course ends 2026-12-12, so this is a one-week assignment. Keep the lab scoped to about two hours.

---

## Purpose

A SOC (Security Operations Center) turns raw alerts into decisions. Analysts triage most alerts at Tier 1, escalate confirmed or unclear incidents to Tier 2, and write handoffs that let the next shift act. Industry SOCs now use AI assistants to summarize logs and draft queries. Analysts who use these tools well verify every claim before acting on it. In this assignment you triage alerts in the same way and use an AI assistant as a junior analyst whose output you must check.

## Task

Use the synthetic log dataset provided in the Week 10 folder (generated from the 6A Splunk lab; no real or third-party data).

**Part 1 - Tier 1 triage (40 pts of the rubric).** Triage eight alerts in Splunk. For each alert, record:
- Classification: true positive, false positive, or needs escalation
- The MITRE ATT&CK technique ID that best fits, if any
- One sentence of evidence from the logs

**Part 2 - AI-assisted analysis (logged).** Choose three of the eight alerts and use the approved AI assistant to:
- Summarize the related log events
- Draft one SPL query that would find related activity across the dataset
- Propose a triage hypothesis

Record every prompt and the AI's output in the AI Use Log (template below).

**Part 3 - Verify the AI (25 pts).** For each AI output, check it against the raw logs. Identify at least two errors, unsupported claims, or invented fields. Correct each one and state the evidence.

**Part 4 - Escalate and hand off (25 pts).** Escalate one incident to "Tier 2." Write a one-page shift handoff that includes: what happened, the timeline, the evidence, what you verified and what you did not, the containment action you recommend, and the open questions for the next shift.

**Part 5 - AI Use Log (part of the grade above).** Complete the log for every AI interaction.

### AI Use Log template

| # | Alert | Prompt (summary) | AI output (key claim) | Verified? (Y/N, evidence) | What you changed and why |
|---|---|---|---|---|---|

### Data handling rules

- Use only the provided synthetic dataset. Do not paste real logs, credentials, or personal data into any tool.
- Use only the approved AI tool named in the course AI Tools Policy.

---

## Criteria for Success

| Criterion | Points |
|---|---|
| Tier 1 triage: classifications, ATT&CK IDs, and evidence are correct for at least 7 of 8 alerts | 25 |
| AI verification: at least two AI errors found, evidenced, and corrected | 25 |
| Escalation handoff: complete, accurate, separates verified facts from unverified claims | 25 |
| AI Use Log: complete, honest, and no data-handling violations | 25 |

---

## Instructor notes (not for students)

- **Dataset:** Generate eight alerts and supporting logs in the 6A Splunk instance. Seed two AI traps: one alert where a plausible AI summary invents a field, and one where an AI-written SPL query returns wrong results. Record the answer key here, not in Canvas.
- **Tier model:** T1 triages and enriches; T2 investigates and contains; T3 handles malware and forensics. Students work at T1 and escalate to T2 (the instructor).
- **Frameworks to cite in the student primer page (verify text before publishing):** NIST SP 800-61 Rev. 3 (incident response recommendations, aligned to CSF 2.0), MITRE ATT&CK.
- **Student-facing SOC primer page:** Needed before the lab. Keep it to what the lab uses: alert lifecycle, tiers, ATT&CK technique IDs, and handoff structure. Do not spoil the answer key.
- **Training link:** Week 10 training (Cyber Crisis Management, 40386646, 50 pts) stays as is. If Corey wants a SOC-operations training course, find one on LinkedIn Learning and verify its title and duration before linking it.
- **Source of truth:** Canvas is the source of truth for the rest of Week 10. Pull the live 10A guest speaker write-up and its rubric before deleting anything.

## Open decisions for Corey

1. Approve replacing 10A Guest Speaker Write-up (structural change, hard rule 3).
2. Approve the approved AI tool name for the course AI Tools Policy.
3. Confirm the dataset approach (synthetic from 6A) versus an existing public SOC dataset, which would need a license check.
