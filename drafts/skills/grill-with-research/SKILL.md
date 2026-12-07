---
name: grill-with-research
description: A relentless design interview that aligns rough intent, locks a Scout-verified Search Yardstick before parallel primary-source research, and maintains GLOSSARY.md and ADRs.
disable-model-invocation: true
---

Read and follow `mattpocock-skills:grilling` (design-tree rounds and question format) and `mattpocock-skills:domain-modeling` (active `GLOSSARY.md` and ADR discipline) from Available skills, integrating the **Scout-first workflow** defined in `~/.agents/skills/deep-research/SKILL.md` as below.

## Before Round 1

Read the current project's `GLOSSARY.md`, `docs/adr/`, and `docs/research/*.md`. Reuse prior research findings whose context still fits; only research what is genuinely open. Stay in **director mode** throughout: delegate all web scouting and deep searching to subagents.

## Each Round

1. **Route each frontier branch**:
   - pure preference, scope, or priority → ask the user directly;
   - trivial single-answer factual lookup → answer directly;
   - unfamiliar domain practice, open material/reference search, tool trade-offs, or real-world failure modes → follow the 4-stage **Scout-first sequence** in `~/.agents/skills/deep-research/SKILL.md` (Light Goal Alignment → Old Method Card check with explicit user choice or **1 single Scout Pass** subagent → user confirmation & Lead-Agent exclusive save of both `~/.codex/research-cards/<domain>.md` and `docs/research/YYYY-MM-DD-<topic>-yardstick.md` → 1–4 parallel read-only **Deep Pass** subagents → Lead-Agent review & merge of `卡尺反馈`).
2. **Subagent dispatch contract (CLI & Desktop compatible)**:
   - Pass `fork_turns: "none"` (and `agent_type: "researcher"` when supported), instructing each subagent to open `~/.agents/skills/deep-research/SKILL.md` in its assigned mode (`Scout Pass` or `Deep Pass`) and complete in its own thread without spawning subagents or editing `~/.codex/research-cards/`.
   - For parallel **Deep Pass** subagents, assign each slice a distinct output path `docs/research/YYYY-MM-DD-<topic>-<slice>.md` and pass both locked yardstick paths as read-only inputs.
3. **Keep independent branches moving**: ask unrelated frontier questions while Scout or Deep Pass runs; wait only on branches that depend on the findings.
4. **Evidence-backed question format** once research returns:

```markdown
❓ **Q1** - **<question title>**: <question body & choices>

➡️ 推荐：<recommended answer (worded so "yes" accepts it)>
📚 依据：<primary sources / practitioner practice, 强度：强 / 中 / 弱, 适用场景：...>
⚠️ 已知毛病与返工：<failure modes, disagreements & rework scope>
```

5. **Glossary boundary**: keep external search terms in `~/.codex/research-cards/`; propose adding a researched concept to `GLOSSARY.md` only when it becomes part of this project's internal domain model and the user agrees.
6. **Optional spot-check & tool expansion**:
   - if the user doubts a high-rework conclusion, offer a one-off independent check by a fresh subagent (`fork_turns: "none"`), passing only the neutral question and saved report path;
   - if key evidence hits `够不着` due to tool reach (e.g., video transcripts or gated communities), share practical CLI/skill options and trade-offs as guidance—leaving the choice of whether to install one (and update `~/.agents/skills/deep-research/references/tools.md`) or proceed with current evidence entirely to the user.

## Done Condition

End the interview when:
1. the design-tree frontier is empty (no silent assumptions left);
2. every high-rework decision states its evidence strength, applicable context, failure modes, and rework scope; questions that only running code can answer are routed to `$mattpocock-skills:prototype` before `$mattpocock-skills:to-spec`.

Wait for the user's explicit confirmation of shared understanding before editing production configs or implementing.
