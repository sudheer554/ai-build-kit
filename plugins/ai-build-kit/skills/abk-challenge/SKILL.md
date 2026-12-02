---
name: abk-challenge
description: Reviews a written plan with fresh eyes and records which gaps to fix before building.
disable-model-invocation: true
---

# Challenge the plan

## When to use

Run after planning. Use `/clear` before invoking this skill in Claude Code,
or open a fresh Codex session that reads the written plan.

## Steps

1. Read the brief, repo rules, `docs/plan.md`, and `docs/prd.md` if present.
   If there is no plan, point to `abk-plan`.
2. Check whether the plan solves the user's actual problem. Look for missing
   states, unstated assumptions, needless work, and checks that cannot prove
   the outcome. Ask what happens on failure, retry, or two requests at once
   where it matters. In production, also check safety, support, and rollback.
3. Sort gaps by consequence. For each material gap, give a small user story,
   what could go wrong, and a proposed change or test.
4. Discuss choices that change the product, cost, or risk with the user.
   Update agreed changes. Keep the PRD aligned when it records repo scope.
   Label unresolved points with an owner and say which ones block building.
5. Record the date, reviewed scope, fixes, and blockers under
   `## Challenge review`. Point to `abk-design` for optional mockups or
   `abk-tasks` to break down the work.

## Done when

The plan records the review and the user can see which gaps are resolved
and which block the next step.

## What it writes

The challenge review and agreed changes in `docs/plan.md`. Update affected
`docs/prd.md` scope lines when the user agrees to a scope change.
