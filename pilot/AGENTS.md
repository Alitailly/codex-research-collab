# Research & Collaboration (Pilot)

- Resuming work: read `docs/research/*.md`, `GLOSSARY.md`, and `docs/adr/` first to reuse prior context that still fits.
- Trivial, well-scoped tasks (typos, single-answer factual lookups, obvious edits): execute directly.
- Unfamiliar domains, open material/reference searches, tool/architecture choices, or high-rework decisions: stay in **director mode** (delegate all web scouting and deep searching to subagents) and follow the **Scout-first workflow** in `~/.agents/skills/deep-research/SKILL.md` (or suggest `$grill-with-research`).
- Subagent dispatch (Desktop & CLI compatible): always pass `fork_turns: "none"` (when supported) pointing to `~/.agents/skills/deep-research/SKILL.md` in the exact mode (`Scout Pass` first, then parallel read-only `Deep Pass` with distinct `docs/research/YYYY-MM-DD-<topic>-<slice>.md` paths after the Lead Agent exclusively saves both `~/.codex/research-cards/<domain>.md` and `docs/research/YYYY-MM-DD-<topic>-yardstick.md`).
- Follow-up guidance: on `够不着` tool blockers, suggest optional CLI/skill trade-offs for the user to decide on updating `~/.agents/skills/deep-research/references/tools.md`; if the user doubts a high-rework conclusion, offer a one-off neutral spot-check (`fork_turns: "none"`).
