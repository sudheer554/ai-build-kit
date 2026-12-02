# Class booking scores

Baseline date **2026-12-01**. Source: `thought-2026-12-01-kit-tests.md`.
Use the same [brief](BRIEF.md) for both kit modes. Empty cells are awaiting
measurements.

## Planning

Both baselines used Claude Opus via Claude Code 2.1.333 in headless mode,
with a fresh session per step and the instruction "decide the rest".
Cost is API equivalent from `total_cost_usd`.

| Measure | lwh (34c3300, 0.1.0) | Superpowers (22f0b46, 7.0.2) | abk quick | abk production |
|---|---|---|---|---|
| Planning time | 718 s (~12 min) | 452 s (~7.5 min) | | |
| Cost (API equivalent) | $3.74 | $2.61 | | |
| Tasks | 31 in 6 milestones | 11 | | |
| Written output | 270-line plan, 31 task files, 15 Claude rules | 263-line design, 435-line plan | | |
| Review steps | Per milestone and whole app | Plan self-review | | |
| Human-only tasks listed | Yes | No | | |
| Mentions of double clicks or idempotency | 29 | 2 | | |
| Mentions of CSRF | 20 | 1 | | |
| Mentions of overbooking, transactions, or locks | 97 | 32 | | |
| Mentions of backups | 2 | 28 | | |
| Mentions of tests | 107 | 140 | | |

Mention counts came from text search. They measure attention in the plan.

## Build (first group only)

Both baselines used Codex CLI 0.171, GPT-6.2-Sol at high effort, and the
workspace-write sandbox. Claude reran the tests.

| Measure | lwh (34c3300) | Superpowers (22f0b46) | abk quick | abk production |
|---|---|---|---|---|
| Scope | M0 and M1 (T00–T11) | Tasks 1–5 and 8 | | |
| Build time | 1,269 s (~21 min) | 332 s (~5.5 min) | | |
| Tokens (in / cached / out / reasoning) | 8.97M / 8.80M / 72.6k / 24.4k | 2.29M / 2.21M / 18.0k / 3.9k | | |
| Tests passed / failed | 101 / 0 | 39 / 0 | | |
| Browser UI tests | 17 included | Unreported | | |
| Test rerun time | 49 s | 1.7 s | | |
| App code (Python, HTML, CSS, JS) | ~2,860 lines | ~985 lines | | |
| Home / admin login HTTP status | 200 / 200 | 404 (home outside build scope) / 200 | | |
| Other evidence | Ruff, mypy, pip-audit, gitleaks, accessibility, 375 px layout, lockout after restart, recovery, CSRF | Confirmed failing test first at each step | | |
| Run limits | Docker daemon off, commits blocked by sandbox | Commits blocked by sandbox | | |

Build scopes differed. Compare common acceptance checks before drawing
conclusions from time, tokens, or test counts.
