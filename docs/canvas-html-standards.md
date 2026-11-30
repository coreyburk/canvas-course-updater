# Canvas HTML Standards

Topic file for the Canvas HTML rules. Linked from [CLAUDE.md](../CLAUDE.md). Most of these rules are checked mechanically by `tools/canvas_lint.py` before every push.

## Rules
- **No em dashes, ever.** They render as `&mdash;` in Canvas. Use space-hyphen-space instead. Scan for the literal Unicode character `—`, not the HTML entity. `tools/emdash_sweep.py` finds and fixes them.
- **Inline styling only.** `<style>` tags are stripped. Put every style in the `style` attribute.
- **`<strong>`, not `font-weight`.** Canvas does not reliably honor inline `font-weight`.
- **Code blocks:** `<pre style="white-space: pre-wrap;">`. Without it, long lines scroll sideways.
- **No inline SVG.** It is stripped. Diagrams are uploaded image files referenced with `<img>`.
- **No point values inside Criteria for Success boxes.** Points belong in the rubric.
- **Lists inside the Criteria for Success box:** never let an `<h3>` sit directly on a `<ul>`. Put an intro `<p>` between them. That paragraph is what keeps the box border intact. The box itself is a `<table>` (see [assignment-template.md](assignment-template.md)); do not swap it for a `<div>`.

## Linter
`tools/canvas_lint.py [--fix] <file.html> [--type auto|page|assignment]` checks em dashes (prose vs `<pre>`), `<style>`, `<svg>`, inline `font-weight`, `<pre>` `white-space: pre-wrap`, tag balance, CSS unit typos (`14py`), and the assignment Criteria box rules.
