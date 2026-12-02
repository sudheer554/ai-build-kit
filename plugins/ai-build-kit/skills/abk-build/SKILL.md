---
name: abk-build
description: Builds an approved task or milestone in Claude Code or Codex with test-first steps and a resumable handoff.
argument-hint: task ID, milestone, or resume
disable-model-invocation: true
---

# Build

## When to use

Run when `docs/tasks.md` has ready work, or resume after a pause. In Codex, ask
it to read this file and give it the task ID, milestone, or word `resume`.

## Steps

1. Read repo rules, the plan, `docs/tasks.md`, `.abk/build-state.md`, and
   `.abk/STOP` if present. Check `git status --short --branch`. Use one active
   builder per checkout. If state says another session is running, confirm it
   has stopped before taking over. If the saved branch differs, ask which
   checkout to use. Never push or change settings or hooks.
2. Read `$ARGUMENTS` in Claude Code or the requested scope in Codex.
   With no scope on a new run, use `Now`. For an explicit resume, keep
   the recorded scope. If `.abk/STOP`
   says `requested`, pause unless the user explicitly asked to resume.
   Clear the request by writing `resumed` after branch and ownership checks.
3. On every handoff, write these fields to `.abk/build-state.md`: **Task**
   (ID), **Branch**, **Last test** (command, outcome, or "not run"), and
   **Next action** (one concrete step). Also save scope, status
   (running, paused, blocked, or finished), and any unfinished files.
   Save before task work starts, before passing control, after every task,
   and before returning from a pause or blocker. Keep the state and stop
   files local.
4. On resume, reconcile the saved task with Done, the working diff, and test
   evidence. Skip completed tasks. If work was left half done, verify what
   actually landed and continue at the first unfinished step. Rerun the
   acceptance check if the prior result is missing or the files changed.
   When evidence supports completion, update the task list before dispatching
   anything else. Preserve all existing edits.
5. Pick one ready task within scope. For a build task, use one worker at a
   time if the tool and repo rules allow it. Otherwise do the task in the
   current Claude Code or Codex session. Give a worker only the task,
   relevant files, and checks. Follow repo approval rules and keep you-only
   actions with their human owner. Leave dependent work blocked until those
   actions have proof.
6. For a behavior change, write the test, run it and verify the expected
   failure, make the smallest fix, then rerun it and the relevant suite.
   Save the command and result. **In quick mode** (the plan says so), stop
   there: no mutation checks, browser walkthroughs, fresh clones or extra
   evidence, even if a task asks; note any skipped proof under "Before
   production". In production, if the task is a review, use a fresh
   reviewer who did not implement that work. Use a separate session if
   there is no reviewer tool. Save findings and test evidence. Keep failed
   review tasks open until verified.
7. Check `.abk/STOP` before dispatch, after each test returns, and at every
   handoff. A worker checks it too. On `requested`, stop at a safe point,
   record what remains, and mark the build paused. Never start another
   task on that request. Send no work to a new session before saving state.
8. Move a task to Done only with its acceptance evidence. Continue within
   scope until it is done, paused, or blocked. Report the next action, and
   suggest a commit for the human if repo rules call for it.

## Done when

The agreed work passes its checks or the saved handoff lets the next session
resume from one clear action without repeating completed work.

## What it writes

Task files and tests, status in `docs/tasks.md`, review evidence where the
task calls for it, and the local files `.abk/build-state.md` and, on explicit
resume after a stop, `.abk/STOP`. Keep both out of commits.
