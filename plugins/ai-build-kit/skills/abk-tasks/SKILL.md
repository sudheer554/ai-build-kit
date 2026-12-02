---
name: abk-tasks
description: Turns a reviewed plan into small tasks with dependencies, exact test steps, and acceptance checks.
disable-model-invocation: true
---

# Write the tasks

## When to use

Run when the plan is reviewed and any UI choices needed for the first slice
are clear.

## Steps

1. Read the mode, scope IDs, checks, and blockers in `docs/plan.md`. Read
   `docs/prd.md`, `docs/design.md` if present, and the existing task list.
2. Keep `Now`, `Next`, `Blocked`, and `Done` in `docs/tasks.md`. Keep existing
   completed work. Give every new task an ID, type (`build`, `review`, or
   `you-only`), requirement ID, dependencies, paths, and a visible "done when".
   Put one ready task in `Now` and order `Next` by dependency.
3. For each behavior change, name the failing test to write, the command
   and expected failure, the smallest fix, and the command to rerun.
   In quick mode, keep only tasks needed for the small end-to-end slice.
   **Quick budget** (eval 2026-12-02: extra proof made quick the slowest run):
   at most 8 tasks; the test command is the only proof per task. Do **not**
   add mutation checks, browser walkthroughs, fresh-clone runs, Docker
   restart drills, or a separate reviewer. End with one short self-check
   task: full suite, app starts, one manual happy path. Put the heavier
   checks in a "Before production" list, not in tasks.
4. In production, add a review task at the end of every milestone. Make it
   depend on that milestone's build tasks. Add three separate final review
   tasks for security, speed, and bugs, each with its own independent reviewer
   and evidence. Put a launch review after all three. Record you-only tasks
   for actions such as account setup or release approval, with the exact
   action, owner, and proof the builder can safely check.
5. Check that each required outcome has a task, dependencies have IDs, and
   each task can be finished and verified on its own. Show the first task.

## Done when

A builder can pick the first ready task, run its checks, and know when to
hand it off.

## What it writes

`docs/tasks.md`. Link any existing launch list or review reports.
