# Authoring Workflow

Topic file. Linked from [CLAUDE.md](../CLAUDE.md). How to build and change Canvas content without wasting context or breaking pages.

## Before authoring a session
- Verify current Canvas state before writing: `python tools/canvas_sync.py list-pages --course <CODE>`, `list-assignments`, or `get_course_structure`. Do not assume a prior session's state still holds.
- Check the course file: `courses/{CODE}.md` holds live status, IDs, decisions, and pending work.
- Read actual source before rewriting: pull the live page or assignment with `get_page_content` or `get_assignment_details`, not from general knowledge or an outline doc.

## Low-context HTML authoring
Never pass 20-35 KB HTML bodies through MCP tool arguments (`get_page_content`, `edit_page_content`, `create_page`, `update_assignment`). Each pass puts 3-4 copies of raw inline-styled HTML into scrollback, roughly 100k tokens per page. Instead:

1. **Pull to disk:** `python tools/canvas_sync.py pull-page` (or `pull-assignment`) writes the HTML to `scratchpad/` and prints a 4-line summary.
2. **Author in Markdown, compile deterministically:** for new or rebuilt pages and assignments, write structured Markdown (`template: page-f1 | page-f2 | lecture | lab-notes | assignment`) and compile with `python tools/canvas_build.py <in.md> -o scratchpad/<out.html>`. This cuts LLM output tokens by about 65% and guarantees compliant inline CSS.
3. **Push from disk:** `python tools/canvas_sync.py push-page` / `create-page` / `push-assignment` runs `tools/canvas_lint.py` before writing and verifies `<pre>` integrity afterward.
4. **Isolate multi-page builds across subagents:** build one page per subagent so HTML drafts die with the subagent's context.

## Changing existing content
- **Fix issues at the source**, not around them.
- For an existing page, read the current body, carry forward everything you are not changing, and send the whole thing (see the full-replacement rule in [canvas-api-limits.md](canvas-api-limits.md)).
- **Competing page styles:** if a course has two (old-style tables and the current template), surface it and offer to merge or retire the old one. Do not let both persist silently. Precedent: the `legacy-page-merge` skill, BIT351 Weeks 2-5.

## Keeping course records
- Keep `courses/{CODE}.md` concise, about 5-10 KB of live state.
- Archive completed multi-page build logs in `archive/courses/`.
- Log session history in [CHANGELOG.md](../CHANGELOG.md), newest first.

## End of session
At the end of any session that touched `CLAUDE.md`, `courses/`, `docs/`, or other repo content, remind Corey to commit and suggest a commit message.
