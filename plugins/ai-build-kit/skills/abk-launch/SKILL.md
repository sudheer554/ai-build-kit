---
name: abk-launch
description: Walks the launch checklist and records a test, measurement, or other proof for every tick.
disable-model-invocation: true
---

# Check launch readiness

## When to use

Run before the first launch and before a big release.

## Steps

1. Read `docs/launch-check.md`, the plan, security report, and the change
   under review. Match proof to the current revision and local changes.
2. Walk the checklist with the user. For each applicable item, record the
   test command and result, measurement, screenshot, or human confirmation.
   Use open or blocked when proof is missing. Write a reason for skips.
3. For metered features, prove spend caps and alerts per account and per
   app. Confirm AI keys stay server-only. For signup credits, require
   proof of server-side Turnstile verification before credits are granted.
4. Walk part 7 for any app that is live on the internet: email forms (same
   address once per 10 minutes, domain check, hourly IP cap, proven by a
   20-submission burst), SPF/DKIM/DMARC and bounce alerts, debug mode off,
   no default admin path, uptime and error alerts, alerts from outside
   services, and a tried maintenance switch. Record the daily worst-case
   cost of one free account.
5. Require SQL injection regression test evidence where the app queries a
   database. For search, record the request count with debounce enabled.
   Record image weight and mobile speed. For slow work, show the background
   job's visible progress and its success or error state.
6. In production, check for separate independent security, speed, and bug
   reviews. Record their proof, verify rollback and a restore if applicable,
   and give the launch owner every remaining blocker.
7. Record Ready or Hold. If ready, point to the `abk-deploy` draft for human
   approval. If on hold, name the next unfinished check and its owner.

## Done when

Every applicable tick has dated proof, the open items are listed, and the
user can make a launch decision.

## What it writes

`docs/launch-check.md`, including a results table with proof or reasons for
any skipped checks.
