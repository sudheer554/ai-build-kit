# AI Build Kit

> Plan, build, review, and launch an app with an AI coding agent, in **Claude Code** or **Codex**.

The kit is twelve skills that run only when you call them, plus a project template that keeps the agent safe
and cheap to run. It has two modes. **Quick** is for a demo by tonight. **Production** is for an app that holds
real users' data. Both modes were measured on the same app brief against two popular kits ([results](#results)).

- **Two modes, one workflow.** Same steps. Production mode adds reviews, security checks, and launch proof.
- **Builds can stop and resume.** Every handoff saves the task, branch, last test, and next step in `.abk/`.
  When a usage limit stopped a test run, `abk-build resume` picked it up with no repeated work.
- **Safety is code, not a prompt.** Hooks block secret reads, `rm -rf`, force pushes, and dropped tables,
  and 134 hook tests prove it.
- **Measured, not claimed.** A fixed brief, a judging checklist the planner never sees, and a scores table
  with every run kept, including the one we threw out as unfair.

Version 1.1.0 · MIT · [Changelog](CHANGELOG.md) · [Credits](CREDITS.md)

## Contents

- [Install](#install)
- [How it works](#how-it-works)
- [Quick or production?](#quick-or-production)
- [The twelve skills](#the-twelve-skills)
- [Results](#results)
- [The project template](#the-project-template)
- [Folders](#folders)
- [Keeping it current](#keeping-it-current)
- [Credits](#credits)

## Install

**Claude Code, as a plugin** (Claude Code 2.1.275 or later). Run this in a Claude Code session:

```text
/plugin install ai-build-kit --marketplace sudheer554/ai-build-kit
```

Then run `/ai-build-kit:abk-start` for a tour and the next step.

**Claude Code, from a clone** (to try or change the skills):

```sh
git clone https://github.com/sudheer554/ai-build-kit.git
cd ai-build-kit
claude --plugin-dir ./plugins/ai-build-kit
```

**Codex.** The skills are plain Markdown. Ask Codex to read the matching
[skill file](plugins/ai-build-kit/skills) and follow its steps, for example:
*"Read plugins/ai-build-kit/skills/abk-build/SKILL.md and build task Q3."*

**As a template for a new project.** Click **Use this template** on GitHub, then follow
[Set up a new project](#set-up-a-new-project).

## How it works

```mermaid
flowchart LR
  S["abk-start<br/>where am I?"] --> P["abk-plan<br/>quick or production"]
  P --> C["abk-challenge<br/>fresh-eyes review"]
  C -->|needs screens| D["abk-design<br/>mockups"]
  D --> T
  C --> T["abk-tasks<br/>small tested tasks"]
  T --> B["abk-build<br/>test first"]
  B --> X["abk-secure<br/>attack it"]
  X --> L["abk-launch<br/>proof per tick"]
  L --> Y["abk-deploy<br/>draft only"]
  B -. "abk-stop" .-> H[(".abk/build-state.md")]
  H -. "abk-build resume" .-> B
```

1. **Plan.** `abk-plan` interviews you and writes `docs/plan.md` for the mode you pick.
2. **Challenge.** `abk-challenge` reads the plan with fresh eyes and lists the gaps to fix before any code.
3. **Design** (optional). `abk-design` drafts screen mockups when the app has a UI that matters.
4. **Tasks.** `abk-tasks` splits the plan into small tasks. Each has its dependencies, exact test steps,
   and a "done when" check.
5. **Build.** `abk-build` works one task at a time. It writes a failing test first, then the code. It saves
   a handoff after every task, so `abk-stop` can pause it safely and `abk-build resume` can continue it.
6. **Secure.** `abk-secure` attacks the app with fake accounts and data. It records each finding's
   severity, the test that proves it, and the fix you chose.
7. **Launch.** `abk-launch` walks the [launch checklist](docs/launch-check.md). A tick needs proof:
   a test, a measurement, or other evidence.
8. **Deploy.** `abk-deploy` drafts the steps from GitHub to Docker, Coolify, and Cloudflare. You run
   every outward step yourself. See the [deployment draft](deploy/README.md).

Claude Code and Codex share the same files (`docs/plan.md`, `docs/tasks.md`, `.abk/build-state.md`),
so one agent can plan and the other can build.

## Quick or production?

| | **quick** | **production** |
|---|---|---|
| Use it for | Demos, prototypes, take-home tasks | Client apps, anything with real user data |
| Plan | Lean. Simplest stack, one small end-to-end slice | Access, abuse, data safety, cost, slow work, monitoring, backups, rollback |
| Tasks | At most 8. The test command is the only proof | Milestones, with a review task closing each one |
| Reviews | One self-check at the end: full suite, app starts, one happy path | Separate security, speed, and bug reviews by independent reviewers |
| Left for later | A "Before production" list: browser walkthrough, load test, mutation tests | Nothing. The launch list needs proof for every item |
| Human-only tasks | Go-live steps only | Listed with owners and dependencies |
| Measured on the test app | 17 min build, 38 tests passing | 27 min build, 51 tests passing (12 in a real browser) |

Start in quick mode, then run `abk-plan production` on the same project. It picks up the
"Before production" list, so nothing you skipped is forgotten.

## The twelve skills

In Claude Code, call each skill as `/ai-build-kit:<name>`, for example `/ai-build-kit:abk-plan quick`.

| Skill | What it does |
|---|---|
| `abk-start` | Shows where the project stands and the one next step |
| `abk-plan` | Interviews you and writes the plan for quick or production mode |
| `abk-challenge` | Reviews the plan with fresh eyes and records which gaps to fix |
| `abk-design` | Drafts optional screen mockups and how the app should look and behave |
| `abk-tasks` | Turns the plan into small tasks with dependencies, test steps, and checks |
| `abk-build` | Builds a task or milestone test-first, with a handoff you can resume |
| `abk-stop` | Asks a running build to pause at a safe point and explains how to resume |
| `abk-secure` | Tests the app's defenses and records severity, evidence, and fixes |
| `abk-launch` | Walks the launch checklist and records proof for every tick |
| `abk-deploy` | Drafts human-approved steps for GitHub, Docker, Coolify, and Cloudflare |
| `abk-eval` | Reruns the golden job and compares the results with the baselines |
| `abk-upstream` | Drafts a review of changes in the kits this one learned from: adopt, skip, or later |

## Results

One test app, a class-booking site (20 seats per class, no double booking of the last seat, the visitor's
time zone, confirmation emails, a password-protected admin page), was planned with Claude Opus and built with Codex.
The two other kits ran the same brief on 2026-12-01; this kit ran on 2026-12-02.

| | [lwh-ai-coding-skills](https://github.com/hassancs91/lwh-ai-coding-skills) | [Superpowers](https://github.com/obra/superpowers) | **abk quick** | **abk production** |
|---|---|---|---|---|
| Planning time · cost | 12 min · $3.74 | 7.5 min · $2.61 | **5.7 min · $2.20** | 15 min · $3.86 |
| Tasks planned | 31 | 11 | **8** | 47 (11 of them reviews) |
| Build scope | Milestones 0–1 | Tasks 1–5 and 8 | Whole quick slice | Milestones 0–1 |
| Build time | 21 min | 5.5 min | **17 min** | 27 min |
| Tests passing (rerun by a second agent) | 101 | 39 | 38 | 51 + 9 review tests |
| App code | ~2,860 lines | ~985 lines | **~729 lines** | ~812 lines |

What this shows, and what it does not:

- ✅ Both modes built working apps with about a quarter of the code of the most thorough kit.
- ✅ Production mode covered the parts real apps need (migrations, backups before migrations, logs with
  personal data masked, browser tests, no public ports) and closed both milestones with independent reviews.
- ✅ The first quick mode was the *slowest* run (82 min), because it did production-level checks on every task.
  The eval found it, the fix moved those checks to a "Before production" list, and the rerun took 17 min.
- ⚠️ One app, one run per kit, and the build scopes differed. Treat these as a baseline, not a ranking.
  The [full scores](evals/golden-jobs/class-booking/scores.md) have every number, caveat, and thrown-out run.

The test uses three files: the [brief](evals/golden-jobs/class-booking/BRIEF.md) every kit gets, the
[judging checklist](evals/golden-jobs/class-booking/CHECKS.md) the planner never sees, and the
[scores](evals/golden-jobs/class-booking/scores.md). `abk-eval` reruns it with the same fairness rules.

## The project template

The kit sits on a project template that keeps the always-on context small and the agent safe.
**There is no application code**, only the setup, plus an optional Python/FastAPI starter pack.

### Set up a new project

1. Click **Use this template** on GitHub (or clone it), then open the folder.
2. Optional, pick a stack: `scripts/apply-pack.sh python-fastapi`
3. Fill in the top of `AGENTS.md` (project name and one-line purpose), then `docs/prd.md`
   (problem, who pays, in scope, out of scope) and the first task in `docs/tasks.md`.
4. `cp .env.example .env` and fill in real values.
5. `uvx pre-commit install` (secret scan on every commit).
6. Run `scripts/check.sh`. Every line should be ✅.
7. Start `claude` and ask: *"What are this project's rules, and where do skills live?"*
   A correct answer means Claude read `CLAUDE.md`.

Needs: `git`, `jq` (the hooks parse JSON with it), [gitleaks](https://github.com/gitleaks/gitleaks) for the
full check, and for the Python pack, [uv](https://docs.astral.sh/uv/).

### What the agent loads, and when

| Loaded | Files | Token cost |
|---|---|---|
| **Every session** | `CLAUDE.md` → `AGENTS.md` (shared rules for every AI tool) + `docs/stack.md` | Paid on every message, so kept under 100 lines |
| **When a matching file is touched** | `.claude/rules/*.md` (e.g. Python rules for `*.py`) | Only while relevant |
| **When the task matches** | `.claude/skills/*/SKILL.md` (only one-line descriptions are always visible) | Only when used |
| **When you call it** | AI Build Kit skills, and `/review`, `/test`, `/explain` | Only when called |
| **In a separate context** | `.claude/agents/`: code-reviewer, debugger, test-writer | Kept out of your main chat |
| **Never (runs as code)** | `.claude/hooks/` | Zero tokens |
| **When read** | `docs/` (prd, tasks, architecture, conventions, decisions, launch-check) | Each kept to about one page |

### Safety layers

| Layer | Stops | Where |
|---|---|---|
| Permissions | Reading or editing `.env`, `rm -rf`, force push, `reset --hard`; asks before `git push` or edits to hooks and settings | `.claude/settings.json` |
| Hooks | The same, written any other way (`cd x && rm -fr y`, `cat .env.local`, `printenv`, `DROP TABLE`), plugin installs from a shell, and the test-writer editing app code | `.claude/hooks/` |
| Git | Secrets in any commit, yours or the agent's | `.pre-commit-config.yaml` (gitleaks) |
| CI | Broken setup, invalid settings, leaked secrets, a broken pack | `.github/workflows/check.yml` |

Don't start Claude with `--dangerously-skip-permissions` here. For fewer prompts, use auto mode (Shift+Tab).

## Folders

<!-- folders:start -->
```text
ai-build-kit/
├── plugins/         the twelve abk-* skills (Claude Code plugin, plain Markdown for Codex)
├── .claude-plugin/  marketplace file, so the plugin installs from this repo
├── evals/           the test app: brief, judging checklist and all scores
├── docs/            prd, tasks, stack, architecture, conventions, decisions, launch-check, sources
├── deploy/          Dockerfile, compose file (127.0.0.1 only) and the deployment draft
├── packs/           optional stack pack: Python, FastAPI, pytest, Ruff
├── scripts/         check.sh, test-hooks.sh, apply-pack.sh, make_icon.py
├── .claude/         settings, hooks, skills, agents, commands
├── .github/         the checks that run on every push
├── src/             your code
├── tests/           your tests
├── CLAUDE.md        loads AGENTS.md: the rules every AI tool reads
└── AGENTS.md        the rules and a map, kept short on purpose
```
<!-- folders:end -->

## Keeping it current

AI coding tools change every month, so the kit has two checks built in.

- **`abk-upstream`** drafts a review of the kits this one learned from. Each change gets Adopt, Skip, or Later,
  a reason, and the eval that would justify taking it. Pinned versions are in [UPSTREAM.md](UPSTREAM.md).
- **`abk-eval`** reruns the golden job. Run it before and after changing a skill, and keep the change only
  if the scores hold. That is how the quick-mode fix above was found and checked.

For the template: re-read the sources in [`docs/sources.md`](docs/sources.md) once a month, update rules that
changed, add a line to [`CHANGELOG.md`](CHANGELOG.md) saying what changed and why, and run `scripts/check.sh`.
When the agent repeats a mistake, add a line to `AGENTS.md`. When you repeat a multi-step task, make it a skill.
When a rule must never break, make it a hook.

## Credits

The workflow learned from [lwh-ai-coding-skills](https://github.com/hassancs91/lwh-ai-coding-skills) by
Hasan Aboul Hasan (guided plan, challenge, mockups, milestone reviews, safe stop),
[Superpowers](https://github.com/obra/superpowers) by Jesse Vincent (comparing approaches, strict test-first
steps, fresh reviewers), and [GitHub Spec Kit](https://github.com/github/spec-kit) (spec → plan → tasks).
The template's base structure comes from Euron's Super30 *Claude Code Masterclass for Developers*
(Sudhanshu Kumar), and its hook patterns from Hasan's
[Claude Code Guide](https://learnwithhasan.com/claude-code-guide/). Rules are checked against Anthropic's
official documentation. Details and licence notices are in [CREDITS.md](CREDITS.md).

MIT licensed. Built and maintained by Sudheer.
