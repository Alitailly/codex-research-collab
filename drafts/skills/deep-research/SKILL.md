---
name: deep-research
description: Cross-domain, primary-source research for unfamiliar domains, tool/architecture choices, community pitfalls, or creative/video craft topics; aligns on search goals, saves a cited report to docs/research/, and returns a 1-screen summary. For a quick official API/syntax lookup in one known library, use mattpocock-skills:research instead.
---

Treat deep research as a collaborative investigation: align on what matters first, explore freely using judgment rather than rigid formulas, and hold the final output to an honest evidence bar.

## File Boundaries

- **Method Card** `~/.codex/research-cards/<domain>.md` — cross-project insider terms, primary venues, domain quality criteria, and pitfall venues (see `_TEMPLATE.md`).
- **Project `GLOSSARY.md`** — read-only, to understand project-specific concepts in the request. External search terms stay in the Method Card.
- **Research report** `docs/research/YYYY-MM-DD-<topic>.md` — follow [`references/report-template.md`](references/report-template.md).

## Step 1: Brainstorm & Align the Search Brief

When running directly with the user on an open or heavy topic (and not already aligned), briefly brainstorm candidate angles and align on three questions before launching deep searches:

1. **想干什么（Intent & Context）**: What real goal or decision is behind this request, and what practical conditions matter (e.g., solo vs. team, environment, budget, timeline)?
2. **想搜什么（Directions to Explore）**: Propose a few brainstormed search angles — including blind spots, insider angles, or failure/pitfall angles the user might not know to ask for — and see which ones they care about.
3. **想要什么样的结果（Desired Output Shape）**: Clarify what kind of findings would actually be useful (e.g., real postmortems, concrete workflow breakdowns, option trade-offs, or exemplar teardowns).

*(If you were spawned as a subagent with an already-aligned brief from the lead agent, or if the lookup is small and obvious, skip asking and start from the brief directly. If a desired angle clearly depends on sources current tools cannot read directly—such as video spoken content or gated communities—you can mention optional tool choices upfront and let the user decide whether to add one or start with existing tools.)*

## Step 2: Check or Sketch a Method Card

Look in `~/.codex/research-cards/` for a relevant card:
- If a useful card exists, borrow its insider terms, venues, and quality criteria, and refresh anything noticeably outdated as you go.
- If the domain is genuinely unfamiliar and reusable across sessions, do a light exploratory pass first to learn how practitioners talk, where they gather, and how they judge good vs. bad work, then jot down or update `~/.codex/research-cards/<domain>.md` (keeping source links for key criteria). Skip card creation for quick one-off lookups.

## Step 3: Search Guidance (Flexible Heuristics, Not Rigid Quotas)

You have full freedom over query count, tool choice ([`references/tools.md`](references/tools.md)), language, and when to pivot or stop. Use the points below as directional guidance rather than mechanical rules:

- **Follow concrete artifacts over rankings**: Prefer real workflows, postmortems, migration stories, issues, rough-cut critiques, or craft breakdowns over generic `"best X"` listicles.
- **Look from multiple angles**: Mix insider phrasing, original-language terms, and counter-example / pitfall angles when stakes are high; switch channels or angles whenever results start repeating the same source.
- **Read beyond snippets on key claims**: Open primary sources that carry weight in your conclusion, trace paraphrased claims back to their origin, and keep an eye on author incentives (vendor copy, affiliate hype, day-1 demos) as well as whether their context actually fits the user's situation.
- **Scale effort naturally**: Keep small questions light; go deeper on direction-setting choices, and stop once the aligned brief is well answered or new searches stop adding meaningful perspective.

## Step 4: Honest Synthesis & Delivery

Before finishing, check that your output covers what was aligned in Step 1:

1. **Honest strength & conflicts**: Tag key takeaways `强 / 中 / 弱` (defined in [`references/report-template.md`](references/report-template.md)). When credible sources disagree, show the trade-off or context difference openly rather than forcing a single winner.
2. **Pitfalls, unknowns & tool guidance**: Highlight real failure modes, rework risks, and anything that remained unreachable (`方向错 / 查询差 / 够不着`) with its practical impact. When a meaningful gap comes from tool reach (`够不着`), offer light, practical guidance on candidate CLIs or skills that could unlock it (drawing from [`references/tools.md`](references/tools.md) or other fitting tools, plus setup trade-offs), leaving the choice of whether and what to install entirely to the user. If the user opts to add a tool, update `~/.agents/skills/deep-research/references/tools.md` so future sessions can use it too.
3. **Light card feedback**: If you used or built a Method Card, leave a one-line note in `实战反馈记录` on what worked or missed.
4. **Two-tier delivery**: Save the concise cited report to `docs/research/YYYY-MM-DD-<topic>.md`, and return only a **≤1-screen summary + file path** to the main conversation.
