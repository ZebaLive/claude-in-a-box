<!-- CODEX-IN-A-BOX:START -->
<!-- Managed by codex/link.sh. -->

<stack>
Installed tooling and division of labor (rules self-inject via lifecycle hooks —
this block only orients, it does not restate them):
- **superpowers** enforces skill discipline (invoke a skill before acting).
- **ponytail** governs how much to build (lazy-senior discipline; default level `full`).
- **claude-mem** provides persistent cross-session memory — shared with Claude
  via the same `~/.claude-mem/` database. Past Claude sessions are visible here,
  and vice versa.
- **jina-reader** skill = local, private web fetch/screenshot (`localhost:3333`).
- **exa** MCP = web search. **context7** = `npx ctx7 setup --codex` for live library docs.
</stack>

<superpowers_usage>
- **brainstorming**: only when requirements are unclear or the change is large. The default output is a short spec.
- **writing-plans**: only for work that spans several sessions or repos. Give signatures, test names and assertions, not full code.
- **Small, clear fixes**: make them directly, without a design or plan.
- **verification-before-completion**: load it after the last code change and before any review (`sol-loop`, `review-loop`, `requesting-code-review`) or PR, not at session start. Run the checks that prove the change works, and give the reviewer the results. Repeat it after review fixes.
- **Subagents**: skip `using-superpowers`; load only the skills the task needs.
</superpowers_usage>

<shared_memory>
Memory is shared across Claude Code and Codex via `~/.claude-mem/`. Both agents
read from and write to the same SQLite + Chroma database. Use the `mem-search`
skill to query shared history. Memories written during a Claude session are
available in the next Codex session and vice versa.
</shared_memory>

<web_fetch_and_search_routing>
- **Fetch or screenshot a URL** → use the `jina-reader` skill (local Reader on
  `localhost:3333`, plain `curl`, private + free). Do not use raw web fetch
  tools — keep page content on-machine.
- **Search the web** → use the `exa` MCP tool. (Search needs a cloud index;
  fetch does not — keep fetch local.)
- Rationale: page content and screenshots stay on-machine; only search and the
  target site itself touch the network.
</web_fetch_and_search_routing>

<waiting_for_async_work>
Never `sleep N` to wait for something to become ready — poll a readiness signal
with a bounded timeout instead.

- **HTTP service**: `curl --retry 30 --retry-delay 1 --retry-connrefused -fsS http://host/health`
- **Port open**: `until nc -z host port; do sleep 1; done` inside `timeout 60 sh -c '...'`
- **Log line**: `timeout 60 tail -f file | grep -m1 'ready pattern'`

A one-second `sleep 1` inside a bounded `until … done` loop is fine; a bare
`sleep 30 && next-command` is not.
</waiting_for_async_work>

<pull_requests>
Follow the `file-pr` skill's guidance for every change description: PR titles and descriptions, and commit messages too (its title guidance for the subject, its problem-then-solution guidance for any body). When opening a PR, invoke the skill. If the repository has a PR template or commit conventions, follow those instead.

To attach screenshots or videos to a PR description or comment, use `gh pr create`, `gh pr edit`, or `gh pr comment` with `--attach <file>` (or `--attach '<file>#<alt text>'`, up to 50 files). Reference the file in `--body-file` (for example `![Alt text](./shot.png)`) and `gh` uploads it to GitHub `user-attachments` and rewrites the link. If `gh` or `--attach` is unavailable or fails, report that to the user and stop — do not attempt workarounds such as orphan `proof/*` branches, committing screenshots to the repo, or uploading to third-party hosts.
</pull_requests>
<!-- CODEX-IN-A-BOX:END -->
