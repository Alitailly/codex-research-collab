# Research Tool Capability Slots

Pick tools by the **type of primary evidence** needed, following the preferred → fallback order. When new CLI tools are installed later, add or promote them in the matching slot below without changing `SKILL.md`.

| Capability Slot | When to Use | Preferred (Phase 1) | Fallback (Windows-Safe) | Future Drop-In Slot (Phase 2, On Demand) |
|---|---|---|---|---|
| **General & Recent Web** | Broad scouting, recent discussions, cross-language queries, postmortems | `web_search` (live) | Refine with `site:`, original-language terms, or artifact keywords (`postmortem`, `migrated from`, `复盘`) | `last30days-cn` / `last30days` CLI |
| **Code Repos, Issues & Maintainer Signals** | Star trajectory, real user bug reports, migration issues, release cadence, source inspection | `gh` CLI (`gh search issues`, `gh repo view`, `gh issue list`, `gh release list`) | If `gh` is unauthenticated, query `curl.exe -sL "https://api.github.com/..."` (`search/issues`, `repos/.../issues`) or `web_search` with `site:github.com` | `context7` / `deepwiki` (only if heavy API/repo architecture lookup recurs) |
| **Dynamic Pages, Forums & Video Pages** | Full-page reading, JS-rendered pages, community threads, video metadata/comments | `browser` / `chrome` plugin | `curl.exe -sL "https://r.jina.ai/<url>"` for clean Markdown (use `curl.exe`, not PowerShell's `curl` alias) | `Agent-Reach` CLI / `yt-dlp` (subtitles & metadata) |
| **Existing Community Methods / Skills** | Checking whether an established agent skill or practitioner playbook already exists | `npx.cmd skills find <query>` (read-only inspection; use `npx.cmd` on Windows PowerShell) | GitHub search via `gh` or `api.github.com` | — |

## Usage Notes

- Use read-only commands during research; package installs, system config changes, and third-party scripts are out of scope.
- Open the full source page for every Source Ledger entry (use the Dynamic Pages slot whenever `web_search` only gives snippets).
- If a slot fails because content is unreachable (login wall, anti-bot block, missing captions), try the fallback once; if still unreachable, log `够不着` in the Search Trail and downgrade the claim's strength honestly.
