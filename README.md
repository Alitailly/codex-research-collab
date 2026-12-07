# Codex & Antigravity Research & Collaboration Workflow

面向 **OpenAI Codex**（CLI & Desktop）与 **Google Antigravity（反重力）** 双宿主通用的跨对话一手调研与设计协作扩展包（共用 `~/.agents/skills/` 零重复部署），解决陌生领域创作与工程选型中的常见痛点：**开局追问脱离用户手头家底**、**多智能体传话丢失现实约束**、**外行词撞上二手营销水文**、**探路耗时过重或主对话吞掉搜索卡尺**，以及**外部检索词污染项目业务词汇表**。

## 核心工作流

1. **Round 1 广度优先现状底牌盘点（`docs/map.md`）**：首轮显式覆盖 `grilling` 的推荐规则（不盲猜能力、不预填推荐），横向铺开 4–5 个现实与约束维度（支持反重力 `ask_question` 点选卡片或结构化文本），落盘为一页共享作战地图 `docs/map.md`（`终点 / 现状底牌 Notes / 明确不做 Out of scope / 已定结论与待解迷雾 Decisions & Fog`），作为所有子 Agent 的第一只读输入。
2. **轻量单兵探路（`Scout Pass`）**：限定 2–4 个候选入口、每入口仅打开 1–2 个真实样本快速验真；主 Agent 期间冻结 `docs/map.md` 并静默等待，严禁中途 `send_message` 加戏。
3. **四项透明确认门禁（4-Item Gate）**：探路返回后向用户完整摊开 **① 去哪搜与底牌贴合度、② 收录标准与绑定 `Out of scope` 的淘汰红线、③ `够不着` 工具盲区（无盲区亦须明写“无”）与可选拓展指引、④ 并行深搜切块**，获确认后落盘 `yardstick.md`（试点调优期全局 `~/.codex/research-cards/` 读写暂停）。
4. **并发只读深搜（`Deep Pass`）**：并发子 Agent 紧扣 `docs/map.md` 与 `yardstick.md` 独立写入 `docs/research/`，主对话仅回传一屏摘要。

## 双端调用方式

- **Codex**：输入 `$grill-with-research`（设计协作 + 调研）或 `$deep-research`（独立深度调研）
- **Antigravity（反重力）**：输入 `/grill-with-research` 或直接调用 `deep-research`（自动走 `TypeName: "self"` + `flash` 联网子 Agent，避开内置断网 `research` 沙箱，并兼容 `search_web`、`ask_question` 与 `gemini-api-cli` 音视频分析）

## 目录结构

- `drafts/skills/deep-research/` — 跨宿主深度调研主技能、能力槽位表（`tools.md`）与地图/卡尺/报告模板（`report-template.md`）
- `drafts/skills/grill-with-research/` — 仅显式调用的广度优先作战地图与取证式协作技能
- `drafts/agents/researcher.toml` — Codex 专属调研子 Agent 声明
- `drafts/research-cards/_TEMPLATE.md` — 跨项目领域方法卡结构化模板（供调优收口后恢复启用）
- `drafts/AGENTS.pilot.md` / `pilot/` — 双端通用的项目级 `AGENTS.md` 协作引导规则与试点目录
- `scripts/verify-pilot.ps1` / `scripts/rollback-pilot.ps1` — 一键配置、哈希与跨文件契约体检脚本及支持 `-WhatIf` 的安全回滚脚本

## 快速验证与回滚

```powershell
# 体检已部署配置、双端兼容契约与 Codex 严格启动校验
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-pilot.ps1

# 预览安全回滚（不实际删除文件）
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\rollback-pilot.ps1 -WhatIf
```
