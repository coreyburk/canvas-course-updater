# Repo Layout and Tools

Topic file. Linked from [CLAUDE.md](../CLAUDE.md).

## Layout
| Path | Holds |
|---|---|
| `CLAUDE.md` / `AGENTS.md` | Start here. `AGENTS.md` imports `CLAUDE.md` so Antigravity reads the same rules. |
| `docs/` | Topic-specific standards and procedures, linked from `CLAUDE.md`. |
| `CHANGELOG.md` | Session history, newest first. |
| `.claude/skills/` and `.agents/skills.json` | Reusable playbooks (11 skills, discovered by both Claude Code and Antigravity). |
| `courses/{CODE}.md` | Concise per-course live status, IDs, decisions, and pending work (about 5-10 KB). Authoritative. |
| `courses/{CODE}/` | Per-course reference material: lab briefs, audits, reference code, rubric specs. |
| `courses/COURSE-OUTCOME-GUIDELINES.md` | Guidance for writing course outcomes. |
| `archive/courses/` | Archived historical build logs from `courses/{CODE}.md`. |
| `archive/scripts/` | Spent one-off scripts. Course IDs hardcoded; read before reuse. |
| `tools/` | Reusable low-context CLI tools, safe against any course. |
| `quizzes/{CODE}/` | Quiz XML for manual Canvas import. |
| `textbooks/` | Gitignored. Copyrighted, local only. |

## Tools
- `tools/canvas_build.py <input.md> -o <output.html> [--template page-f1|page-f2|lecture|lab-notes|assignment]`: compiles structured Markdown into Canvas-compliant inline-styled HTML and runs `canvas_lint.py` automatically.
- `tools/canvas_sync.py <cmd> --course <CODE_OR_ID> ...`: low-context REST CLI for `list-pages`, `list-assignments`, `pull-page`, `push-page`, `create-page`, `pull-assignment`, `push-assignment`, and `lint-course`. Moves HTML bodies through local files in `scratchpad/`, runs `canvas_lint` before every write, checks `<pre>` preservation after every write, and prints a 3-4 line summary.
- `tools/canvas_lint.py [--fix] <file.html> [--type auto|page|assignment]`: see [canvas-html-standards.md](canvas-html-standards.md).
- `tools/emdash_sweep.py --course <id>`: finds and fixes literal em dashes in assignment names, descriptions, and page bodies. Dry run by default; `--apply` writes. Each hit is handled individually. Prose is fixed even when the same item has an em dash inside a `<pre>` block; that one is reported and left. After each write it re-fetches and compares the item's `<pre>` blocks against the originals (`PRE CHANGED` on drift). `--include-pre` also rewrites em dashes inside code blocks, after checking the `[CODE]` context lines. Page titles are never auto-renamed. A slug moves only if the new title normalizes differently, and Canvas strips `—` and `-` identically.
- `tools/audit_canvas_pages.py --course <CODE_OR_ID> [--weeks 10]`: weekly page coverage audit across student, instructor, navigation, and legacy pages. Reads credentials from the canvas-mcp `.env`.
- `tools/model_cost_check.py [--source all|claude|codex|agy] [--day YYYY-MM-DD] [--days N] [--all-projects] [--billed X]`: reprices tokens used across Claude Code, Codex, and Antigravity on each current model, with live pricing. Read-only, no Canvas calls. `--export DIR` / `--merge DIR` implement the cross-machine push model (see [cost-and-model-choice.md](cost-and-model-choice.md)).
- `tools/create_attendance_quizzes.py --config quizzes/attendance/<CODE>.json [--apply]`: one command for any course's daily Attendance Quizzes. Creates the ungraded survey quizzes (M-F per week, unpublished, one topic-keyword access code each), adds them to the week modules, and writes the unpublished instructor code page. Idempotent. Dry run by default. Codes come from the gitignored `<CODE>.codes.json`. See [`quizzes/attendance/README.md`](../quizzes/attendance/README.md).
