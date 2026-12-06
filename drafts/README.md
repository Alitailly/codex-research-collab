# 审阅草案包说明（已审核修订，尚未安装）

本目录下的全部文件均为**经审核并按最新对齐意见修订后的草案**，尚未写入 `~/.agents/` 或 `~/.codex/`，也未覆盖项目根目录现有的 `AGENTS.md` 或 `outputs/跨对话研究与协作改造方案_v2.md`。

## 核心设计原则

1. **搜前先跟人头脑风暴对齐（Search Alignment）**：重调研动手前，先和用户快速对齐三件事——**我想干什么（真实目的与现实约束）/ 我想搜什么（一起头脑风暴切入方向与盲区）/ 我想要什么样的结果（踩坑复盘、工作流拆解还是横评）**，对齐后再派子 Agent 或开搜。
2. **过程只给指导意见，不绑死 AI（Flexible Heuristics）**：取消死板的调用次数配额、固定查询条数、强制刷新天数等机械约束，把渠道组合、深浅节奏和换路时机完全交给 AI 判断。
3. **结果诚实留档（Honest Output）**：追一手出处、标清 `强 / 中 / 弱` 与适用场景、不掩盖分歧与缺口；完整留档进 `docs/research/`，回主对话只给 ≤1 屏摘要。

## 草案清单与目标落点（共 9 个可安装文件）

| 草案文件 | 作用 | 审批后的目标落点 |
|---|---|---|
| `drafts/skills/deep-research/SKILL.md` | 深度调研主规范：搜前头脑风暴三对齐 → 方法卡参考 → 柔性搜索指导意见 → 诚实交付 | `~/.agents/skills/deep-research/SKILL.md` |
| `drafts/skills/deep-research/agents/openai.yaml` | Codex `/skills` 面板元数据 | `~/.agents/skills/deep-research/agents/openai.yaml` |
| `drafts/skills/deep-research/references/tools.md` | 工具能力槽位表（含 Windows 安全命令与 `gh` 未登录降级） | `~/.agents/skills/deep-research/references/tools.md` |
| `drafts/skills/deep-research/references/report-template.md` | `强/中/弱` 定义 + 对齐目标记录 + 精炼调研留档模板与一屏摘要格式 | `~/.agents/skills/deep-research/references/report-template.md` |
| `drafts/skills/grill-with-research/SKILL.md` | 仅显式触发的取证式访谈（含搜前方向对齐，兼容 Codex Desktop 子 Agent 派发） | `~/.agents/skills/grill-with-research/SKILL.md` |
| `drafts/skills/grill-with-research/agents/openai.yaml` | 设为仅显式调用（`policy.allow_implicit_invocation: false`） | `~/.agents/skills/grill-with-research/agents/openai.yaml` |
| `drafts/agents/researcher.toml` | 专属调研子 Agent（CLI 原生生效；含兜底底线） | `~/.codex/agents/researcher.toml` |
| `drafts/research-cards/_TEMPLATE.md` | 跨项目领域方法卡轻量模板（行内词、入口、质量尺子与踩坑去处） | `~/.codex/research-cards/_TEMPLATE.md` |
| `drafts/AGENTS.pilot.md` | 单项目试点规则（重调研前先对齐“想干什么/想搜什么/想要什么结果”） | `<试点项目目录>/AGENTS.md` |

> **关键路径修正**：Codex 用户级 Skill 发现目录是 `~/.agents/skills/`（官方文档 + 本机会话日志已核实），而非 `~/.codex/skills/`（仅存放 `.system`）。

## 交给执行者的安装与验证清单

1. **可选前置准备**：执行一次 `gh auth login`（当前本机 `gh` 未登录；若暂不登录，`tools.md` 已内置 `curl.exe` 调 GitHub 公开 REST API 的降级）。
2. **复制文件**：按上表复制到 `~/.agents/skills/`、`~/.codex/agents/researcher.toml`、`~/.codex/research-cards/_TEMPLATE.md` 及 `<试点项目目录>/AGENTS.md`（切勿修改 `~/.codex/plugins/cache/` 下的 `mattpocock-skills` 缓存）。
3. **配置体检**：运行 `& "C:\Program Files\WindowsApps\OpenAI.Codex_26.1201.5006.0_x64__2p2nqsd0c76g0\app\resources\codex.exe" app-server --print-startup-config --strict-config`，确认退出码为 0。
4. **新会话冒烟核对**：
   - 在 Codex 输入 `/skills` 或 `$`，确认能看到 `Deep Research` 与 `Grill with Research`；输入 `$grill-with-research` 可正常启动；
   - 发起一个陌生领域话题时，确认主 Agent 会先和你头脑风暴并对齐“想干什么 / 想搜什么 / 想要什么样的结果”，再派子 Agent（`fork_turns: "none"`）执行搜索。
5. **单话题盲测**：在试点目录用一个真实课题跑完一轮，查看 `docs/research/*.md` 是否真正答到了对齐的目标，并按 `方向错 / 查询差 / 够不着` 评估是否需要二阶段 CLI。

## 审阅修订记录（2026-12-06）

- **搜前头脑风暴三对齐**：在 `deep-research`、`grill-with-research` 与 `AGENTS.pilot.md` 中统一加入搜前对齐环节（想干什么 / 想搜什么方向 / 想要什么样的结果），像做项目对齐需求一样先对齐搜索意图；子 Agent 接到已对齐 Brief 后直接开干，不重复打扰。
- **搜索条件去死板化**：移除机械的调用次数预算、固定查询条数、强制过期天数等硬性捆绑，改为方向性指导意见（优先找一线实物与复盘、重要结论看原文并留意利益相关性与场景匹配、结果同质化时自由换路、答透即停）。
- **本机 Codex 与 Windows 排雷**：修正安装目录为 `~/.agents/skills/`；补齐两份 `agents/openai.yaml` 与 `$skill` 调用语法；用 `fork_turns: "none"` + 显式指向 `deep-research/SKILL.md` 绕过 Codex Desktop `spawn_agent` 无 `agent_type` 限制（`openai/codex#32291`）；修正 `grill-with-docs` 不可见依赖及 Windows PowerShell 下 `npx.cmd` / `curl.exe -sL` / `gh` 免登录降级。
