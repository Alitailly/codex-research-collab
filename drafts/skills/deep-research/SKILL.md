---
name: deep-research
description: Cross-domain, primary-source research for unfamiliar domains, tool/architecture choices, community pitfalls, or creative/video craft topics; anchors on docs/map.md user constraints, runs a lightweight Scout Pass to lock a Search Yardstick via a 4-item confirmation gate before parallel Deep Pass searches, saves cited reports to docs/research/, and returns a 1-screen summary. For a quick factual or single-library API lookup, answer directly or use research (mattpocock-skills:research) instead.
---

Run deep research as a strict two-stage **Scout-first workflow**: anchor on the user's real constraints, lock a **项目搜索卡尺** via explicit 4-item confirmation, then fan out read-only Deep Pass subagents. Answer directly for trivial single-answer factual lookups.

## File Boundaries

- **Project Map (`项目作战地图`)** `docs/map.md` — project-wide `终点（Destination）`, `现状底牌（Notes）`, `明确不做（Out of scope）`, and `已定结论与待解迷雾（Decisions & Fog）`. Exclusively written by the Lead Agent; read-only first input for all subagents. Never put external search terms here.
- **Project Search Yardstick (`项目搜索卡尺`)** `docs/research/YYYY-MM-DD-<topic>-yardstick.md` — this topic's locked venues, tested queries, inclusion/exclusion rules (aligned to `Notes` & `Out of scope`), verification bar, and verified scout samples (see [`references/report-template.md`](references/report-template.md)). Exclusively written by the Lead Agent after user confirmation; read-only for Deep Pass subagents.
- **Research Report (`调研留档`)** `docs/research/YYYY-MM-DD-<topic>-<slice>.md` (or `YYYY-MM-DD-<topic>.md` for a single pass) — written by each Deep Pass subagent to its unique path (follow [`references/report-template.md`](references/report-template.md)).
- **Global Method Card (`~/.codex/research-cards/`)** — **PAUSED during pilot tuning**: do not read, create, or update global Method Cards in this phase (leave `~/.codex/research-cards/_TEMPLATE.md` untouched for future re-enabling; when re-enabled later, Lead Agent must read `_TEMPLATE.md` first and preserve all `## ` section headers verbatim).
- **Project `GLOSSARY.md`** — read-only internal domain concepts; never mix external search terms here.

## Lead-Agent Orchestration (Scout-First Sequence)

Stay in **director mode**: delegate all web scouting and deep searching to subagents, keeping the main thread focused on constraint alignment, 4-item yardstick confirmation, dispatch, and synthesis.

1. **Constraint & Reality Alignment (No Capability Guessing)**:
   - If `docs/map.md` exists, read it and confirm it still reflects the user's current `Notes` and `Out of scope`.
   - If `docs/map.md` does **not** exist (standalone `$deep-research` or `/deep-research`), run 1 concise alignment turn (using interactive choice cards such as `ask_question` when available) to confirm the user's goal, `现状底牌（Notes）`, `明确不做（Out of scope）`, and desired output shape—**never guess or assume user capabilities**. Embed `Notes` and `Out of scope` verbatim in every subagent dispatch prompt and tell the subagent not to look for `docs/map.md`.
2. **Single Lightweight Scout Pass (Hybrid Branching + Silent Wait)**:
   - Spawn **one** fresh-context, network-capable subagent (`agent_type: "researcher"` with `fork_turns: "none"` in Codex; `TypeName: "self"` in Antigravity, respecting active model policies such as `Model: "flash"` and **never** using Antigravity's offline built-in `research` sandbox) in **Scout Pass** mode, passing `docs/map.md` (if present) or verbatim `Notes` & `Out of scope` as its first read-only input.
   - **Hybrid branching rule**: Settle major branching premises (e.g., target platform/carrier) upfront whenever the user can choose. If a branching premise is marked `Fog` in `docs/map.md` because the user lacks domain facts to pick, instruct Scout **not** to guess a single platform—run a **Phase 1 lightweight route-comparison scout** first so the user can choose the route, then run a focused Phase 2 yardstick scout only if downstream craft research needs a route-specific yardstick.
   - **Freeze & silent wait**: Freeze `docs/map.md` while Scout runs; **never send mid-flight `send_message` additions**. If a major constraint changes mid-flight, discard and respawn cleanly.
3. **4-Item Transparent Confirmation Gate & Exclusive Yardstick Save**:
   - When Scout returns, present all **4 mandatory items** (format in [`references/report-template.md`](references/report-template.md)) and **wait for explicit user confirmation** before writing `docs/research/YYYY-MM-DD-<topic>-yardstick.md` or launching Deep Pass:
     1. **去哪搜、行内词与实测检索词 & 底牌贴合度**（选了哪些入口、绕开哪些坑区）；
     2. **收录标准、核验深度与淘汰红线**（严格对齐 `Notes` & `Out of scope`）；
     3. **工具盲区与拓展指引（`够不着`）**（无盲区也必须显式写“无”；有则说明影响与可选工具建议）；
     4. **下一步并行深搜分工**（2–4 个正交切块）。
   - Only after the user explicitly confirms, **the Lead Agent exclusively writes** `docs/research/YYYY-MM-DD-<topic>-yardstick.md`.
4. **Parallel Read-Only Deep Pass & Synthesis**:
   - Spawn 1–4 parallel fresh-context, network-capable subagents (`researcher` with `fork_turns: "none"` in Codex; `TypeName: "self"` in Antigravity) along orthogonal slices, giving each a unique output path (`docs/research/YYYY-MM-DD-<topic>-<slice>.md`), `docs/map.md` (or verbatim `Notes` & `Out of scope`), and the locked `yardstick.md` as read-only inputs. Freeze `docs/map.md` and do not interrupt mid-flight. Synthesize their returned `一屏摘要` for the user.

## Mode A: Scout Pass（轻量查前探索 — 限域快探，对齐底牌）

Run as a single subagent prior to parallel deep search. Your job is fast, high-signal reconnaissance (target ~3–5 min): map venues and draft a constraint-aligned yardstick, leaving deep teardowns and full collection to Deep Pass. Do not read or edit `~/.codex/research-cards/` or edit `docs/map.md`.

1. **Read User Reality First**: Read `docs/map.md` (or the verbatim `Notes` & `Out of scope` block in your prompt). Any venue, exemplar, or rubric that depends on an `Out of scope` capability must be excluded or explicitly downgraded (e.g., "narrative structure reference only").
2. **Hard Lightweight Budget**:
   - Probe **2–4 candidate venues max** across relevant carriers using [`references/tools.md`](references/tools.md).
   - Open only **1–2 real samples per candidate venue** beyond snippets—just enough to prove the venue opens cleanly, has real information density, and fits `Notes`. Never do frame-by-frame teardowns or gather large sample sets in Scout Pass.
   - Prefer fast channels (`web_search` / `search_web`, `curl.exe -sL "https://r.jina.ai/..."`) before `browser`; **fail fast to `够不着`** on login walls or anti-bot gates instead of grinding retries.
3. **Complete all 5 concise deliverables** (format in [`references/report-template.md`](references/report-template.md)):
   - **Break Outsider Phrasing**: Chinese insider terms, original-language terms, and failure/postmortem terms backed by origin URLs.
   - **Cross-Carrier Live Venue Test**: 2–4 tested venues separated into **primary goldmines** (1–2 opened sample links each) and **reprint/marketing/noise traps**.
   - **Practitioner-Sourced Quality Rubric**: Good-sample signals and fake-signal/pitfall criteria citing real practitioner sources and aligned with `Notes` & `Out of scope`.
   - **Executable Yardstick Draft & Slice Plan**: Tested queries, explicit inclusion/exclusion rules (enforcing `Out of scope`), verification depth bar, 1–2 verified sample links per recommended venue, and 2–4 orthogonal Deep Pass slices (or route-comparison table if running Phase 1 route comparison).
   - **Honest Blind Spots & Self-Check**: Explicitly list `够不着` platforms/media (or write `无` if none), impact, and optional tool suggestions from [`references/tools.md`](references/tools.md). Confirm in a 1-line self-check that venues fit `Notes`/`Out of scope`, stayed within the 1–2 sample budget, and are ready for downstream execution.

## Mode B: Deep Pass（按尺深搜 — 只读底牌与卡尺，分块取证）

Run as a search subagent after the yardstick is locked (do not read or edit `~/.codex/research-cards/` or edit `docs/map.md`):

1. **Read Constraints & Locked Yardstick Only**: Read `docs/map.md` (or verbatim `Notes` & `Out of scope` in prompt) and the assigned `docs/research/YYYY-MM-DD-<topic>-yardstick.md` as read-only inputs. Execute your assigned slice strictly against the locked venues, queries, inclusion/exclusion rules, verification bar, and `Out of scope` boundaries.
2. **Primary-Source Heuristics**: Use [`references/tools.md`](references/tools.md) freely to chase concrete artifacts over rankings, read full primary sources beyond snippets, merge paraphrases of the same origin, watch author incentives and context fit, and stop once your slice is solidly answered.
3. **Honest Synthesis & Two-Tier Delivery**:
   - Tag key takeaways `强 / 中 / 弱` (defined in [`references/report-template.md`](references/report-template.md)); explicitly audit fit against `Notes` & `Out of scope`; report practitioner disagreements, real failure modes, rework scope, and `方向错 / 查询差 / 够不着` gaps openly (with light optional tool advice when `够不着`).
   - Save the cited report to your assigned unique path (`docs/research/YYYY-MM-DD-<topic>-<slice>.md`), and return only a **≤1-screen `一屏摘要`**.
