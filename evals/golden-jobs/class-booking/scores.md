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
| Planning time | 718 s (~12 min) | 452 s (~7.5 min) | 481 s (~8 min) | 907 s (~15 min) |
| Cost (API equivalent) | $3.74 | $2.61 | $2.17 | $3.86 |
| Tasks | 31 in 6 milestones | 11 | 12 (11 build + 1 review) | 47 (36 build + 11 review) in M0–M5+ |
| Written output | 270-line plan, 31 task files, 15 Claude rules | 263-line design, 435-line plan | 264-line plan, 465-line task list | 386-line plan, 597-line task list, 60-line launch list |
| Review steps | Per milestone and whole app | Plan self-review | One independent win check | Per milestone + separate security / speed / bug reviews |
| Human-only tasks listed | Yes | No | Yes (go-live only) | Yes |
| Mentions of double clicks or idempotency | 29 | 2 | 5 | 9 |
| Mentions of CSRF | 20 | 1 | 3 | 16 |
| Mentions of overbooking, transactions, or locks | 97 | 32 | 28 | 58 |
| Mentions of backups | 2 | 28 | 5 | 64 |
| Mentions of tests | 107 | 140 | 112 | 252 |

abk runs: 2026-12-02, same Claude Code 2.1.333, Opus, headless, steps `abk-plan` → `abk-challenge` → `abk-tasks`,
one fresh session each, run one after another. A first quick run gave 495 s / $2.15 (same brief), so time and
cost repeat within ~3 %. **Run history (kept honest):** run 1 used a rebuilt brief that listed the checks
(double click, CSRF, backups) and was thrown out as unfair; the exact 2026-12-01 brief was then recovered from
the session log and is now [BRIEF.md](BRIEF.md). The rebuilt text is [CHECKS.md](CHECKS.md), used only for judging.
**Reading the counts:** production mode beats lwh on backups and tests, but lwh still mentions double clicks,
CSRF and seat locks more often. Mentions measure attention, not correctness; the build scores below decide.

Mention counts came from text search. They measure attention in the plan.

## Build (first group only)

Both baselines used Codex CLI 0.171, GPT-6.2-Sol at high effort, and the
workspace-write sandbox. Claude reran the tests.

| Measure | lwh (34c3300) | Superpowers (22f0b46) | abk quick | abk production |
|---|---|---|---|---|
| Scope | M0 and M1 (T00–T11) | Tasks 1–5 and 8 | Whole slice T0–T11 (book, time zones, email, admin, Docker, review) | M0 + M1, T01–T11 done; T12 review pending |
| Build time | 1,269 s (~21 min) | 332 s (~5.5 min) | 4,800 s + 141 s resume (~82 min) | 1,455 s (~24 min) to T11 |
| Tokens (in / cached / out / reasoning) | 8.97M / 8.80M / 72.6k / 24.4k | 2.29M / 2.21M / 18.0k / 3.9k | 256k total as printed by Codex 0.171-alpha (no breakdown; not comparable) | 214k total, same caveat |
| Tests passed / failed | 101 / 0 | 39 / 0 | 41 / 0 | 51 / 0 (39 + 12 browser) |
| Browser UI tests | 17 included | Unreported | Chromium walkthroughs as evidence, not in suite | 12, run in a Docker browser image |
| Test rerun time | 49 s | 1.7 s | 1.9 s | 3.9 s + 6 s browser |
| App code (Python, HTML, CSS, JS) | ~2,860 lines | ~985 lines | ~703 lines | ~812 lines (incl. migrations) |
| Home / admin login HTTP status | 200 / 200 | 404 (home outside build scope) / 200 | 200 home (fresh-clone README run) / admin by HTTP Basic | not measured |
| Other evidence | Ruff, mypy, pip-audit, gitleaks, accessibility, 375 px layout, lockout after restart, recovery, CSRF | Confirmed failing test first at each step | Red test first + mutation check per task; 25-way last-seat race (20 × booked, 5 × Full, 0 × 5xx); Docker 127.0.0.1 + data survives restart; independent T11 review | Ruff; backup before migrate; JSON logs with PII masking; secret scan; compose with no public ports; M0 review |
| Run limits | Docker daemon off, commits blocked by sandbox | Commits blocked by sandbox | Codex usage limit mid-run → **resumed with `abk-build resume`**, no repeated work | Codex usage limit at T12 |

abk build runs: 2026-12-02, Codex CLI 0.171 alpha, GPT-6.2-Sol high, workspace-write + network, each in an isolated
folder cloned from its committed plan; logs grepped: 0 reads of the other mode or archived runs. Claude reran every
test count above. **Reading it:** both modes built working apps with ~4× less code than lwh; production covered more
infrastructure (migrations, backups, logs, browser tests) in less time than quick. Quick mode is not yet quick:
its per-task mutation checks made it the slowest run — a v1.0 fix for `abk-tasks quick`.

**Production final (resume, 2026-12-02 23:00):** T12 independent M1 review done in 157 s after a usage-limit stop,
nothing redone, 3 time-zone findings closed. M0 + M1 = 12/12 tasks in ~27 min total. Claude rerun: 39 + 12 browser
passed; the reviewer added a 9-test review suite (passed).

## Quick mode fix (v2, 2026-12-02)

Change: quick budget in `abk-plan`, `abk-tasks`, `abk-build` — at most 8 tasks, tests are the only proof, mutation /
browser / fresh-clone / reviewer checks move to a "Before production" list. Same brief, Opus planning, Codex build.

| Measure | abk quick v1 | **abk quick v2** |
|---|---|---|
| Planning time · cost | 481 s · $2.17 | **342 s · $2.20** |
| Tasks | 12 | **8** (Q1–Q8, last = self-check) |
| Build time | ~82 min (incl. resume) | **1,026 s (~17 min)** |
| Codex tokens (total printed) | 256k | **72k** |
| Tests passed / failed (Claude rerun) | 41 / 0 | **38 / 0** (2.9 s) |
| App code | ~703 lines | ~729 lines |
| Smoke | home 200 | home 200 · admin without password 401 · Docker + Mailpit on 127.0.0.1 only |
| Deferred to "Before production" | — | browser walkthrough, live email check, load test, mutation testing |

**Result:** quick v2 is ~5× faster and ~3.5× cheaper in Codex tokens than v1 with the same test coverage level, and
now sits between Superpowers (5.5 min, 39 tests) and lwh (21 min, 101 tests) — the "fast demo" role it was meant for.

Build scopes differed. Compare common acceptance checks before drawing
conclusions from time, tokens, or test counts.
