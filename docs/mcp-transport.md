# MCP Transport and Server (canvas-api)

Topic file. Linked from [CLAUDE.md](../CLAUDE.md). How the `canvas-api` MCP server runs, how it is configured, and the failures already diagnosed.

## Transport and configuration
- `canvas-api` runs via **stdio directly** from `C:\Users\cburk\canvas-mcp`. Each client (Claude Code, Claude Desktop) spawns its own canvas-mcp process.
- **Server code:** `C:\Users\cburk\canvas-mcp`. All MCP tools resolve from here.
- **Claude Code:** `.mcp.json` points to `C:\Users\cburk\canvas-mcp` with command `python -m canvas_mcp.server` (stdio, no HTTP).
- **Claude Desktop:** `claude_desktop_config.json` points to `C:\Users\cburk\canvas-mcp` with the same command.
- **Credentials:** read from the `.env` file in the canvas-mcp directory (`CANVAS_API_TOKEN`, `CANVAS_API_URL`). Credentials are not per-request headers.
- **Do not use HTTP server mode.** It is unreliable and was deprecated.

## If canvas-api tools are missing or fail to connect
1. Verify `.env` exists in `C:\Users\cburk\canvas-mcp` with a valid token and URL.
2. Check that `.mcp.json` (Claude Code) and `claude_desktop_config.json` (Claude Desktop) point to the correct command and directory.
3. Restart Claude Code or Claude Desktop.
4. Do not switch to HTTP mode.

## Diagnosed failures
- **fastmcp version (2026-09-16).** canvas-mcp `pyproject.toml` requires `fastmcp>=2.14.0,<3`. fastmcp 3.x is incompatible and causes `ImportError: cannot import name 'IdentityAssertionParams'` and `CONNECTION_CLOSED` in Claude Code. Root cause: `uv.lock` was generated with fastmcp 3.1.1, which violates the constraint. Fix: delete `uv.lock` and regenerate with `uv sync`, or run `pip install --force-reinstall 'fastmcp<3'`.
- **Event loop closed (2026-09-23, fixed in b7905af).** `src/canvas_mcp/server.py` called `asyncio.run(_validate_token())` at startup. That created and closed an event loop before FastMCP's `mcp.run()` started its own. Token validation now happens on the first request, inside `mcp.run()`'s loop. **Never call `asyncio.run()` before `mcp.run()` in the same startup process.**
- **Concurrent connections (2026-09-16).** stdio MCP is one client to one process. Several Claude Code windows spawn separate canvas-mcp processes that conflict over the same token and cause `CONNECTION_CLOSED`. Keep one active Claude Code window using canvas-mcp at a time, or use `tools/canvas_sync.py` for stateless CLI requests. Keep `uv.lock` out of the repo if it violates the `pyproject.toml` constraint.
- **Launcher config (see memory note canvas-api-mcp-launcher-config):** `CONNECTION_CLOSED` can also come from a bad `.mcp.json` launcher (bare python or the wrong module), which is separate from the fastmcp and event-loop causes.
