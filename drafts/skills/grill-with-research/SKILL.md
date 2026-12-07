---
name: grill-with-research
description: A relentless design interview that maps user reality and constraints into docs/map.md in Round 1, locks a lightweight Scout-verified Search Yardstick before parallel primary-source research, and maintains GLOSSARY.md and ADRs.
disable-model-invocation: true
---

Read and follow `grilling` (`mattpocock-skills:grilling` in Codex — design-tree rounds and question format, with the explicit Round 1 override below) and `domain-modeling` (`mattpocock-skills:domain-modeling` in Codex — active `GLOSSARY.md` and ADR discipline) from Available skills, integrating the **Scout-first workflow** in `~/.agents/skills/deep-research/SKILL.md`.

## Before Round 1

Read `docs/map.md`, `GLOSSARY.md`, `docs/adr/`, and `docs/research/*.md` if present. If `docs/map.md` already exists, confirm with the user whether to reuse/update it for the current topic or start fresh. Stay in **director mode** throughout: delegate all web scouting and deep searching to subagents.

## Round 1: Breadth-First Reality & Constraint Inventory

**Explicit override of `grilling`**: Round 1 overrides `grilling`'s mandatory `➡️` recommendation rule. Do **not** output `➡️ 推荐` and do **not** guess or assume user capabilities, assets, or tools in Round 1.

1. Lay out **4–5 core reality & constraint pillars** horizontally for the user's task (goal & audience, available assets/inputs, time/budget/tool limits, execution/skill boundaries, and hard `Out of scope`) and ask the user to state their actual status on each pillar (using native interactive choice cards such as `ask_question` when available in the host, or concise structured prompts in text).
2. Once the user replies, **the Lead Agent exclusively writes `docs/map.md`** (4 sections only; template in `~/.agents/skills/deep-research/references/report-template.md`):
   - `## 终点（Destination）`
   - `## 现状底牌（Notes）`
   - `## 明确不做（Out of scope）`
   - `## 已定结论与待解迷雾（Decisions & Fog）`
3. Keep `docs/map.md` strictly for project reality, constraints, decisions, and fog—never put external search terms in `docs/map.md` or `GLOSSARY.md`. Route hard-to-reverse architectural trade-offs to `docs/adr/` and link/summarize them in `docs/map.md`.

## Round 2+: Evidence-Backed Design Tree

Resume `➡️ 推荐` from Round 2 onward once `docs/map.md` is anchored. Update `docs/map.md` whenever `Notes`, `Out of scope`, or `Decisions & Fog` change, and always before dispatching a subagent.

1. **Route each frontier branch**:
   - pure preference, scope, or priority → ask the user directly;
   - trivial single-answer factual lookup → answer directly;
   - unfamiliar domain practice, open material/reference search, tool trade-offs, or real-world failure modes → run the **Scout-first sequence** in `~/.agents/skills/deep-research/SKILL.md`:
     - **1 single lightweight Scout Pass** (2–4 venues max, 1–2 opened samples per venue); if a branching premise (e.g., target platform/route) is marked `Fog` because the user lacks domain facts to choose, run a lightweight route-comparison scout first and only run a focused yardstick scout after the user picks the route;
     - **4-Item Transparent Confirmation Gate** → wait for explicit user confirmation → Lead Agent exclusively writes `docs/research/YYYY-MM-DD-<topic>-yardstick.md` → 1–4 parallel read-only **Deep Pass** subagents → Lead Agent synthesis.
     - *(Global `~/.codex/research-cards/` read/write is **paused during pilot tuning**.)*
2. **Subagent dispatch contract (Codex & Antigravity portable)**:
   - Spawn a fresh-context, network-capable background subagent: pass `fork_turns: "none"` (and `agent_type: "researcher"` when supported) in Codex; in Antigravity, invoke `TypeName: "self"` (respecting active host model rules such as `Model: "flash"` — **never** use Antigravity's built-in `research` subagent, which runs in an offline read-only sandbox). Instruct each subagent to open `~/.agents/skills/deep-research/SKILL.md` in its exact mode (`Scout Pass` or `Deep Pass`), **read `docs/map.md` first as a read-only input** (or embed verbatim `Notes` & `Out of scope` if `docs/map.md` does not exist), and complete in its own thread without spawning subagents or editing `docs/map.md` / `~/.codex/research-cards/`.
   - For parallel **Deep Pass** subagents, assign each slice a unique output path `docs/research/YYYY-MM-DD-<topic>-<slice>.md` and pass both `docs/map.md` and the locked `yardstick.md` as read-only inputs.
3. **Freeze & silent wait during active subagent runs**:
   - While Scout Pass or Deep Pass is running, **freeze `docs/map.md`**: do not ask questions that could mutate `Notes` or `Out of scope`, and **never send mid-flight `send_message` additions** to active subagents. If a major constraint changes mid-flight, discard and respawn cleanly.
4. **4-Item Yardstick Confirmation Gate (mandatory before Deep Pass)**:
   - When Scout returns, present all 4 items clearly and wait for explicit user confirmation before writing `yardstick.md` or launching Deep Pass:
     1. 去哪搜、行内词与实测检索词 & 为什么贴合 `docs/map.md` 底牌（含绕开的坑区）；
     2. 收录标准、核验深度与淘汰红线（对齐 `Out of scope`，凡依赖排除能力的案例一律淘汰或降级）；
     3. 工具盲区与拓展指引（`够不着`；**无盲区也要显式写“无”**，有则说明影响与可选工具建议）；
     4. 下一步并行深搜分工（2–4 个正交切块）。
5. **Evidence-backed question format** once research returns:

```markdown
❓ **Q1** - **<question title>**: <question body & choices>

➡️ 推荐：<recommended answer (worded so "yes" accepts it)>
📚 依据：<primary sources / practitioner practice, 强度：强 / 中 / 弱, 适用场景：...>
⚠️ 已知毛病与返工：<failure modes, disagreements & rework scope>
```

6. **Glossary & ADR boundary**: propose adding a researched concept to `GLOSSARY.md` only when it becomes part of this project's internal domain model and the user agrees; record hard-to-reverse architectural decisions in `docs/adr/`.
7. **Optional spot-check & tool expansion**:
   - if the user doubts a high-rework conclusion, offer a one-off independent check by a fresh network-capable subagent (`fork_turns: "none"` in Codex; `TypeName: "self"` in Antigravity), passing only the neutral question, `docs/map.md`, and saved report path;
   - if key evidence hits `够不着` due to tool reach, share practical CLI/skill options and trade-offs—leaving installation (and updating `~/.agents/skills/deep-research/references/tools.md`) entirely to the user.

## Done Condition

End the interview when:
1. the design-tree frontier is empty (no silent assumptions left) and `docs/map.md` reflects all settled decisions;
2. every high-rework decision states its evidence strength, applicable context, failure modes, and rework scope; questions that only running code can answer are routed to `prototype` (`$mattpocock-skills:prototype` / `/prototype`) before `to-spec` (`$mattpocock-skills:to-spec` / `/to-spec`).

Wait for the user's explicit confirmation of shared understanding before editing production configs or implementing.
