---
name: grill-with-research
description: A relentless design interview that aligns rough intent, locks a Scout-verified Search Yardstick before parallel primary-source research, and maintains GLOSSARY.md and ADRs.
disable-model-invocation: true
---

Read and follow `mattpocock-skills:grilling` (design-tree rounds and question format) and `mattpocock-skills:domain-modeling` (active `GLOSSARY.md` and ADR discipline) from Available skills, adding sequential Scout-first external research as below.

## Before Round 1

Read the current project's `GLOSSARY.md`, `docs/adr/`, and `docs/research/*.md`. Reuse prior research findings whose context still fits; only research what is genuinely open. Stay in **director mode** throughout — delegate scouting and deep searching to subagents rather than running bulk web searches in the main thread.

## Each Round

1. **Separate user choices from external unknowns**:
   - pure preference, scope, or priority → ask the user directly;
   - trivial factual lookup with a single obvious answer → answer directly without scouting;
   - unfamiliar domain practice, open material/reference search, tool trade-offs, or real-world failure modes → run the **strict sequential Rhythm B** below.
2. **Stage 1 — Light Goal Alignment & Method Card Check**:
   - Briefly align with the user on rough intent, practical constraints, and desired output shape.
   - Check `~/.codex/research-cards/` for a relevant cross-project Method Card. If one exists, show it and ask explicitly whether to reuse/adapt it or run a fresh **Scout Pass** (never skip silently).
3. **Stage 2 — Single Scout Pass First (Never Parallel Yet)**:
   - When scouting is needed, spawn **one** subagent (`researcher` if `agent_type` is available; pass `fork_turns: "none"` when supported).
   - Include in `message`: (a) open and follow `~/.agents/skills/deep-research/SKILL.md` in **Scout Pass** mode, (b) the user's rough intent and constraints, (c) handle in this thread without spawning subagents and without editing `~/.codex/research-cards/`, and (d) return the Scout Pass yardstick draft.
   - While Scout runs, keep independent design-tree branches moving; wait on research-dependent branches.
4. **Stage 3 — Co-Create, Lock & Exclusively Save Both Yardsticks**:
   - Review the Scout draft (or adapted old Method Card) with the user until they confirm or adjust the venues, queries, quality rubric, and inclusion/exclusion bar.
   - **Lead Agent exclusively writes both files before dispatching deep search**:
     - Global Method Card: `~/.codex/research-cards/<domain>.md`
     - Project Search Yardstick: `docs/research/YYYY-MM-DD-<topic>-yardstick.md`
5. **Stage 4 — Parallel Read-Only Deep Pass & Feedback Merge**:
   - Spawn 1–4 parallel `researcher` subagents (`fork_turns: "none"`) along the agreed orthogonal slices.
   - Always include in `message`: (a) open and follow `~/.agents/skills/deep-research/SKILL.md` in **Deep Pass** mode, (b) the locked `docs/research/YYYY-MM-DD-<topic>-yardstick.md` and `~/.codex/research-cards/<domain>.md` paths as **read-only** inputs (do not edit `~/.codex/research-cards/`), (c) assigned slice and target path `docs/research/YYYY-MM-DD-<topic>.md`, and (d) handle in this thread without spawning subagents, returning ≤1 screen plus `卡尺反馈` and the saved path.
   - After Deep Pass subagents return, review their `卡尺反馈` lines and merge worthwhile updates into `~/.codex/research-cards/<domain>.md`.
6. **Evidence-backed question format** once research returns:

```markdown
❓ **Q1** - **<question title>**: <question body & choices>

➡️ 推荐：<recommended answer (worded so "yes" accepts it)>
📚 依据：<primary sources / practitioner practice, 强度：强 / 中 / 弱, 适用场景：...>
⚠️ 已知毛病与返工：<failure modes, disagreements & rework scope>
```

7. **Glossary boundary**: keep external search terms in `~/.codex/research-cards/`; propose adding a researched concept to `GLOSSARY.md` only when it becomes part of this project's internal domain model and the user agrees.
8. **Optional spot-check & tool expansion**:
   - if the user doubts a high-rework conclusion, offer a one-off independent check by a fresh subagent (`fork_turns: "none"`), passing only the neutral question and saved report path;
   - if key evidence hits `够不着` due to tool reach (e.g., video transcripts or gated communities), share practical CLI/skill options and trade-offs as guidance—leaving the choice of whether to install one (and update `~/.agents/skills/deep-research/references/tools.md`) or proceed with current evidence entirely to the user.

## Done Condition

End the interview when:
1. the design-tree frontier is empty (no silent assumptions left);
2. every high-rework decision states its evidence strength, applicable context, failure modes, and rework scope; questions that only running code can answer are routed to `$mattpocock-skills:prototype` before `$mattpocock-skills:to-spec`.

Wait for the user's explicit confirmation of shared understanding before editing production configs or implementing.
