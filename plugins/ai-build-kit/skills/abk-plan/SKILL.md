---
name: abk-plan
description: Interviews the user and writes an app plan for quick or production mode.
argument-hint: quick|production
disable-model-invocation: true
---

# Plan

## When to use

Run before building an app or changing what it should do. Pass `quick` for a
demo, prototype, or take-home. Pass `production` for a client app or real user data.

## Steps

1. Read `$ARGUMENTS`. If it is missing or invalid, ask which mode to use.
   Read repo rules, the brief, and any existing PRD, plan, or code.
2. Ask only about gaps. Who uses the app? What must they be able to do?
   What counts as a win? What can wait? What limits apply to time, money, and data?
   If asked to decide the rest, record assumptions and open decisions.
3. Compare two or three workable approaches. Give the trade-offs in build
   time, risk, and upkeep. Pick one with a reason. Confirm material choices
   that the brief has left to the user.
4. Write the mode, outcome, users, scope and exclusions, chosen approach,
   main flows, data rules, assumptions, and acceptance checks. Give each
   requirement a stable ID so a task can point to it.
5. In **quick**, keep the plan lean. Pick one small end-to-end slice.
   List the exact first test and its expected failure. Require a failing
   test before behavior changes, a minimal fix, and a passing rerun.
   Choose the simplest stack choice that meets the brief. Do not plan
   proof beyond tests (no mutation, load or browser drills); list those
   under "Before production" so `abk-plan production` can pick them up.
6. In **production**, cover access, abuse, data safety, cost, slow work,
   monitoring, backups and rollback as applicable. Give every milestone a
   review. Record you-only work with owners and dependencies. Plan separate
   security, speed, and bug reviews by reviewers independent of the changes.
   Include a launch list with expected proof for each applicable item in
   `docs/launch-check.md`.
7. Show a short summary and unresolved choices. Send the user to
   `abk-challenge` in a fresh context.

## Done when

The mode and chosen approach are clear, each in-scope outcome can be tested,
and any choice that still needs the user is visible.

## What it writes

`docs/plan.md`. Update in-scope PRD lines if the repo treats `docs/prd.md` as
the scope record and the user has approved the change.
