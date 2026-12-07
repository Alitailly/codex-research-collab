# Research Tool Capability Slots

Pick tools by the **type of primary evidence** needed, following the preferred → fallback order. This table is an **extensible capability map**, not a fixed ceiling—new tools can be added or promoted in the matching slot as the user's needs evolve.

| Capability Slot | When to Use | Preferred (Currently Ready) | Fallback (Windows-Safe) | Optional Expansion Ideas (Examples, Not Exhaustive) |
|---|---|---|---|---|
| **General & Recent Web** | Broad scouting, recent discussions, cross-language queries, postmortems | `web_search` (live) | Refine with `site:`, original-language terms, or artifact keywords (`postmortem`, `migrated from`, `复盘`) | `last30days-cn` / `last30days` CLI, domain RSS/search CLIs |
| **Code Repos, Issues & Maintainer Signals** | Star trajectory, real user bug reports, migration issues, release cadence, source inspection | `gh` CLI (`gh search issues`, `gh repo view`, `gh issue list`, `gh release list`) | If `gh` is unauthenticated, query `curl.exe -sL "https://api.github.com/..."` (`search/issues`, `repos/.../issues`) or `web_search` with `site:github.com` | `context7` / `deepwiki` (if heavy API/repo architecture lookup recurs) |
| **Dynamic Pages, Forums & Video Pages** | Full-page reading, JS-rendered pages, community threads, video spoken content/comments | `browser` / `chrome` plugin | `curl.exe -sL "https://r.jina.ai/<url>"` for clean Markdown (use `curl.exe`, not PowerShell's `curl` alias) | `yt-dlp` (video subtitles/metadata), `Agent-Reach` CLI (social/community platforms) |
| **Existing Community Methods / Skills** | Checking whether an established agent skill or practitioner playbook already exists | `npx.cmd skills find <query>` (read-only inspection; use `npx.cmd` on Windows PowerShell) | GitHub search via `gh` or `api.github.com` | Any domain-specific skill or CLI chosen by the user |

## Guidance & Tool Expansion

- **Read-only during active search**: While running a research pass, stick to read-only commands with currently available tools rather than installing packages silently in the background.
- **Scout Pass fast-channel & fail-fast discipline**: During lightweight `Scout Pass` (2–4 venues max, 1–2 opened samples per venue), prefer fast channels (`web_search`, `curl.exe -sL "https://r.jina.ai/<url>"`) before `browser`. If a venue hits a login wall, paywall, or anti-bot gate, **fail fast to `够不着`** instead of grinding retries.
- **Read full sources on key claims**: Open the full source page for every Source Ledger entry in `Deep Pass` (use the Dynamic Pages slot whenever `web_search` only gives snippets).
- **Advise when blocked (`够不着`), let the user choose**: If preferred and fallback options cannot reach valuable primary evidence (e.g., missing video captions, login walls, closed social platforms), log `够不着` honestly and downgrade claim strength—and briefly suggest practical tool options that could solve that specific gap (from the examples above or any better-fitting CLI/skill), noting trade-offs such as zero-config vs. account/cookie setup so the user can decide freely.
- **Persist user-approved additions**: When the user chooses to install a new tool, help verify it and update `~/.agents/skills/deep-research/references/tools.md` (promoting it into Preferred or Fallback) so future conversations inherit it automatically.
