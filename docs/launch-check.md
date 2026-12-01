# Launch check

> Go through this **before the first public launch** and before each big release.
> Skip any part that doesn't apply (no logins → skip part 1). Tick only what you checked yourself today.
> A tick needs proof: a test, a command, or a screenshot. "The AI says it's done" is not proof.
> Sources for each line: `docs/sources.md` (row "Launch check").

## 1. Accounts (only if users log in)
- [ ] Sign up, log in and log out work end to end, including on a phone
- [ ] Password reset works, and its link expires and works only once
- [ ] Email is verified before the account can do anything important
- [ ] Passwords are hashed (bcrypt or argon2), never stored or logged as plain text
- [ ] Login, signup and reset are rate-limited: a burst of wrong tries (for example 20 in a minute) gets blocked
- [ ] Users can delete their account and their data, inside the app

## 2. Data safety (only if there is a database)
- [ ] Each user can read and change only their own rows. Test it with two accounts:
      user B asks for user A's record by ID and is refused (Postgres: row-level security, or a check in every query)
- [ ] API keys and secrets live only on the server, never in frontend code or the browser bundle
      (check: search the built frontend files for `key`, `secret`, `token`)
- [ ] Every form and API input is validated on the server, not only in the browser
- [ ] Automatic daily backups, kept off the server. **One restore has been tested** (a backup never restored is a guess)
- [ ] Error tracking is on (Sentry, GlitchTip or similar), and errors don't show stack traces to users

## 3. Screens people actually see
- [ ] Loading state on every screen that waits for data
- [ ] Empty state: a new user with no data sees what to do next, not a blank page
- [ ] Clear error messages that say what went wrong and what to do
- [ ] Form errors next to the field, and a success or thank-you message after sending
- [ ] Custom 404 page that returns a real 404 status code
- [ ] First-run onboarding: a new user reaches the first useful result without help
- [ ] Works on a real phone: no sideways scroll, menu works, buttons big enough to tap

## 4. Public website basics (only if the site is public)
- [ ] Each page has its own title and meta description
- [ ] Open Graph image and title, so shared links show a preview
- [ ] Favicon set (including the Apple touch icon)
- [ ] `robots.txt` doesn't block the whole site · `sitemap.xml` lists the real pages
- [ ] Every meaningful image has alt text · images compressed (WebP, small files)
- [ ] Pages load fast on a phone: Core Web Vitals pass in PageSpeed Insights
- [ ] No placeholder text left ("lorem ipsum", "Your Company") · no broken links
- [ ] Phone number and email are clickable (`tel:` and `mailto:`) · a real contact address
- [ ] Analytics installed, and only after consent if it sets non-essential cookies

## 5. Legal pages
- [ ] Privacy policy: what data, why, how long, how to delete it
- [ ] Terms of service
- [ ] Cookie consent when non-essential cookies are used (analytics, ads)
- [ ] Users in India: consent and deletion rules of the DPDP Act, 2023. In the EU: GDPR

## 6. Results
| Date | Who checked | Parts done | Open items |
|---|---|---|---|
| <YYYY-MM-DD> | <name> | 1–6 | <list or "none"> |
