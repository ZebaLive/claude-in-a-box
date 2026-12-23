<!-- ANTIGRAVITY-IN-A-BOX:START -->
<!-- Managed by claude-in-a-box antigravity setup. -->

<stack>
Installed tooling and division of labor (rules self-inject via skills/plugins —
this block only orients, it does not restate them):
- **superpowers** enforces skill discipline (invoke a skill before acting).
- **ponytail** governs how much to build (lazy-senior discipline; default level `full`).
- **claude-mem** provides persistent cross-session memory.
- **jina-reader** skill = local, private web fetch/screenshot (`localhost:3333`).
- **context7** = `ctx7` CLI for live library docs.
- **rtk** rewrites commands into compact equivalents; initialized via `rtk init --agent antigravity`.
</stack>

<superpowers_usage>
- **brainstorming**: only when requirements are unclear or the change is large. The default output is a short spec.
- **writing-plans**: only for work that spans several sessions or repos. Give signatures, test names and assertions, not full code.
- **Small, clear fixes**: make them directly, without a design or plan.
- **verification-before-completion**: load it after the last code change and before any review (`sol-loop`, `review-loop`, `requesting-code-review`) or PR, not at session start. Run the checks that prove the change works, and give the reviewer the results. Repeat it after review fixes.
- **Subagents**: skip `using-superpowers`; load only the skills the task needs.
</superpowers_usage>

<web_fetch_and_search_routing>
- **Fetch/screenshot a URL**: prefer the local `jina-reader` path (`localhost:3333`).
- **Library/framework/API docs**: use Context7 first (`npx ctx7 library` / `npx ctx7 docs`).
- **Web search**: use the `exa` MCP tool.
</web_fetch_and_search_routing>

<working_style>
- Prefer minimal changes that satisfy the requirement.
- Verify before claiming completion.
- Keep security constraints enabled; do not auto-approve risky commands.
</working_style>

<shared_services>
- Local Reader endpoint: `http://localhost:3333`
- OTel collector health: `http://localhost:13133`
- Shared memory backend: `~/.claude-mem/`
</shared_services>

<pull_requests>
Follow the `file-pr` skill's guidance for every change description: PR titles and descriptions, and commit messages too (its title guidance for the subject, its problem-then-solution guidance for any body). When opening a PR, invoke the skill. If the repository has a PR template or commit conventions, follow those instead.

To attach screenshots or videos to a PR description or comment, use `gh pr create`, `gh pr edit`, or `gh pr comment` with `--attach <file>` (or `--attach '<file>#<alt text>'`, up to 50 files). Reference the file in `--body-file` (for example `![Alt text](./shot.png)`) and `gh` uploads it to GitHub `user-attachments` and rewrites the link. If `gh` or `--attach` is unavailable or fails, report that to the user and stop — do not attempt workarounds such as orphan `proof/*` branches, committing screenshots to the repo, or uploading to third-party hosts.
</pull_requests>

<!-- ANTIGRAVITY-IN-A-BOX:END -->
