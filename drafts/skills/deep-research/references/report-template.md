# Research Report & Main-Chat Summary Templates

## Evidence Strength (`强 / 中 / 弱`)

- **强**: Multiple independent primary sources point the same way, backed by real-world use under conditions comparable to the user's.
- **中**: Supported by primary material, but from a small/one-sided sample, a noticeably different scale/version, or with open practitioner disagreement.
- **弱**: Secondary summaries only, vendor/promotional claims without independent validation, inference, or primary source unreachable.

*(Paraphrases of the same original count as one source.)*

## 1. Saved File Template (`docs/research/YYYY-MM-DD-<topic>.md`)

Adapt section depth to the question; keep prose crisp and scannable.

```markdown
# <Topic Title>

- **Date**: YYYY-MM-DD
- **Aligned Brief**:
  - **想干什么（目标与场景）**: <decision served & key practical constraints>
  - **重点探索方向**: <agreed angles / questions explored>
  - **期望结果形态**: <what kind of evidence or comparison the user wanted>
- **Method Card**: `~/.codex/research-cards/<domain>.md` (reused / updated / newly created / none)

## Executive Conclusion

- <Key takeaway 1 + when it applies> (**强度：强 / 中 / 弱**)
- <Key takeaway 2 + when it applies> (**强度：强 / 中 / 弱**)

## Domain Quality & Fit Check

- **领域质量尺子**: <key practitioner criteria, if applicable>
- **结论体检**: <where the evidence is solid for the user's situation, and where to stay cautious>

## Source Ledger (Primary Sources)

| Claim / Finding | Origin Source (URL / Repo / Video) | Author / Context & Date | Strength |
|---|---|---|---|
| ... | ... | Maintainer / Practitioner, YYYY-MM | 强 / 中 / 弱 |

## Known Pitfalls, Disagreements & Rework Scope

- <Real failure mode, practitioner disagreement, or migration trap — plus rework scope (Local / Interface / Architecture) and source>

## Practitioner Trade-Offs (For User Decision)

- <Choices or trade-offs practitioners genuinely weigh, in plain language>

## Remaining Unknowns & Brief Search Trail

- **未解缺口**: <what stayed unclear, why (方向错 / 查询差 / 够不着), whether it matters, and optional tool suggestions if blocked by 够不着>
- **有效路径备注**: <2–3 short notes on channels/queries that worked or missed, for future reuse>
```

---

## 2. Main-Chat Return Format (≤ 1 Screen)

Return only this concise summary to the main thread; leave full tables in the saved file.

```markdown
**调研结论（<Topic>）**
- 核心结论：<2–4 bullets aligned to Desired Output Shape, each tagged 强/中/弱>
- 领域质量尺子与适配体检：<1–2 lines on practitioner bar & fit with user's context>
- 关键出处：<2–4 origin links>
- 主要踩坑与分歧：<top 1–2 failure modes, disagreements, or rework risks>
- 行内取舍建议：<1–2 decisions for the user to weigh>
- 剩余未知：<honest gaps; if blocked by 够不着, briefly note optional tool choices for the user>
- 调研留档：`docs/research/YYYY-MM-DD-<topic>.md`（方法卡：`~/.codex/research-cards/<domain>.md`）
```
