# Research Report, Yardstick & Main-Chat Templates

## Evidence Strength (`强 / 中 / 弱`)

- **强**: Multiple independent primary sources point the same way, backed by real-world use under conditions comparable to the user's.
- **中**: Supported by primary material, but from a small/one-sided sample, a noticeably different scale/version, or with open practitioner disagreement.
- **弱**: Secondary summaries only, vendor/promotional claims without independent validation, inference, or primary source unreachable.

*(Paraphrases of the same original count as one source.)*

---

## 1. Project Search Yardstick Template (`docs/research/YYYY-MM-DD-<topic>-yardstick.md`)

Written exclusively by the Lead Agent after user confirmation and before dispatching parallel Deep Pass subagents.

```markdown
# 项目搜索卡尺：<Topic Title>

- **Date**: YYYY-MM-DD
- **Based on Method Card**: `~/.codex/research-cards/<domain>.md` (reused / updated / newly created)
- **Status**: Locked by User (Read-Only for Deep Pass Subagents)

## 1. 本次要解决的问题与期望结果形态

- **真实目的与约束**: <decision/goal served & key practical constraints>
- **期望结果形态**: <exemplar teardowns / postmortems / workflow comparison / option trade-offs>

## 2. 锁定的渠道与检索词组合

- **首选高质入口（跨载体实测有效）**:
  - <Platform / Carrier — why it is high-signal — working query strings>
- **明确绕开的低质/水文区**:
  - <Platform / Content type to exclude and why>

## 3. 收录标准、核验深度与淘汰红线

- **合格样本信号（行内真标准）**: <practitioner criteria + origin URL>
- **核验深度要求**: <e.g., open original video/repo/thread, confirm exact timestamp/version/provenance>
- **直接淘汰红线**: <reprints, marketing copy, off-topic matches, unverified snippets>

## 4. 探路实测样例与并发分工切块

- **探路实测样例（证明入口有效）**:
  - <Channel A>: <2–3 verified sample links with 1-line note>
  - <Channel B>: <2–3 verified sample links with 1-line note>
- **并行搜索分工建议**:
  - Slice 1: <scope / venue / angle>
  - Slice 2: <scope / venue / angle>
- **已知盲区（`够不着`）**: <blocked venues, practical impact, optional tools if user wants to unlock>
```

---

## 2. Scout Pass Return Format (Subagent → Lead Agent)

Returned by the single Scout Pass subagent for user review and Lead Agent locking (keep concise and decision-ready):

```markdown
**探路报告与《搜索卡尺》初稿（<Topic>）**
- **行内术语与原语词**: <CN insider terms / original-language terms / failure terms + sources>
- **跨载体实测对比**:
  - 富矿入口：<Platform/Carrier + why + 2–3 opened sample links>
  - 绕开坑区：<Noisy/reprint/marketing venues observed>
- **行内评判指标（领域质量尺子）**:
  - 好样本信号：<criteria + origin URL>
  - 假信号/雷区：<traps + origin URL>
- **建议的本次检索词与收录/淘汰红线**:
  - 检索词组合：<tested queries>
  - 收录与核验深度：<pass bar & verification depth>
  - 淘汰红线：<exclude rules>
- **建议并行分工切块（2–4 块）**: <orthogonal slices for Deep Pass>
- **工具盲区（`够不着`）**: <blocked platforms, impact, optional tool ideas>
- **探路自检**: <1-line check confirming cross-carrier verification, practitioner-sourced rubric, and downstream readiness>
```

---

## 3. Deep Pass Saved File Template (`docs/research/YYYY-MM-DD-<topic>-<slice>.md`)

Adapt section depth to the question; keep prose crisp and scannable.

```markdown
# <Topic Title>

- **Date**: YYYY-MM-DD
- **Locked Yardstick**: `docs/research/YYYY-MM-DD-<topic>-yardstick.md`
- **Method Card**: `~/.codex/research-cards/<domain>.md` (read-only)
- **Assigned Slice**: <slice scope / angle>

## Executive Conclusion

- <Key takeaway 1 + when it applies> (**强度：强 / 中 / 弱**)
- <Key takeaway 2 + when it applies> (**强度：强 / 中 / 弱**)

## Domain Quality & Fit Check

- **按尺核验结果**: <how findings held up against the locked yardstick & fit with user's context>

## Source Ledger (Primary Sources)

| Claim / Finding | Origin Source (URL / Repo / Video) | Author / Context & Date | Strength |
|---|---|---|---|
| ... | ... | Maintainer / Practitioner, YYYY-MM | 强 / 中 / 弱 |

## Known Pitfalls, Disagreements & Rework Scope

- <Real failure mode, practitioner disagreement, or migration trap — plus rework scope (Local / Interface / Architecture) and source>

## Practitioner Trade-Offs (For User Decision)

- <Choices or trade-offs practitioners genuinely weigh, in plain language>

## Remaining Unknowns & Yardstick Feedback

- **未解缺口**: <what stayed unclear, why (方向错 / 查询差 / 够不着), whether it matters, and optional tool suggestions if blocked by 够不着>
- **卡尺反馈（交主 Agent 核查反哺）**: <1–2 concrete notes on queries/venues that outperformed or missed>
```

---

## 4. Deep Pass Main-Chat Return Format (≤ 1 Screen)

Return only this concise summary to the main thread; leave full tables in the saved file.

```markdown
**调研结论（<Topic>）**
- 核心结论：<2–4 bullets aligned to locked yardstick, each tagged 强/中/弱>
- 按尺核验与适配体检：<1–2 lines on yardstick compliance & fit with user's context>
- 关键出处：<2–4 origin links>
- 主要踩坑与分歧：<top 1–2 failure modes, disagreements, or rework risks>
- 行内取舍建议：<1–2 decisions for the user to weigh>
- 剩余未知：<honest gaps; if blocked by 够不着, briefly note optional tool choices>
- 卡尺反馈：<1–2 lines for Lead Agent to review & merge into global Method Card>
- 调研留档：`docs/research/YYYY-MM-DD-<topic>-<slice>.md`（依据卡尺：`docs/research/YYYY-MM-DD-<topic>-yardstick.md`）
```
