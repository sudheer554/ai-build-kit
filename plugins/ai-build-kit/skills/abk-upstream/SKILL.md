---
name: abk-upstream
description: Drafts a weekly review of upstream changes with adopt, skip, or later decisions.
disable-model-invocation: true
---

# Draft an upstream review

## When to use

Run during the weekly review or when a new upstream change is worth comparing.

## Steps

1. This is a **draft** procedure. Read `UPSTREAM.md` and the relevant
   `evals/golden-jobs/` score tables. Read supplied local reference copies
   as read-only. Record a missing source as unchecked.
2. For lwh, Superpowers, and GitHub Spec Kit, compare the last checked
   commit with the supplied revision. Record licence, change, and source.
   Where the current revision is unknown, list the lookup for the human.
3. Check which need the change meets and which existing kit step already
   covers it. Suggest Adopt, Skip, or Later with a reason, expected benefit,
   and the eval check that would show a win or catch a regression.
4. Show the decisions to the human. For an approved adoption, preserve
   required notices and plan the smallest change with a changelog entry.
   Require eval evidence against the current comparable scores before
   recommending release. Leave install, fetch, and push to the human.

## Done when

Each source has a traceable draft decision or a named missing check, and
every proposed adoption has a test and a human decision.

## What it writes

Draft decisions in chat. After the human confirms the review, record the
checked revision and decision in `UPSTREAM.md`. An approved change gets a
`CHANGELOG.md` entry when it lands.
