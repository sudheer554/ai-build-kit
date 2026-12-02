---
name: abk-eval
description: Drafts a repeatable run of the kit's golden jobs and compares measured results with the baselines.
disable-model-invocation: true
---

# Draft an eval

## When to use

Run after a kit change or before claiming that a mode is faster or safer.

## Steps

1. This is a **draft** procedure. Read `evals/golden-jobs/` and
   `UPSTREAM.md`. Pick a brief and its score table. Keep the recorded
   baseline versions and test scope.
2. Draft fresh isolated runs for each mode with the same starting files,
   brief, stage scope, model, effort, and allowances. Record tool versions
   and settings that must differ. Declare the acceptance checks and how
   to count cost, time, tests, and failures before running either mode.
   Fairness rules learned on 2026-12-02:
   - Give the planner only `BRIEF.md`, never `CHECKS.md` or any scoring list.
     A brief that names the checks inflates the score.
   - Run each mode in its own folder with **no sibling runs nearby**
     (archive old runs as a zip elsewhere). Tell the builder to stay in its
     folder, then grep its log for reads outside the folder before trusting it.
   - Snapshot each plan in git before building, so a failed build restarts
     from a fresh clone of the same plan.
   - Name the build scope with the task IDs of *this* plan, not an old one.
   - Run modes one after another so timings don't compete for the machine.
3. Include a stop and resume check in Claude Code and Codex. Pause after
   a completed task and again during an unfinished task. On resume, verify
   the saved branch, last test, and next action. Confirm complete work is
   skipped and partial work continues once.
4. In this draft, list the commands and required resources for a human-run
   eval. Compare any supplied run evidence with the matching historical
   rows. Call out scope or environment differences. A test count alone
   cannot prove that one run covered the same behavior as another.
5. With measured results, record the data and evidence in the proper
   mode column. Leave unmeasured cells blank. State regressions and any
   trade-offs, with evidence for each.

## Done when

The run can be repeated, the comparison is fair or its limits are named,
and each filled result has proof.

## What it writes

A run draft in chat and, when there is measured evidence, the golden job's
`scores.md`.
