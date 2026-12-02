---
name: abk-start
description: Shows where an AI Build Kit project stands and which skill to use next. Use when asked for a tour or the next step in an app build.
---

# Start

## When to use

Run at the start of a project or when returning to one.

## Steps

1. Work from the app's project folder. Read its repo rules and look for
   `docs/plan.md`, `docs/design.md`, `docs/tasks.md`, `.abk/build-state.md`,
   `.abk/STOP`, `docs/security-review.md`, and `docs/launch-check.md`.
2. Give the short tour if asked. Plan → challenge → optional UI design → tasks →
   build → security review → launch check → deploy draft. Stop pauses a build.
   Eval measures the kit. Upstream reviews possible improvements.
3. Find the first open step. A missing plan needs a mode. A plan without
   a challenge review or with scope changes since that review needs a fresh
   challenge. An agreed plan can go to design if it needs mockups, or straight
   to tasks. A placeholder task list counts as empty.
4. If a build is running, paused, or blocked, show its task, last test, and next
   action. Point to explicit resume after a pause or name the blocker.
5. After build, check whether the review and launch proof cover the current
   changes. A ready launch can go to the deploy draft.
6. Give one next action. In Claude Code, use the `/ai-build-kit:` prefix for
   skill names. In Codex, point to the matching skill file.

## Done when

The user can tell where the project stands and what to do next.

## What it writes

A short reply in chat.
