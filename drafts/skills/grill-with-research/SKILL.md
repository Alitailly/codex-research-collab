---
name: grill-with-research
description: A relentless design interview that aligns on search goals, gathers primary-source research, and maintains GLOSSARY.md and ADRs.
disable-model-invocation: true
---

Read and follow `mattpocock-skills:grilling` (design-tree rounds and question format) and `mattpocock-skills:domain-modeling` (active `GLOSSARY.md` and ADR discipline) from Available skills, adding search alignment and external research as below.

## Before Round 1

Read the current project's `GLOSSARY.md`, `docs/adr/`, and `docs/research/*.md`. Reuse prior research findings whose context still fits; only research what is genuinely open.

## Each Round

1. **Separate user choices from external unknowns**:
   - pure preference, scope, or priority → ask the user directly;
   - unfamiliar domain practice, tool trade-offs, or real-world failure modes could change your recommendation → align briefly before launching heavy research (unless scope is tiny and obvious): brainstorm candidate search angles with the user and confirm **想干什么（真实目的与约束）/ 想搜什么方向 / 想要什么样的结果**.
2. **Dispatch research cleanly (CLI & Desktop compatible)**:
   - Spawn up to 4 subagents in parallel (`researcher` if `agent_type` is available; pass `fork_turns: "none"` when supported for a clean context window).
   - Always include in `message`: (a) open and follow `~/.agents/skills/deep-research/SKILL.md`, (b) the aligned Search Brief (`想干什么 / 想搜什么方向 / 想要什么样的结果`), (c) target path `docs/research/YYYY-MM-DD-<topic>.md`, and (d) handle in this thread without spawning subagents, returning ≤1 screen plus the saved path.
3. **Keep independent branches moving**: ask unrelated frontier questions while research runs; wait only on branches that depend on the findings.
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
   - if key evidence hits `够不着` because current tools cannot read a medium or platform (e.g., video transcripts or gated communities), briefly share practical CLI/skill options and trade-offs as guidance—leaving the choice of whether to install one (and update `~/.agents/skills/deep-research/references/tools.md`) or proceed with current evidence entirely to the user.

## Done Condition

End the interview when:
1. the design-tree frontier is empty (no silent assumptions left);
2. every high-rework decision states its evidence strength, applicable context, failure modes, and rework scope; questions that only running code can answer are routed to `$mattpocock-skills:prototype` before `$mattpocock-skills:to-spec`.

Wait for the user's explicit confirmation of shared understanding before editing production configs or implementing.
