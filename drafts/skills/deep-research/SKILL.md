---
name: deep-research
description: Cross-domain, primary-source research for unfamiliar domains, tool/architecture choices, community pitfalls, or creative/video craft topics; aligns rough intent, runs a thorough Scout Pass to lock a Search Yardstick before parallel Deep Pass searches, saves cited reports to docs/research/, and returns a 1-screen summary. For a quick factual or single-library API lookup, answer directly or use mattpocock-skills:research instead.
---

Run deep research as a strict two-stage investigation: **scout and lock a battle-tested Search Yardstick first, then fan out read-only Deep Pass subagents under that same yardstick**. Skip this workflow and answer directly only for trivial factual lookups with a single obvious answer.

## File Boundaries

- **Global Method Card** `~/.codex/research-cards/<domain>.md` — cross-project insider terms, cross-carrier venues (goldmines & noise traps), domain quality rubric, and feedback log (see `_TEMPLATE.md`). Written exclusively by the Lead Agent; read-only for subagents.
- **Project Search Yardstick** `docs/research/YYYY-MM-DD-<topic>-yardstick.md` — this task's locked venues, queries, inclusion/exclusion rules, verification bar, and verified scout samples (see [`references/report-template.md`](references/report-template.md)). Written exclusively by the Lead Agent before parallel Deep Pass; read-only for subagents.
- **Project `GLOSSARY.md`** — read-only internal domain concepts. External search terms stay in the Method Card.
- **Research report** `docs/research/YYYY-MM-DD-<topic>.md` — follow [`references/report-template.md`](references/report-template.md).

## Lead-Agent Orchestration (Standalone `$deep-research`)

When running directly with the user on an open, unfamiliar, or high-rework topic, stay in **director mode** — delegate web scouting and deep searching to subagents rather than running bulk web searches in the main thread:

1. **Light Goal Alignment**: In a few concise lines, align on what the user wants to accomplish, practical constraints, and desired output shape (do not expect the user to know insider terms or best platforms).
2. **Check Existing Method Card or Dispatch 1 Scout Pass**: Check `~/.codex/research-cards/` for a relevant card.
   - If a matching card exists, show it to the user and ask explicitly whether to reuse/adapt it or run a fresh **Scout Pass** (never skip silently).
   - When scouting is needed, spawn **one** subagent (`fork_turns: "none"`) in **Scout Pass** mode first. Wait for its yardstick draft before spawning parallel Deep Pass subagents.
3. **Co-Create, Lock & Save Both Yardsticks**: Review the Scout draft with the user. Once confirmed or adjusted, **write both** `~/.codex/research-cards/<domain>.md` and `docs/research/YYYY-MM-DD-<topic>-yardstick.md` before dispatching deep search.
4. **Parallel Read-Only Deep Pass & Feedback Merge**: Spawn 1–4 parallel `researcher` subagents (`fork_turns: "none"`) along orthogonal slices, passing both locked yardstick file paths as read-only inputs. After all Deep Pass subagents return, review their `卡尺反馈` lines and merge worthwhile updates into `~/.codex/research-cards/<domain>.md`.

## Mode A: Scout Pass（查前探索 — 方法扎深，素材取样）

Run as a single subagent before parallel deep search. Every downstream search subagent depends on your yardstick, so go **thorough on methodology** while sampling only enough real items to prove each venue works (do not collect the full final material list, and do not edit `~/.codex/research-cards/` directly).

Complete all 5 deliverables before returning (format in [`references/report-template.md`](references/report-template.md)):

1. **Break Outsider Phrasing**: Find what practitioners actually call this topic — Chinese insider terms, dominant original-language terms, and failure/postmortem search terms — each backed by a real source.
2. **Cross-Carrier Live Venue Test**: Test multiple relevant carriers for the domain (e.g., official docs/text, community threads/Issues/postmortems, finished video works or creator breakdowns on Bilibili/YouTube/Douyin) using [`references/tools.md`](references/tools.md). Open **2–3 real samples per candidate venue** beyond snippets to verify information density; separate **primary goldmines** from **reprint/marketing/noise traps to avoid**.
3. **Practitioner-Sourced Quality Rubric**: Extract concrete good-sample signals and fake signals/pitfalls from actual practitioners (every criterion backed by a source URL — never invent generic filler criteria).
4. **Executable Yardstick Draft & Slice Plan**: Provide tested query combinations, explicit inclusion/exclusion rules, verification depth bar, 2–3 verified sample links per recommended venue, and 2–4 orthogonal slice suggestions for parallel Deep Pass subagents.
5. **Honest Blind Spots & Pre-Return Self-Check**: Flag high-value platforms blocked by tool reach (`够不着`), their impact, and optional tool suggestions from [`references/tools.md`](references/tools.md). Before returning, verify:
   - Did I test carriers beyond official text/marketing pages?
   - Are the quality criteria sourced from real practitioners rather than generic filler?
   - Can 3 downstream search subagents execute directly from this draft and bring back primary-source gold without the user having to re-steer them?

## Mode B: Deep Pass（按尺深搜 — 只读卡尺，分块取证）

Run as a parallel or single search subagent after the yardstick is locked:

1. **Follow Locked Yardstick (Read-Only)**: Read the assigned `docs/research/YYYY-MM-DD-<topic>-yardstick.md` and `~/.codex/research-cards/<domain>.md` without editing `~/.codex/research-cards/`. Execute your assigned slice strictly against the locked venues, queries, inclusion/exclusion rules, and verification bar.
2. **Primary-Source Heuristics**: Use [`references/tools.md`](references/tools.md) freely to chase concrete artifacts over rankings, read full primary sources beyond snippets, merge paraphrases of the same origin, watch author incentives and context fit, and stop once your slice is solidly answered or new queries stop adding signal.
3. **Honest Synthesis & Two-Tier Delivery**:
   - Tag key takeaways `强 / 中 / 弱` (defined in [`references/report-template.md`](references/report-template.md)); show practitioner disagreements, real failure modes, rework scope, and `方向错 / 查询差 / 够不着` gaps openly (with light optional tool advice when `够不着`).
   - Save the full cited report to `docs/research/YYYY-MM-DD-<topic>.md`, and return only a **≤1-screen `一屏摘要`** plus **1–2 lines of `卡尺反馈`** (better queries, newly found goldmines/traps, or blocked venues) for the Lead Agent to review and merge.
