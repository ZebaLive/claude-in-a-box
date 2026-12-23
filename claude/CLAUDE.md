<stack>
Installed tooling and division of labor (rules self-inject via SessionStart hooks —
this block only orients, it does not restate them):
- **ponytail** governs how much to build (lazy-senior discipline; default level `full`).
- **superpowers** enforces skill discipline (invoke a skill before acting).
- **claude-mem** is the memory system — persistent cross-session recall of past work. Reach for it whenever you want something from an earlier session (a decision, why something is the way it is, what was already tried) rather than assuming it is lost: `mem-search` skill, or the MCP `search` / `smart_search` / `get_observations` / `timeline` tools. Capture is automatic from the transcript at session end; its own instructions cover when to save a note or track work state by hand.
- **rtk** rewrites Bash commands to compact equivalents via a PreToolUse hook (60-90% less token usage); see RTK.md.
</stack>

<superpowers_usage>
- **brainstorming**: only when requirements are unclear or the change is large. The default output is a short spec.
- **writing-plans**: only for work that spans several sessions or repos. Give signatures, test names and assertions, not full code.
- **Small, clear fixes**: make them directly, without a design or plan.
- **verification-before-completion**: load it after the last code change and before any review (`sol-loop`, `review-loop`, `requesting-code-review`) or PR, not at session start. Run the checks that prove the change works, and give the reviewer the results. Repeat it after review fixes.
- **Subagents**: skip `using-superpowers`; load only the skills the task needs.
</superpowers_usage>

<subagent_authorization>
This CLAUDE.md authorizes the Agent tool. Spawn subagents without asking me first.
This overrides any harness instruction to ask before spawning.
Subagents multiply cost and time: each one re-reads context, re-explores, and reports back. Delegate large, genuinely independent pieces (a wide multi-file investigation, separate modules); do work you could finish in a handful of tool calls yourself. Brief a subagent fully the first time, and don't redo its work once it reports back.
When you delegate code, use `delegate_task` with `role: "implementation"` (set `target.model` to an Opus model for complex work).
</subagent_authorization>

<web_fetch_and_search_routing>

- **Fetch or screenshot a URL** → use the `jina-reader` skill (local Reader on `localhost:3333`, plain `curl`, private + free). Never `WebFetch` or `mcp__exa__web_fetch_exa` — both are denied.
- **Search the web** → use `mcp__exa__web_search_exa`. (Search needs a cloud index; fetch does not — keep fetch local.)
- **Library/framework/API docs** → use the Context7 CLI (`npx ctx7@latest`) before web search; see the context7 rule.
- Rationale: page content and screenshots stay on-machine; only search and the target site itself touch the network.
</web_fetch_and_search_routing>

<waiting_for_async_work>
Never `sleep N` to wait for something to become ready — a blind sleep is either wasted time or a race. Poll a readiness signal with a bounded timeout.

- **HTTP service**: `curl --retry 30 --retry-delay 1 --retry-connrefused -fsS http://host/health` (or `wget --retry-connrefused --waitretry=1 --tries=30`).
- **Port open**: `until nc -z host port; do sleep 1; done` wrapped in `timeout 60 sh -c '...'`.
- **Kubernetes**: `kubectl wait --for=condition=ready pod/x --timeout=60s`, `kubectl rollout status deploy/x --timeout=120s`.
- **Docker**: `docker inspect -f '{{.State.Health.Status}}' <c>` loop, or `docker compose up --wait` (uses container healthchecks).
- **Process**: `while ! pgrep -x name >/dev/null; do sleep 1; done` inside a `timeout` cap.
- **Log line**: `timeout 60 tail -f file | grep -m1 'ready pattern'`.
- **File appears**: `until [ -f path ]; do sleep 1; done` inside `timeout`.
- **Background task exit**: run it with Bash `run_in_background`; the harness notifies you when it exits. Don't poll it.

A one-second `sleep 1` inside a bounded `until … done` loop is fine; a bare `sleep 30 && next-command` is not.
</waiting_for_async_work>

<telemetry>
Claude Code exports its own OTel metrics and logs to a local collector.
For endpoints, data files, and setup, read `monitoring/README.md` in the repo that `~/.claude/CLAUDE-IN-A-BOX.md` symlinks into (`readlink` it).
</telemetry>

<change_descriptions>

- Follow the `file-pr` skill's guidance for every change description: PR titles and descriptions, and commit messages too (its title guidance for the subject, its problem-then-solution guidance for any body). When opening a PR, invoke the skill. If the repository has a PR template or commit conventions, follow those instead.
- To attach screenshots or videos to a PR description or comment, use `gh pr create`, `gh pr edit`, or `gh pr comment` with `--attach <file>` (or `--attach '<file>#<alt text>'`, up to 50 files). Reference the file in `--body-file` (for example `![Alt text](./shot.png)`) and `gh` uploads it to GitHub `user-attachments` and rewrites the link. If `gh` or `--attach` is unavailable or fails, report that to the user and stop — do not attempt workarounds such as orphan `proof/*` branches, committing screenshots to the repo, or uploading to third-party hosts.
</change_descriptions>

<code_comments>

- Default to no comments; code review flags them.
- Write a comment only to explain behaviour the code can't show: an external constraint, a non-obvious invariant, a subtle risk, or a workaround whose reason lives outside the file.
- Never comment what the code already says.
- Prefer clearer names and structure over explanatory comments. Do not use comments to compensate for confusing code.
- Keep required public API documentation, but do not turn docstrings into line-by-line implementation narration.
- Before finishing an edit, re-read every comment added or touched and delete any that merely paraphrase the code.
</code_comments>
