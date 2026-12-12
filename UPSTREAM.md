# Upstream references

The checked commits below are the supplied reference copies for v1.0.
See [CREDITS.md](CREDITS.md) for attribution and
[golden-job scores](evals/golden-jobs/class-booking/scores.md) for the baseline.

| Source | Licence | Last commit checked | Took | Skipped |
|---|---|---|---|---|
| [lwh-ai-coding-skills](https://github.com/hassancs91/lwh-ai-coding-skills) | MIT | `34c3300` | Guided plan interview, fresh challenge, optional mockups, milestone and human tasks, one worker at a time, safe stop, review by severity | Settings changes, automatic commits, separate stack of task files, bundled checklists and templates |
| [Superpowers](https://github.com/obra/superpowers) | MIT | `22f0b46` | Compare approaches, test-first task steps, fresh implementers and reviewers | Automatic commits and a required subagent runtime |
| [GitHub Spec Kit](https://github.com/github/spec-kit) | MIT | `451edb8` (2026-12-02) | Spec → plan → tasks order, already used | CLI and parallel planning files, constitution file, bundled templates and checklists, workflow runner, auto-commit hooks |

## Hasan launch checklist review · 2026-12-12

Source: Hasan Aboul Hasan, "Do This Before You Launch Any Claude Code App" (YouTube, 2026-12-11) and his free
checklist page. 10 checks compared with `docs/launch-check.md` v1.0.

| His check | Ours in v1.0 | Decision | Reason · eval |
|---|---|---|---|
| Limits (same email, domain exists, per-IP hourly cap, daily cost per user) | Login/signup rate limits, spend caps | **Adopt** (part 7 + part 6 line) | His real case: one address 541 times in 24 min. Eval: the 20-submission burst in the check itself |
| Data ownership · security check command · backups with restore | Parts 2, `abk-secure`, part 2 | Already had | — |
| Debug mode off · admin URL · uptime + error logs · outside-service alerts · email deliverability · maintenance mode | Missing (error tracking only) | **Adopt** (part 7) | Checklist lines only, no build behaviour change; each needs its own proof when walked. Eval: next class-booking launch walk records proof or a skip reason for every part 7 line |

## Spec Kit review · 2026-12-03 (`451edb8`)

| Idea (Spec Kit file) | Decision | Reason · eval that would justify it |
|---|---|---|
| Check each task against its linked requirement (`templates/commands/analyze.md`) | Later | Cheap, one line in `abk-tasks`. Needs an eval first: seed an out-of-scope payment task in class-booking; it must be caught while quick mode stays ≤ 8 tasks. |
| Up to five focused questions (`clarify.md`) | Later | Could shorten `abk-plan` interviews. Eval: fewer turns, same coverage, fixed answers. |
| Gap pass after building (`converge.md`) | Later | Extra context cost. Eval: catches a seeded daylight-saving gap within the production review budget. |
| Project constitution (`constitution.md`) | Skip | `AGENTS.md` already holds the rules; a second file adds upkeep. |
| Story-grouped specs and tasks, requirement checklist | Skip | `abk-plan`, `abk-tasks` and `abk-challenge` already cover them. |
| Presets, workflow runner, git auto-commit hooks | Skip | Chains steps and commits; ABK stays manual and leaves commits to the human. |
| Manual-only flag on every command | Skip for `abk-start` | `abk-start` is the router and is model-invocable on purpose (`scripts/check.sh` enforces it); the other 11 skills already are manual-only. |

No Spec Kit text or code is copied, so `CREDITS.md` stays as it is. If any is copied later, add `Copyright GitHub, Inc.` and the MIT notice.

Use `abk-upstream` to draft the next review. Record Adopt, Skip, or Later,
the reason, and the eval that would justify taking a change.
