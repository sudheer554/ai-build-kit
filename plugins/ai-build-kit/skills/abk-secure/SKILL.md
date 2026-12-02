---
name: abk-secure
description: Checks an app's defenses and records severity, local test evidence, and chosen fixes.
disable-model-invocation: true
---

# Review security

## When to use

Run after building and before launch, or after a change to access, data,
payments, or AI use.

## Steps

1. Read the plan, changes, and `docs/launch-check.md`. Set the review scope.
   Use source review and defensive tests in an isolated local environment
   with fake accounts and data. In production mode, use a fresh reviewer
   who did not implement the changed code.
2. Check access, data ownership, validation, dependency and secret scans,
   rate limits, and safe error messages. Test that access fails for the
   wrong role or owner. Review database calls for parameter binding and
   capture SQL injection regression test evidence that query-like input is
   treated as data and leaves rows and access unchanged.
3. For AI or metered features, check spend caps and alerts per account
   and per app. Show that the cap blocks further paid work. Check that
   AI keys stay server-only and never reach client bundles or responses.
4. For signups with credits, prove server-side Turnstile verification runs
   before granting them. Test denied and unavailable verification too.
5. Where relevant, record request counts showing search is debounced,
   image weight and mobile load results, and evidence that slow jobs run in
   the background with visible queued, running, success, and failure states.
6. Record each finding with high, medium, or low severity, what is at risk,
   file and test evidence, and one proposed fix. List unchecked or
   inapplicable items with a reason. Ask which fixes to take.
7. Add a regression test for each chosen behavior fix, then rerun the checks.
   Update the report and hand open risks to `abk-launch`.

## Done when

The report ties each finding to evidence, lists remaining risks, and
records the result of checks for the chosen fixes.

## What it writes

`docs/security-review.md`, with the reviewed revision and local changes,
plus tests and code for chosen fixes.
