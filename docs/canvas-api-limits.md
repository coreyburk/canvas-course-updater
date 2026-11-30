# Known Canvas API Limitations

Topic file. Linked from [CLAUDE.md](../CLAUDE.md). Behavior observed against the Canvas API, with the date each was verified.

## Full replacement (data-loss risk)
- **`edit_page_content` REPLACES THE ENTIRE PAGE.** Each call completely replaces the page content. Multiple partial updates do not accumulate; only the last one persists. Build the complete page HTML as one block and send it in a single call. Lesson learned 2026-09-15 (ITH216 expansion): six or more incremental updates wasted tokens, and only the final one persisted. Check that the complete HTML includes every section before sending.
- `update_assignment` and `edit_page_content` both do full replacement. Carry forward the complete current HTML, never a partial patch.

## Identifiers and types
- `course_identifier` needs the numeric Canvas ID, not the course code string.
- `add_module_item` needs the assignment's `content_id`, not the module item ID.
- `points_possible` on quiz-backed assignments is derived from question totals. It cannot be changed via the API; edit it in the Canvas UI.
- Quiz titles, points, and content are read-only via the API. All quiz edits are manual.
- Quiz **due dates** are settable (`PUT /courses/:id/quizzes/:id` with `quiz[due_at]`), but not their titles, points, or questions.

## Rubrics
- **Rubrics are writable via the API** (verified 2026-11-09 on a throwaway rubric, created, updated, and deleted). Title, points, criterion descriptions, long descriptions, and rating levels can all change with `PUT /courses/:id/rubrics/:rubric_id`, using form-encoded `rubric[criteria][N][...]` parameters.
- A rubric that already has assessments against it may refuse edits. Check for submissions before changing one mid-term.
- **A rubric PUT that omits criteria does not destroy them** (verified 2026-11-09: a title-only PUT left all three criteria and the point total intact). Renaming a rubric alone is safe.
- Changing one criterion as a partial send is not proven safe. Resend every criterion with its full ratings when editing one.
- Rubric `long_description` values are stored as HTML, so an apostrophe comes back as `&#39;`. That is correct and renders properly; it is not double escaping.

## Module items
- **Repositioning a module item:** use `update_module_item` with the target position, plus a separate call on the item it displaced. Do not re-call `add_module_item` with a new position; that creates a duplicate.
- **Position is unreliable** (2026-11-07). Setting an item's `position` frequently reorders other items unpredictably. It once moved the Quiz subheader above Resources. Setting several items to the same target position made it worse.
- **Reliable technique:** rebuild the tail of the module by setting each item's `position` to the last index, one call per item, in the desired final order. Each item lands at the end in turn, so the final order matches the order of the calls. Verify with `list_module_items` afterward. Do not assume the reorder did what you asked.
- `delete_module` removes its module items. `delete_module_item` only unlinks a page or assignment and leaves the content. Use `delete_page` separately if the content should go.

## Verification
- **A post-write re-fetch can return stale content** (2026-11-09). Reading an item back right after a successful PUT can return the pre-write body, so a verification step reports a false failure. Seen on BIT360 "Lecture Notes - Week 9.2": the re-fetch reported two em dashes, but an independent read moments later showed zero, and the write had landed. Re-check independently before treating a post-write check as a failure.
