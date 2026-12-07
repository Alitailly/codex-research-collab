---
name: deep-research
description: Cross-domain, primary-source research for unfamiliar domains, tool/architecture choices, community pitfalls, or creative/video craft topics; aligns rough intent, runs a thorough Scout Pass to lock a Search Yardstick before parallel Deep Pass searches, saves cited reports to docs/research/, and returns a 1-screen summary. For a quick factual or single-library API lookup, answer directly or use mattpocock-skills:research instead.
---

Run deep research as a strict two-stage **Scout-first workflow**: lock a battle-tested **项目搜索卡尺** before fanning out read-only Deep Pass subagents. Answer directly for trivial single-answer factual lookups.

## File Boundaries

- **Global Method Card** `~/.codex/research-cards/<domain>.md` — cross-project insider terms, cross-carrier venues (goldmines & noise traps), domain quality rubric, and feedback log (see `_TEMPLATE.md`). Exclusively written by the Lead Agent; read-only for subagents.
- **Project Search Yardstick (`项目搜索卡尺`)** `docs/research/YYYY-MM-DD-<topic>-yardstick.md` — this task's locked venues, queries, inclusion/exclusion rules, verification bar, and verified scout samples (see [`references/report-template.md`](references/report-template.md)). Exclusively written by the Lead Agent before parallel Deep Pass; read-only for subagents.
- **Project `GLOSSARY.md`** — read-only internal domain concepts; external search terms stay in the Method Card.
- **Research report (`调研留档`)** `docs/research/YYYY-MM-DD-<topic>-<slice>.md` (or `YYYY-MM-DD-<topic>.md` for a single pass) — follow [`references/report-template.md`](references/report-template.md).

## Lead-Agent Orchestration (Scout-First Sequence)

Stay in **director mode**: delegate all web scouting and deep searching to subagents, keeping the main thread focused on alignment, yardstick locking, dispatch, and synthesis.

1. **Light Goal Alignment**: Briefly align on the user's goal, practical constraints, and desired output shape.
2. **Method Card Check → Single Scout Pass**: Check `~/.codex/research-cards/` for a relevant card.
   - If a matching card exists, present it and ask explicitly whether to reuse/adapt it or run a fresh **Scout Pass**.
   - When scouting is needed, spawn **one** `researcher` subagent (`fork_turns: "none"`) in **Scout Pass** mode and wait for its yardstick draft before any parallel search.
3. **Co-Create, Lock & Save Both Yardsticks**: Review the Scout draft (or adapted old Method Card) with the user until confirmed. Then **the Lead Agent exclusively writes both** `~/.codex/research-cards/<domain>.md` and `docs/research/YYYY-MM-DD-<topic>-yardstick.md`.
4. **Parallel Read-Only Deep Pass & Feedback Merge**: Spawn 1–4 parallel `researcher` subagents (`fork_turns: "none"`) along orthogonal slices, giving each subagent a unique output path (`docs/research/YYYY-MM-DD-<topic>-<slice>.md`) and both locked yardstick paths as read-only inputs. Once all subagents return, review their `卡尺反馈` lines and merge worthwhile updates into `~/.codex/research-cards/<domain>.md`.

## Mode A: Scout Pass（查前探索 — 方法扎深，素材取样）

Run as a single subagent prior to parallel deep search. Your draft governs every downstream search subagent: go thorough on *methodology* while sampling only enough real items to prove each venue works (leave full collection to Deep Pass, and leave `~/.codex/research-cards/` untouched for the Lead Agent to write).

Complete all 5 deliverables before returning (format in [`references/report-template.md`](references/report-template.md)):

1. **Break Outsider Phrasing**: Find real practitioner terms — Chinese insider terms, dominant original-language terms, and failure/postmortem terms — each backed by an origin URL.
2. **Cross-Carrier Live Venue Test**: Test multiple relevant carriers for the domain (official docs/text, community threads/Issues/postmortems, finished video works or creator breakdowns on Bilibili/YouTube/Douyin) using [`references/tools.md`](references/tools.md). Open **2–3 real samples per candidate venue** beyond snippets to verify information density; separate **primary goldmines** from **reprint/marketing/noise traps**.
3. **Practitioner-Sourced Quality Rubric**: Cite real practitioner sources for every good-sample signal and fake-signal/pitfall criterion.
4. **Executable Yardstick Draft & Slice Plan**: Provide tested query combinations, explicit inclusion/exclusion rules, verification depth bar, 2–3 verified sample links per recommended venue, and 2–4 orthogonal slice suggestions for parallel Deep Pass subagents.
5. **Honest Blind Spots & Pre-Return Self-Check**: Flag high-value platforms blocked by tool reach (`够不着`), their impact, and optional tool suggestions from [`references/tools.md`](references/tools.md). Before returning, verify that you tested carriers beyond official text, grounded every rubric item in real practitioner sources, and produced a draft 3 downstream subagents can execute immediately without user re-steering.

## Mode B: Deep Pass（按尺深搜 — 只读卡尺，分块取证）

Run as a search subagent after the yardstick is locked:

1. **Read Locked Yardsticks Only**: Read the assigned `docs/research/YYYY-MM-DD-<topic>-yardstick.md` and `~/.codex/research-cards/<domain>.md` as read-only inputs. Execute your assigned slice strictly against the locked venues, queries, inclusion/exclusion rules, and verification bar.
2. **Primary-Source Heuristics**: Use [`references/tools.md`](references/tools.md) freely to chase concrete artifacts over rankings, read full primary sources beyond snippets, merge paraphrases of the same origin, watch author incentives and context fit, and stop once your slice is solidly answered.
3. **Honest Synthesis & Two-Tier Delivery**:
   - Tag key takeaways `强 / 中 / 弱` (defined in [`references/report-template.md`](references/report-template.md)); report practitioner disagreements, real failure modes, rework scope, and `方向错 / 查询差 / 够不着` gaps openly (with light optional tool advice when `够不着`).
   - Save the cited report to your assigned unique path (`docs/research/YYYY-MM-DD-<topic>-<slice>.md`), and return only a **≤1-screen `一屏摘要`** plus **1–2 lines of `卡尺反馈`** for the Lead Agent to review and merge.
