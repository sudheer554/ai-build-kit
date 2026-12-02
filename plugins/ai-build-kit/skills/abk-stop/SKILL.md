---
name: abk-stop
description: Requests a safe pause of an AI Build Kit run and explains how to resume it.
disable-model-invocation: true
---

# Stop the build

## When to use

Run to pause a build. Use a second session in the same checkout if the build
session is busy. In Codex, ask it to read this file.

## Steps

1. Read `.abk/build-state.md`. If there is no unfinished run, report that
   and leave the files alone.
2. Write a single line, `requested`, to `.abk/STOP`. Leave the active
   builder in charge of its state file.
3. Tell the user the pause is requested. The builder saves task, branch,
   last test, and next action at the next safe point. If the state says
   paused, share that handoff. If it still says running, report the pause
   as pending.
4. For a resume, use `abk-build resume` in the same checkout after the prior
   builder has stopped. The build skill clears the request and checks the
   saved evidence before doing more work.

## Done when

The request is visible in the same checkout and the user knows whether
the builder has reached a safe pause.

## What it writes

`.abk/STOP` for an unfinished run.
