---
template: page-f2
title: Week 10 | Page 2 - Writing a Decision Memo
week: Week 10 - Governance and Decision Making
---

## Learning Objectives

- Distinguish a decision memo from a summary of a debate, and write a recommendation that names one option and the trade-offs it accepts.
- State the drivers and constraints for a decision in a table that a reader can check against the source.
- Compare hosting and delivery options, including how mobile devices reach each one and how those devices are managed.
- Build a three-year cost table with every assumption stated, every source dated, and missing prices marked as not found.
- Map the main risks of each option to NIST CSF 2.0 functions, and write AI tool decisions with an approval gate and a permission limit.

## Why This Matters

A decision memo is the document a leader reads before committing money, staff time, or risk. Its job is to make a choice possible. A memo that lists every consideration and stops short of a recommendation leaves the reader with more work than before. A memo that recommends an option without naming what it costs, what it gives up, or what would change the answer is a sales pitch. The skill this page teaches is writing the decision in a form a reader can accept, question, and revisit.

This week's decision memo asks you to make a business decision about on-premises hardware, cloud services, mobile access, and AI-assisted tools, using the same evidence discipline you used for the pipeline work earlier in the course. The governance mapping lab uses the NIST CSF 2.0 functions that appear in the risk section of the memo. This page supports PLO4 (business decisions on on-premises, cloud, mobile, AI, and emerging technology) and PLO5 (governance, risk, and compliance), and it builds on the pipeline and security work from earlier weeks.

## What a Decision Memo Is

A decision memo is a short, structured argument for one course of action. It states the problem, lays out the options, shows what each option costs and risks, and recommends one. Every section exists to support that recommendation.

### A recommendation, not a summary of a debate

A debate summary says what people think. A decision memo says what the organization should do. The difference shows up in the sentences. "Some experts believe cloud hosting reduces downtime, while others prefer on-premises control" is a summary. "We recommend the hybrid option, because it meets the availability target within budget, and it accepts a higher operating burden for the database" is a recommendation.

You may cite sources and discuss opposing views, and a strong memo does. But the reader should finish the memo knowing what to approve, what it costs, and what could change the answer.

### The required parts

A complete memo covers drivers and constraints, options, cost, risk and compliance, AI decisions, and a recommendation, in that order. Each section below covers one of them.

## Drivers and Constraints

Drivers are the reasons a decision is being made. Constraints are the limits any option must respect. Put both in one table so the reader can see them before reading the options. Every value in the table should come from a stated source, such as a budget letter, a service agreement, a data classification policy, or a staffing plan.

| Item | Value | Source | Why it matters to the decision |
|---|---|---|---|
| Three-year budget for hosting and tooling | State the figure and whether it is fixed or a ceiling | Budget document with its date | Limits which options can be funded |
| Availability target | State the percentage and the hours it applies to | Service target in the plan | Determines how much redundancy each option needs |
| Data sensitivity | State the classification and any residency rule | Data classification policy | Limits where data may be hosted |
| Staffing | Count of people and their share of time | Staffing plan | Sets how much operating work each option can absorb |
| Largest business risk | One risk, stated as an event and its cost | Risk register or the organization's own statement | Drives which control matters most |

Name one largest risk, the one that would cost the most if it happened, and explain why in one sentence.

## Comparing Options

Hosting and delivery options differ in cost, control, staffing, and how people reach the application. Compare them on the same criteria so the reader can see the differences.

### Hosting and delivery models

- **On-premises only.** The organization owns and operates the servers, storage, and network. It has full control of data location and hardware, and it carries the staffing and capital cost of keeping them running.
- **Cloud-managed.** The application runs on rented infrastructure from a cloud provider, with the provider running the physical hardware. The organization manages the application, configuration, and identity. Costs are usually operating expenses that scale with use.
- **Hybrid.** Some components run on-premises and some in the cloud, often with the data store kept on one side and the front end on the other. Hybrid offers flexibility but adds a network connection that must be secured and monitored.

### Mobile access and device management

Field staff using company phones and tablets add two questions to every option. The first is the access path: how does a device reach the application, and does the path cross the public internet, a VPN, or a managed gateway? The second is device management: who controls the device, and what can the organization enforce on it?

Common device management approaches include:

- **Mobile device management (MDM).** The organization enrolls company-owned devices and can set a passcode rule, install or remove apps, enforce updates, and wipe a lost device.
- **App-level management (MAM).** The organization controls only its own app's data on a device, without managing the whole device. This suits personal devices but gives less control.
- **Conditional access.** The identity service allows access only from devices that meet a rule, such as enrolled, patched, and not jailbroken.

| Option | Mobile access path | Device management | Trade-off specific to this option |
|---|---|---|---|
| On-premises only | Through a VPN or a published gateway into the internal network | MDM with a VPN profile on each device | The gateway becomes a single point of failure and a maintenance task |
| Cloud-managed | Directly to the cloud endpoint over TLS, with identity checks | MDM plus conditional access tied to device state | Device compliance rules depend on the cloud identity service being configured correctly |
| Hybrid | Front end in the cloud, back-end calls to on-premises data through a managed connection | MDM plus conditional access, and a connection monitor | Two environments to patch and monitor, and a link that must stay up |

## Building the Cost Table

A cost table is the part of the memo most likely to be checked, and the part most often wrong. Every number needs an assumption, a source, and a date. A number without those is an estimate in disguise.

### State the assumptions first

List the assumptions before the table. Typical assumptions include the number of users, the number of virtual machines or instances and their size, storage in gigabytes, licence counts, the support tier, the region, and the number of engineers and their share of time. A reader should be able to rebuild your total from the assumptions list.

### Use public pricing and date every source

Public pricing pages and calculators let you build an estimate without a contract. Enter your assumptions in the provider's calculator, record the total, and note the date you checked it. A calculator result from last year is not a current source.

### Mark missing prices as not found

If you cannot find a price, write "not found" in the cell, name the page you searched, and state the date. Do not fill the cell with a number you think is close. An invented price is worse than a blank, because it looks like a checked figure.

### Cost table template

Use this layout for every option. The values below are placeholders for the form only and are not prices.

| Option | Year 1 | Year 2 | Year 3 | Three-year total | Assumptions | Source and date checked |
|---|---|---|---|---|---|---|
| Option name | [amount] | [amount] | [amount] | [sum] | [list the assumptions] | [source name, URL, date] |

### Illustrative example with placeholder numbers

The table below is illustrative only. Every number in it is a placeholder chosen to show the layout, not a price from any provider, and it does not describe a real organization or a real recommendation.

**ILLUSTRATIVE PLACEHOLDER VALUES. NOT PRICES. DO NOT USE IN A MEMO.**

| Option | Year 1 | Year 2 | Year 3 | Three-year total | Assumptions | Source and date checked |
|---|---|---|---|---|---|---|
| On-premises only (placeholder) | 100 | 90 | 90 | 280 | 2 servers, 1 storage array, 0.5 FTE for maintenance (all placeholders) | Not found for hardware refresh cost. Searched vendor sites on the check date |
| Cloud-managed (placeholder) | 60 | 65 | 70 | 195 | 3 instances, 500 GB storage, 150 user licences (all placeholders) | Public calculator for the provider, checked on the date recorded in the memo |

## Mapping Risks to NIST CSF 2.0 Functions

The risk section connects each option's main risks to the six CSF 2.0 functions. Use the functions from the governance page this week. For each risk, name the option it applies to, the single function it falls under, the control that addresses it, and the evidence that control produces.

| Risk | Option | CSF 2.0 function | Control | Evidence the control produces |
|---|---|---|---|---|
| Unapproved change reaches production | All options | Govern | Named approver for production deploys, written in the change policy | Approval record per release |
| Field device with no compliance check reaches data | Cloud-managed | Protect | Conditional access requiring an enrolled, patched device | Sign-in policy report and access log |
| Unknown service account has broad access | Hybrid | Identify | Inventory of service accounts reviewed each quarter | Dated inventory with reviewer name |
| Unauthorized access attempt goes unnoticed | On-premises only | Detect | Gateway and server logs forwarded to a monitored store | Log retention report and alert history |
| Ransomware or failed release stops service | All options | Recover | Tested restore of the last known good version | Restore test record with date and result |

Then list the change-control and approval controls each option needs. On-premises needs a hardware change record, cloud needs approval for infrastructure changes, and hybrid needs both plus approval for the connection between them.

## AI Decisions: Approval Gates and Permission Limits

The AI decisions section names the AI-enabled tools you would allow in the delivery pipeline, and sets the limits on each one. A tool with no approval gate and no permission limit is an unreviewed component in production, and the memo should say so plainly if it is recommended at all.

For each tool, write four things:

- **Tool.** The name, the vendor or project, and the function it performs, such as drafting pipeline changes or reviewing code.
- **Approval gate.** The point where a named human must approve the output before it can affect anything. For example, a reviewer approves each AI-drafted change on a pull request, and a second person approves any change that touches deploy credentials.
- **Permission limit.** What the tool may read, what it may write, and whether it may deploy. A reasonable limit reads the repository, comments on a pull request, and never merges, deploys, or reads production secrets.
- **What stays human.** The DevOps work that a person must still do, and the reason. Approving production deploys, deciding on a rollback during an incident, signing off a threat model, and accepting a risk on behalf of the organization are common examples. The reason should be specific, such as "accountability for an outage cannot be delegated to a tool that has no legal or organizational standing."

| Tool | Approval gate | Permission limit | What stays human |
|---|---|---|---|
| AI code review assistant (placeholder) | Named reviewer approves every comment that leads to a code change | Reads the repository and comments on pull requests. Cannot merge or deploy | Final merge decision, and accepting a finding as not a risk |
| AI pipeline drafting tool (placeholder) | Named reviewer approves each drafted file before merge, and a second reviewer approves changes to deploy steps | Writes to a feature branch only. No access to production credentials | Choice of deployment approach, and production approval |

Enforce the permission limit outside the tool. A tool that is told not to deploy can still be wrong, so the pipeline identity it uses should lack deploy rights. The limit belongs in the platform configuration, which is where a reviewer can check it.

## Writing the Recommendation

The recommendation is the sentence the reader will remember. Make it one option, state the trade-off it accepts, and name the new information that would change it. Use this form:

```text
We recommend [one option] because [the driver it best meets]. This accepts [specific trade-off]. The decision would change if [named new information, with a threshold].
```

The third part is the one most memos skip. A change condition is a fact you could observe: a provider price change beyond a stated percentage, a new data residency rule, a staffing change that removes a named role, or a field device policy that the organization cannot enforce. "If the situation changes" is not a condition. "If the field device management platform cannot enforce a passcode rule on all enrolled devices" is.

Keep the recommendation short. The reader should be able to read it alone and understand what is being approved.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up organization, the Brightwater Parks District: a fictional public agency with about 250 staff and field crews who file inspection reports from tablets. It is not the lab scenario, and the figures are placeholders that show the method.

**Step 1. Write the drivers table.** Record the budget as a three-year ceiling, the availability target, the residency requirement for resident data, the staffing, and the largest risk, which here is an inspection report lost during an outage. Record the source for each row.

**Step 2. Name three options and their mobile paths.** Field crews reach the on-premises option through a gateway, the cloud-managed option through the cloud endpoint, and the hybrid option through a managed connection. Name the device management approach for each.

**Step 3. Write one trade-off per option.** On-premises needs the gateway patched monthly. Cloud-managed depends on identity rules being configured correctly. Hybrid runs two environments and a connection that must be monitored.

**Step 4. Build the cost table.** List the assumptions first, then enter the placeholder figures in the illustrative format above. Write "not found" for any price you cannot source.

**Step 5. Map the risks.** Map the lost-report risk to Recover for the cloud option, since a tested restore addresses it. Map unauthorized access to Detect for the on-premises option. Name the control and evidence for each.

**Step 6. Set the AI limits.** Allow an AI code review assistant that reads and comments on pull requests and cannot merge. Require a named reviewer to approve each change it influences, and keep production deploy approval and incident rollback as human tasks.

**Step 7. Write the recommendation.** Name one option, the trade-off it accepts, and an observable change condition, such as a staffing change that removes the part-time role.

## Source Hygiene

Claims about AI tools and cloud pricing change quickly, so the memo needs sources that are recent and checkable. Two sources from the past two years are required. A source older than that may still be useful for background, but it does not satisfy the rule for claims about AI tools or cloud pricing.

For each source, record the title, author, publisher, URL, and the date you checked the page yourself. A date copied from a search result is not a check.

Use this format for each source entry, with every field filled in from the page itself:

- **Title:** [title]. **Author:** [name]. **Publisher:** [name]. **Published:** [date]. **URL:** [address]. **Date checked:** [your date].

A source older than two years can support background, but it does not count toward the two-source rule. Where possible, cite the original rather than a secondary article about it.

## Security Considerations

Each control in the memo should be a specific setting, rule, or record with a named owner. "The system will be secure" names nothing.

Treat data classification as a design input. If resident data must stay in the country, any option that places it elsewhere is not an option, whatever its cost. Put the classification in the drivers table.

An unreviewed AI tool is a risk because it can change production without a person deciding to. Name the approval gate, name the person who holds it, and remove deploy rights from the tool's identity. Check the provider's data terms before an AI tool sees staff or customer data, since prompts and outputs may be retained. Do not put real credentials, customer data, or device identifiers in the memo.

## Real-World Context

Decision memos in technology organizations often appear as architecture decision records, business cases, or change proposals. The structure is similar: a problem, options, costs, risks, and a recommendation. What has changed is the weight given to AI tools and recurring cloud costs. Recent industry research reports that most technology professionals now use AI tools while many do not fully trust their output, which is why the approval gate and the human-stays list matter. What has not changed is the habit of stating an assumption, dating a source, and naming the trade-off.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Writing a summary of the debate and no recommendation | The reader cannot approve or reject a summary, so the memo does not decide anything | Name one option in the recommendation sentence, and support it in the sections above |
| Estimating a missing price | An estimate looks like a checked figure, which misleads the reader and breaks the sourcing rule | Write "not found," name the page you searched, and record the date |
| Citing a price with no date or no assumption | A price without its assumptions cannot be rebuilt, and a price without a date may be out of date | List each assumption and record the source URL and the date you checked |
| Listing an AI tool with no permission limit | The reader cannot tell what the tool can change in production | State what it may read, write, and deploy, and enforce the limit in the platform |
| Writing a change condition that cannot be observed | "If the situation changes" gives no trigger for revisiting the decision | Name a fact you could check, with a threshold, such as a price change beyond a stated percentage |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| The calculator total does not match the table | A row was copied with the wrong option or the wrong year | Recompute each year from the assumptions list, and check each option separately |
| The pricing page does not show the figure you need | The price depends on region, commitment term, or support tier | Select the region and tier that match your assumptions, and state them in the assumptions list |
| The calculator asks you to sign in | Saved estimates and negotiated rates are tied to an account | Public list-price estimates usually need no account. Record the public estimate and note that negotiated rates were not included |
| The recommendation keeps changing when you reread it | The option was not chosen against a single driver | Name the largest risk, choose the option that best addresses it, and state the trade-off |

## Resources

- [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework) - the CSF 2.0 functions and guidance for the risk section
- [Microsoft Azure](https://azure.microsoft.com/) - the Azure Pricing Calculator and service documentation
- [Google Cloud](https://cloud.google.com/) - the Google Cloud pricing calculator and service documentation
- [Amazon Web Services](https://aws.amazon.com/) - the AWS Pricing Calculator and service documentation
- [Splunk](https://www.splunk.com/) - research summaries on software delivery and AI