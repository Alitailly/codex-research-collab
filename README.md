# Codex Research & Collaboration Workflow

面向 OpenAI Codex（CLI & Desktop）的跨对话一手调研与设计协作扩展包，解决陌生领域调研中的四个常见痛点：**搜前未对齐真实意图**、**外行检索词陷入二手营销内容**、**多轮搜索撑爆主对话上下文**以及**外部检索词污染项目内部业务词汇表**。

## 目录结构

- `drafts/skills/deep-research/` — 跨领域深度调研主技能（搜前对齐、按需查前探索与方法卡复用、四类能力槽位路由及 Windows 安全降级、结构化调研留档与一屏摘要模板）
- `drafts/skills/grill-with-research/` — 仅显式调用（`$grill-with-research`）的取证式设计访谈技能
- `drafts/agents/researcher.toml` — 专属调研子 Agent 声明
- `drafts/research-cards/_TEMPLATE.md` — 跨项目复用的领域方法卡空白模板（领域检索词表 + 领域质量尺子）
- `drafts/AGENTS.pilot.md` / `pilot/` — 单工作区试点协作引导规则与隔离试点环境
- `scripts/verify-pilot.ps1` — 一键启动严格配置与哈希一致性体检脚本
- `scripts/rollback-pilot.ps1` — 支持 `-WhatIf` 的安全回滚脚本（默认保留已沉淀的方法卡）

## 快速验证与回滚

```powershell
# 体检已部署配置与 Codex 严格启动校验
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-pilot.ps1

# 预览安全回滚（不实际删除文件）
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\rollback-pilot.ps1 -WhatIf
```
