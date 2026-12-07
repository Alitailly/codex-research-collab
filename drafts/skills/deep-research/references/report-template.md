# Project Map, Yardstick, Confirmation Gate & Report Templates

## Evidence Strength (`强 / 中 / 弱`)

- **强**: Multiple independent primary sources point the same way, backed by real-world use under conditions comparable to the user's.
- **中**: Supported by primary material, but from a small/one-sided sample, a noticeably different scale/version, or with open practitioner disagreement.
- **弱**: Secondary summaries only, vendor/promotional claims without independent validation, inference, or primary source unreachable.

*(Paraphrases of the same original count as one source.)*

---

## 0. Project Map Template (`docs/map.md`)

Written exclusively by the Lead Agent after Round 1 inventory and updated whenever `Notes`, `Out of scope`, or `Decisions & Fog` change. Read-only first input for all subagents. Never put external search keywords here.

```markdown
# 项目作战地图：<Project / Topic Name>

## 终点（Destination）
- <最终要产出的结果或要拍板的边界，1–2 句>

## 现状底牌（Notes）
- <要素 1：用户真实资源 / 工具 / 技能现状>
- <要素 2：时间 / 预算 / 已有素材等硬条件>

## 明确不做（Out of scope）
- <明确排除的能力、做法或范围；所有子 Agent 遇到直接绕开或淘汰>

## 已定结论与待解迷雾（Decisions & Fog）
- **已定结论**：<已拍板的决定；不可逆架构决策同步归档到 `docs/adr/` 并在此简述指向>
- **待解迷雾（Fog）**：<当前还看不清、需靠查前探索或深搜解开的问题；若含关键分叉前提如平台未定，明确标出>
```

---

## 1. Lead Agent 4-Item Confirmation Gate Template (Main Chat Before Locking Yardstick)

Mandatory when Scout Pass returns. Lead Agent must present all 4 items and wait for explicit user confirmation before writing `yardstick.md` or spawning Deep Pass.

```markdown
**探路卡尺确认（<Topic>）**

1. **去哪搜、用什么行内词/实测检索词 & 底牌贴合度**：
   - 首选富矿入口：<Platform/Carrier + 实测检索词 + 为什么贴合 `docs/map.md` 底牌 + 1–2 条样例>
   - 绕开坑区：<低质/水文/搬运或不符合底牌的来源>
2. **收录标准、核验深度与淘汰红线**：
   - 合格信号与核验深度：<行内真标准 + 来源>
   - 淘汰/降级红线：<凡依赖 `Out of scope` 能力的方案一律淘汰或降级标注>
3. **工具盲区与拓展指引（`够不着`）**：
   - <无盲区必须显式写「无（全部目标载体均可直达）」；有则说明盲区、对判断的影响，以及可选工具建议如 `yt-dlp` 等，由你决定装不装>
4. **下一步并行深搜分工（2–4 块）**：
   - Slice 1: <范围 / 入口 / 视角>
   - Slice 2: <范围 / 入口 / 视角>

确认按这把尺子落盘 `yardstick.md` 并开并发深搜吗？如需调整入口、红线或先补工具，直接告诉我。
```

---

## 2. Project Search Yardstick Template (`docs/research/YYYY-MM-DD-<topic>-yardstick.md`)

Written exclusively by the Lead Agent after explicit user confirmation and before dispatching parallel Deep Pass subagents. *(Global Method Card read/write is paused during pilot tuning.)*

```markdown
# 项目搜索卡尺：<Topic Title>

- **Date**: YYYY-MM-DD
- **Project Map**: `docs/map.md` (Read-Only Anchor; or inline Notes/Out-of-scope for standalone runs)
- **Global Method Card**: Paused during pilot tuning
- **Status**: Locked by User (Read-Only for Deep Pass Subagents)

## 1. 本次要解决的问题与底牌约束

- **真实目的与底牌约束**: <decision/goal served & key constraints inherited from `docs/map.md` `Notes`>
- **明确不做（硬淘汰边界）**: <exclusions inherited from `docs/map.md` `Out of scope`>
- **期望结果形态**: <exemplar teardowns / postmortems / workflow comparison / option trade-offs>

## 2. 锁定的渠道与检索词组合

- **首选高质入口（跨载体实测有效，2–4 个）**:
  - <Platform / Carrier — why it fits `Notes` — working query strings>
- **明确绕开的低质/水文区**:
  - <Platform / Content type to exclude and why>

## 3. 收录标准、核验深度与淘汰红线

- **合格样本信号（行内真标准）**: <practitioner criteria + origin URL>
- **核验深度要求**: <e.g., open original video/repo/thread, confirm exact timestamp/version/provenance>
- **直接淘汰 / 降级红线**: <reprints, marketing copy, unverified snippets, and any case requiring `Out of scope` capabilities>

## 4. 探路实测样例与并发分工切块

- **探路实测样例（每入口 1–2 条证明入口有效）**:
  - <Channel A>: <1–2 verified sample links with 1-line note>
  - <Channel B>: <1–2 verified sample links with 1-line note>
- **并行搜索分工建议**:
  - Slice 1: <scope / venue / angle>
  - Slice 2: <scope / venue / angle>
- **已知盲区（`够不着`）**: <`无` or blocked venues, practical impact, optional tools if user wants to unlock>
```

---

## 3. Scout Pass Return Format (Subagent → Lead Agent)

Returned by the single lightweight Scout Pass subagent (2–4 venues max, 1–2 opened samples per venue) for the Lead Agent's 4-item confirmation gate:

```markdown
**探路报告与《搜索卡尺》初稿（<Topic>）**
- **底牌对齐检查**: <confirm read of `docs/map.md` / verbatim `Notes` & `Out of scope`, and how `Out of scope` shaped venue/rubric choices>
- **行内术语与原语词**: <CN insider terms / original-language terms / failure terms + sources>
- **跨载体实测对比（限 2–4 入口，每入口 1–2 样本）**:
  - 富矿入口：<Platform/Carrier + why it fits `Notes` + 1–2 opened sample links>
  - 绕开坑区：<Noisy/reprint/marketing/out-of-scope venues observed>
- **行内评判指标（质量尺子）**:
  - 好样本信号：<criteria + origin URL>
  - 假信号/雷区：<traps + origin URL>
- **建议的本次检索词与收录/淘汰红线**:
  - 检索词组合：<tested queries>
  - 收录与核验深度：<pass bar & verification depth>
  - 淘汰/降级红线：<exclude rules enforcing `Out of scope`>
- **建议并行分工切块（2–4 块）或分叉路线对比**: <orthogonal slices for Deep Pass, or lightweight route-comparison table when running Phase 1 for a `Fog` branching premise>
- **工具盲区（`够不着`）**: <`无` or blocked platforms/media, impact, optional tool ideas>
- **探路自检**: <1-line check confirming `Notes`/`Out of scope` alignment, 1–2 sample lightweight budget, fast-fail discipline, and downstream readiness>
```

---

## 4. Deep Pass Saved File Template (`docs/research/YYYY-MM-DD-<topic>-<slice>.md`)

Adapt section depth to the question; keep prose crisp and scannable.

```markdown
# <Topic Title>

- **Date**: YYYY-MM-DD
- **Project Map**: `docs/map.md` (read-only; or inline constraints)
- **Locked Yardstick**: `docs/research/YYYY-MM-DD-<topic>-yardstick.md`
- **Assigned Slice**: <slice scope / angle>

## Executive Conclusion

- <Key takeaway 1 + when it applies> (**强度：强 / 中 / 弱**)
- <Key takeaway 2 + when it applies> (**强度：强 / 中 / 弱**)

## Constraint Fit & Yardstick Check

- **底牌与按尺核验结果**: <how findings held up against both the locked yardstick and `docs/map.md` `Notes` / `Out of scope`>

## Source Ledger (Primary Sources)

| Claim / Finding | Origin Source (URL / Repo / Video) | Author / Context & Date | Strength |
|---|---|---|---|
| ... | ... | Maintainer / Practitioner, YYYY-MM | 强 / 中 / 弱 |

## Known Pitfalls, Disagreements & Rework Scope

- <Real failure mode, practitioner disagreement, or migration trap — plus rework scope (Local / Interface / Architecture) and source>

## Practitioner Trade-Offs (For User Decision)

- <Choices or trade-offs practitioners genuinely weigh under the user's `Notes`, in plain language>

## Remaining Unknowns

- **未解缺口**: <what stayed unclear, why (方向错 / 查询差 / 够不着), whether it matters, and optional tool suggestions if blocked by `够不着`>
```

---

## 5. Deep Pass Main-Chat Return Format (≤ 1 Screen)

Return only this concise summary to the main thread; leave full tables in the saved file.

```markdown
**调研结论（<Topic>）**
- 核心结论：<2–4 bullets aligned to locked yardstick & `Notes`, each tagged 强/中/弱>
- 底牌与按尺核验：<1–2 lines on yardstick compliance & fit with `Notes` / `Out of scope`>
- 关键出处：<2–4 origin links>
- 主要踩坑与分歧：<top 1–2 failure modes, disagreements, or rework risks>
- 行内取舍建议：<1–2 decisions for the user to weigh>
- 剩余未知：<honest gaps; explicitly state `无` if none, or note `够不着` + optional tool choices>
- 调研留档：`docs/research/YYYY-MM-DD-<topic>-<slice>.md`（依据：`docs/map.md` + `docs/research/YYYY-MM-DD-<topic>-yardstick.md`）
```
