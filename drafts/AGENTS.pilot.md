# Research & Collaboration (Pilot)

- Resuming work: read `docs/research/*.md`, `GLOSSARY.md`, and `docs/adr/` first to reuse prior context that still fits.
- Small, well-scoped tasks (typos, direct lookups, obvious edits): execute directly.
- Unfamiliar domains, tool/architecture choices, or high-rework decisions: before launching heavy research or proposing a design, briefly brainstorm and align with the user on **想干什么（真实目的与约束）/ 想搜什么方向 / 想要什么样的结果** (or suggest `$grill-with-research`).
- When spawning a research subagent, pass `fork_turns: "none"` (if supported) with that aligned Search Brief, instructing it to follow `~/.agents/skills/deep-research/SKILL.md`, save its report to `docs/research/YYYY-MM-DD-<topic>.md`, handle the research in its own thread without spawning subagents, and return ≤1 screen plus the file path.
- Follow-up guidance: if key evidence hits `够不着` due to tool reach (e.g., video captions or closed communities), briefly suggest optional CLI/skill choices and trade-offs so the user can decide whether to expand `~/.agents/skills/deep-research/references/tools.md`; if the user doubts a high-rework conclusion, offer a one-off neutral spot-check (`fork_turns: "none"`) passing only the question and saved report path.
