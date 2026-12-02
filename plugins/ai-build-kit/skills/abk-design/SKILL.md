---
name: abk-design
description: Drafts optional screen mockups and records how the app should look and behave.
disable-model-invocation: true
---

# Design the screens

## When to use

Run after the plan review when the app needs a UI and a mockup would settle
layout or style choices.

## Steps

1. Read the plan and any existing screens or design rules. List what the user
   needs to see and do on each screen.
2. Reuse the project's UI patterns. If a visual choice is open, make small
   mockups of the key screen so the user can compare. Include a phone view.
3. Check the mockups for clear reading order, useful copy, consistent spacing,
   and readable type. Remove filler badges, generic icons with no job, and
   repeated headings. Check contrast, keyboard focus, and touch targets.
4. Walk through the main action plus loading, empty, error, and success states.
   In quick mode, cover the core flow first. In production, cover every
   in-scope screen and list accessibility and mobile acceptance checks.
5. Record the chosen direction, screens, states, and tests in one place.
   Link mockups there and hand the decision to `abk-tasks`.

## Done when

A builder can tell what to make and a reviewer can check the result.

## What it writes

`docs/design.md` and optional mockups in `docs/mockups/`.
