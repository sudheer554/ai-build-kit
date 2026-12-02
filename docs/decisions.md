# Decisions

One entry per choice a future reader (or Claude) would otherwise question. Newest first.
Format: date · decision · why · what we gave up.

## 2026-12-02 · Package two workflows in one plugin

The recorded class booking runs showed a trade-off between build time and
review coverage. The kit uses lwh and Superpowers as references, keeps
`docs/tasks.md` as the shared task list, and saves local handoff state in
`.abk/`. This keeps the same workflow usable in Claude Code and Codex
without installing upstream plugins or changing the safety hooks.

<!--
## 2026-01-01 · Use PostgreSQL, not SQLite
Why: several app instances write at once.
Gave up: zero-setup local runs.
-->
