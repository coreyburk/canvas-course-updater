# Session Cost and Model Choice

Topic file. Linked from [CLAUDE.md](../CLAUDE.md). Measured 2026-11-10 from the Claude Code session transcripts in `~/.claude/projects/D--GitHub-Repos-Canvas-Course-Updater/`. Canvas work is unusually expensive per request, and the cause is structural.

## Why cost climbs
- **Cache reads are about 95% of the bill.** Every API call re-reads the whole conversation from cache, and that read is billed. Cost scales with context size per request, not with the number of requests. Nov 10 used 201 requests and cost about $69. Sep 17 used 485 requests and cost about $12.
- **Split sessions by task.** Average context per request was about 125k in September and about 580k on Nov 9-10, a 4.6x swing on the same kind of work. A session carrying 500k+ tokens pays for scrollback it no longer needs. Start a fresh session (or `/clear`) between separable units: between two week pages, or between a course audit and the rewrite it produced.
- **Why Canvas work bloats fast:** `edit_page_content` needs the complete page HTML in one call (see [canvas-api-limits.md](canvas-api-limits.md)), `get_page_content` pulls full bodies, and the roughly 100 `canvas-api` tool definitions plus skills and memory files add about 45k of fixed overhead to every request.

## How to compare models
- **Rank by cache-read price, not headline price.** Cache reads are 70-85% of the bill on this workload, so the usual "$ per MTok input/output" comparison ranks models wrongly.
- **Pricing is valid only when fetched.** Never rank models from a stored table, including the one below. Run `python tools/model_cost_check.py` for a current ranking. It fetches live prices from Anthropic, OpenAI, and Google.
- **Re-check the ranking when a new model ships, not on a calendar.** The cache-read multiplier has improved per generation, so a release can reshuffle the order even when headline prices look similar. Live source: `https://platform.claude.com/docs/en/about-claude/pricing.md`. The pricing table in the `claude-api` skill is a cached snapshot; fetch the page instead.
- **Haiku 5.5 is priced per request by prompt length.** These sessions average about 120k, so most requests bill at the higher row.
- **The usage chart is dated in UTC.** A billing day runs 5:00 PM MST to 5:00 PM MST. Check the hours before concluding a given day was expensive.
- **Transcripts are per machine and per repo.** `model_cost_check.py --source claude|codex|agy|all` reads local logs for all three tools. `--all-projects` widens to every repo on this machine, not other machines. A run on one machine is a partial picture; say so when reporting. For a cross-machine total use the push model: run `--export <folder>` on each machine (aggregate token counts only, no paths or content; refuses a folder inside this public repo), keep that folder outside the repo (OneDrive or a network share), then `--merge <folder>` on any machine. Merge warns about missing, stale, or short-coverage exports. ChatGPT web and Claude Desktop chat leave no readable logs, so they stay uncovered; the Claude console (Group by Product) is the complete source for metered dollars.

## How each agent is billed (2026-11-12)
- **Claude Code:** metered API (`~/.claude/projects/`). Dollars are real out-of-pocket spend. Optimize for dollar cost per finished task.
- **Codex:** ChatGPT Plus subscription (`~/.codex/sessions/`). Dollars are API-equivalent. The real constraint is subscription rate-limit headroom (5h primary and 7d secondary windows, reported by `model_cost_check.py`).
- **Antigravity (AGY):** Google subscription or quota (`~/.gemini/antigravity-cli/conversations/*.db`). Dollars are API-equivalent; usage is decoded from `gen_metadata` protobuf records. Optimize for quota headroom while matching model capability to task complexity.

## Recommendations (re-confirmed 2026-11-12)
- **Claude Code (metered API):** avoid Opus 5 and 4.x Opus. Opus 5.5 is half the cost and better on every axis, and Fable 5.2's high cache-write and output rates make it dearer than Opus 5.5 on this workload. Default to Sonnet 5.5 for template-driven production work (page builds, HTML rewrites, em dash sweeps). Use Haiku 5.5 for mechanical subagent scans. Use Opus 5.5 only when judgment matters more than volume (course structure decisions, multi-option pedagogical audits).
- **Antigravity (quota):** Opus 5.5 uses about 2x the API-equivalent weight of Gemini 4 Argon or Gemini 4 Carbon, or Sonnet 5.5, and about 4.3x Gemini 3.6 or 3.8 Flash. Default to Gemini 4 Argon (Medium) or Sonnet 5.5 for general engineering. Use Gemini 3.8 Flash for routine edits and git operations. Reserve Opus 5.5 or Gemini 4 Carbon for complex architectural or pedagogical design.
- **Codex (ChatGPT Plus):** historical usage was dominated by gpt-5.5, which drove the 5h window peak to 79%. Default to gpt-6.1-terra or gpt-5.4-mini for routine coding, and gpt-6.1-sol or gpt-5.4 for heavier multi-file work. Avoid gpt-5.5 and gpt-6-astra to keep the 5h and 7d windows clear.

## Historical snapshot (2026-11-10, one machine, `D:` path, not current pricing)
Token mix: 118.6M cache read, 0.73M write, 0.31M output.

| Model | Cache read $/MTok | Cost for that day |
|---|---|---|
| Opus 5 | $0.50 | $71.67 |
| Fable 5.2 | $0.20 | $43.49 |
| Opus 5.5 | $0.20 | $33.61 |
| Sonnet 5 | $0.20 | $28.67 |
| Sonnet 5.5 | $0.10 | $16.80 |
| Haiku 5.5 (>100k prompt) | $0.05 | $7.17 |
