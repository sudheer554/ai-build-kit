# Golden job: class booking — scoring checklist

**Do not give this file to the planner.** The planner gets only [BRIEF.md](BRIEF.md), the exact brief used on
2026-12-01 (recovered from that day's session log on 2026-12-02). This file lists what a good plan and build
should cover, so a judge can score any kit against the same checks. It was written after the baseline runs, so
it was never shown to lwh or Superpowers either.

Build a small page for an instructor who offers live classes to people in
different time zones. A visitor can find a class and reserve a seat. An
instructor can sign in, manage sessions, and see who booked.

Use FastAPI, SQLite, and Docker. Keep the app small enough to run on one
server. Make the rest of the technical choices in the plan and explain them
in plain English.

## What it should do

- Show upcoming classes, available seats, and the date and time in the
  visitor's selected time zone. Let them switch zones. Save the session
  instant in UTC and use named time zones that handle daylight saving.
- Let a visitor enter a name and email, book a seat, and see a clear
  confirmation. Plan confirmation email and note any human setup it needs.
- Prevent duplicate bookings after a double click or retry. When two people
  try for the last seat at once, allow only one booking. Show a helpful
  message if a class is full.
- Give the instructor a protected admin area for creating and updating
  sessions and seeing bookings. Plan login, logout, and account recovery.
- Keep booking details private. Validate forms on the server, protect
  browser forms against forged requests, and keep secrets on the server.
- Keep the booking flow usable on a 375 px screen and by keyboard. Show
  empty, loading where needed, and error states in plain language.
- Keep SQLite data across container restarts. Document how to run locally,
  run tests, and back up and restore the data.

## Checks

1. Display one session in two zones that show different dates. Check a
   daylight-saving boundary where the chosen zone observes it.
2. Book a seat, retry the same submission, and verify only one seat was
   used. Run the concurrent last-seat check.
3. Verify a visitor cannot read the admin booking list. Check that a forged
   form submission is rejected.
4. Check the health endpoint and admin login. Verify the core booking flow
   on a phone-sized screen when that flow is in the build scope.

## How to run this eval

This brief was reconstructed from the AI Build Kit plan and the recorded
December 1 comparison. The historical build covered only the first group
of each plan. Keep that boundary when comparing with those results and
write down any scope differences. Record results in [scores.md](scores.md).
