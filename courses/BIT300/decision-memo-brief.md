# BIT300 Week 10: Decision Memo (50 pts)

**Status:** Draft, unpublished. Rubric approved by Corey 2026-12-09. Not yet in Canvas. Replaces the "DevOps in the Age of AI" essay (`[E] DevOps in the Age of AI`, 50 pts, Module 9).
**Outcomes:** 1 (evaluate delivery models and recommend one), 6 (governance evidence), 7 (AI decisions with approval gates).
**PLO:** PLO4 (business decisions on on-premises, cloud, mobile, AI, emerging technology). Risk and compliance content also supports PLO5.
**Format:** a structured worksheet. No word-count requirement. Graded by checklist against the rubric.

---

## Scenario (for students)

A regional organization has about 300 staff. It runs an internal web application. Office staff use it from desktops. Field staff use it from company-issued phones and tablets. Leadership is deciding three things:

1. Where to host the application (on-premises, cloud-managed, or a mix).
2. How to deliver changes to it (the current process is manual deployment about once a quarter).
3. Whether to adopt AI-assisted tools in the engineering pipeline.

The organization is fictional. Do not name a real organization, vendor contract, or person.

**Constraints given to students:** budget of $150,000 over three years for hosting and tooling combined; a target of 99.5% availability during business hours; customer data that must stay in the country; a team of four platform engineers, one of whom is part-time.

*Instructor note: these constraints are a starting point. Adjust the figures before the first offering so students cannot copy a prior year's answer.*

---

## Required sections

Each section maps to a rubric row below.

1. **Business drivers and constraints.** Restate the budget, availability target, data sensitivity, and staffing in one table. Name the single biggest risk to the business.
2. **Options.** At least three options, for example on-premises only, cloud-managed, and hybrid. For each, state the mobile access it provides and how field staff reach the application. Name the mobile device management approach (who controls the device, what the organization can enforce).
3. **Cost.** A three-year cost comparison for every option. State each assumption (headcount, instance size, licence count, support tier). Use public pricing pages or calculators, which need no account. Cite the source and the date you checked it. **Do not invent prices.** A missing price is marked "not found," not estimated silently.
4. **Risk and compliance.** Map each option's main risks to the NIST CSF 2.0 functions: Govern, Identify, Protect, Detect, Respond, Recover. For each option, name the change-control and approval controls it needs.
5. **AI decisions.** Name the AI-enabled tool(s) you would allow in the delivery pipeline. For each one, state the approval gate and the permission limit (what the tool may read, write, and deploy). Then list which parts of DevOps stay human and why.
6. **Recommendation.** One option. State the trade-offs it accepts. State what new information would change the decision.

**Sources:** at least two sources from the past two years for claims about AI tools or cloud pricing. Give title, author or publisher, URL, and the date you accessed it.

---

## Worksheet fields (checklist form)

| Field | Required content |
|---|---|
| Business drivers table | Budget, availability, data sensitivity, staffing, top risk |
| Options table | Option name, hosting model, mobile access path, MDM approach |
| Cost table | Option by year (Y1, Y2, Y3), total, assumption list, source and date |
| Risk table | Risk, option it applies to, CSF 2.0 function, control, evidence the control produces |
| AI decisions list | Tool, approval gate, permission limit, what stays human |
| Recommendation sentence | One option, trade-off accepted, what would change the decision |
| Sources list | Title, author or publisher, URL, date accessed |

---

## Rubric (50 pts)

| Criterion | Points | What full credit looks like |
|---|---|---|
| Options and trade-offs, including mobile access | 15 | Three or more real options. Each has a stated mobile path and at least one trade-off that is specific to it |
| Cost analysis with stated assumptions and sources | 10 | Three-year table for every option. Every number has an assumption and a dated source. No invented figures |
| Risk and compliance mapped to NIST CSF 2.0 | 10 | Each main risk mapped to one CSF function, with a named control and the evidence it produces |
| AI and emerging-technology decisions, with approval gates | 10 | Named tool, a specific approval gate, and a permission limit. The human-stays list is specific |
| Clarity, recommendation, and citations | 5 | One recommendation with stated trade-offs and a change condition. Sources meet the two-source, two-year rule |

**Scoring notes for the grader:**
- Each row is scored at four levels (full, most, partial, missing). Map partial and missing to the points in the table as needed. Use whole points.
- A missing price is not a zero if the student marks it "not found" with a source attempt. An invented price is a zero for the cost row.
- A cost figure with no date is a partial.

---

## Grading check (before release)

- Confirm the rubric points total 50.
- Confirm the scenario figures match the week 10 lecture so students use the same assumptions.
- Confirm the two-source rule and the NIST CSF 2.0 function names with the framework itself before publishing.
- Set the due date to the end of week 10.

---

## Open items

- Scenario figures: confirm the budget and availability numbers with Corey before publishing.
- Check the current public pricing sources students will use before the course starts (cloud pricing pages change).
