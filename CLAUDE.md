# Canvas Course Updater - Standing Instructions

Start here. Detailed standards and procedures live in `docs/` and `courses/`, linked below. Read the linked file before doing that kind of work.

## Purpose
Corey is an instructor at Neumont University (cburk@neumont.edu), building and auditing courses in an Information Systems and Cybersecurity degree program via the Canvas MCP server (`canvas-api`). Courses in scope share the same Program Outcomes and the BIT221 visual and structural standard.

## Courses
| Code | Canvas ID | Title | Status |
|---|---|---|---|
| BIT221 | 3631198 | Server Administration I - Windows Server 2025 | ✅ Complete (2026-09-08) |
| BIT281 | 3631199 | Hardware Systems | ✅ Complete (2026-09-03) |
| BIT320 | 3644698 | Shell and Administrative Scripting | ✅ Complete (2026-09-12) |
| BIT360 | 3644702 | Applied Systems Operations & Disaster Recovery | 🔧 Remediation in progress (Week 1 first, 2026-10-07) - see courses/BIT360-2026.md |
| PRO221 | 3631288 | Server Admin I - Project: Windows Server | ✅ Complete (2026-09-03) |
| BIT351 | 3631200 | Virtual Systems: Proxmox VE | ✅ Complete (2026-09-03) |
| PRO352 | 3631317 | Virtualization Project: Proxmox (Multi-cluster) | ✅ Complete (2026-09-03) |
| ITH216 | 3646987 | Networking II | ✅ Complete (2026-09-16) |
| BIT300 | 3664301 | Development and Operations | 🗂️ Plan and outcomes approved 2026-11-24; not yet in Canvas - see courses/BIT300.md |
| PRO300 | 3664479 | DevOps Projects | 🗂️ Plan and outcomes approved 2026-11-24; not yet in Canvas - see courses/PRO300.md |

## Where to look
| Need | Read |
|---|---|
| Live status, IDs, decisions, pending work for a course | `courses/{CODE}.md` (check at the start of any session touching that course) |
| Course outcome wording | `courses/COURSE-OUTCOME-GUIDELINES.md` (guidance, not a rule) |
| Canvas HTML rules, em dashes, Criteria box | [docs/canvas-html-standards.md](docs/canvas-html-standards.md) |
| Assignment boxes (Purpose, Task, Criteria) | [docs/assignment-template.md](docs/assignment-template.md) |
| Page visual standard (BIT221) | [docs/visual-template.md](docs/visual-template.md) |
| Building and changing content, low-context authoring | [docs/authoring-workflow.md](docs/authoring-workflow.md) |
| Canvas API behavior and quirks | [docs/canvas-api-limits.md](docs/canvas-api-limits.md) |
| canvas-api MCP server, config, failures | [docs/mcp-transport.md](docs/mcp-transport.md) |
| Repo layout and tool list | [docs/repo-layout-and-tools.md](docs/repo-layout-and-tools.md) |
| Session cost and model choice | [docs/cost-and-model-choice.md](docs/cost-and-model-choice.md) |
| Preparing a course for a term (checklist) | [docs/course-prep-checklist.md](docs/course-prep-checklist.md) |
| Session history | [CHANGELOG.md](CHANGELOG.md), newest first |

## Hard rules
These are the rules whose breach causes a published error, lost content, or a privacy problem. Everything else in `docs/` is a standard or a procedure.

1. **Canvas is the source of truth.** Pull the live page or assignment before rewriting it. Never reconstruct content from general knowledge, an outline doc, or memory. When they diverge, fix the doc to match Canvas.
2. **Nothing reaches students unreviewed.** Keep new content unpublished until Corey has reviewed it. Make no Canvas writes, publishes, or deletions without his go-ahead.
3. **Confirm first** for structural or destructive changes: new page structures, deleting or merging content, and rubric point changes.
4. **Every page or assignment update replaces the whole body.** Send the complete HTML in one call. Partial sends silently drop content. See [docs/canvas-api-limits.md](docs/canvas-api-limits.md).
5. **No em dashes in anything that goes to Canvas.** Use space-hyphen-space. Check the literal character `—`, not the HTML entity.
6. **Do not fabricate Program Outcome language.** Use only PLO wording verified from Canvas content.
7. **The GitHub repo is public.** Never commit credentials, student data, or copyrighted course material. `textbooks/` is gitignored.

## Working style
Corey doesn't want timeline estimates, sycophancy, or hedging. Be direct, concise, and willing to push back. Confirm before big structural or destructive actions; don't ask permission for routine, established-pattern work.
