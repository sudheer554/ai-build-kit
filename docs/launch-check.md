# Launch check

> Go through this **before the first public launch** and before each big release.
> Skip any part that doesn't apply (no logins → skip part 1). Tick only what you checked yourself today.
> A tick needs proof: a test, a command, or a screenshot. "The AI says it's done" is not proof.
> Sources: the launch check rows in [sources.md](sources.md) and the public
> workflow ideas in [CREDITS.md](../CREDITS.md).

## 1. Accounts (only if users log in)
- [ ] Sign up, log in and log out work end to end, including on a phone
- [ ] Password reset works, and its link expires and works only once
- [ ] Email is verified before the account can do anything important
- [ ] Passwords are hashed (bcrypt or argon2), never stored or logged as plain text
- [ ] Login, signup and reset are rate-limited: a burst of wrong tries (for example 20 in a minute) gets blocked
- [ ] Users can delete their account and their data, inside the app
- [ ] If signup grants credits, the server verifies Turnstile before granting
      them. A denied or unavailable verification grants no credits

## 2. Data safety (only if there is a database)
- [ ] Each user can read and change only their own rows. Test it with two accounts:
      user B asks for user A's record by ID and is refused (Postgres: row-level security, or a check in every query)
- [ ] API keys and secrets live only on the server, never in frontend code or the browser bundle
      (check: search the built frontend files for `key`, `secret`, `token`)
- [ ] Every form and API input is validated on the server, not only in the browser
- [ ] SQL injection regression tests show that query-like input is treated as
      data. Record the test result and check that rows and access stay unchanged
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
- [ ] Search sends one request after a short pause in typing. Record the request count
- [ ] Record image weight and phone load time against the agreed budgets

## 5. Legal pages
- [ ] Privacy policy: what data, why, how long, how to delete it
- [ ] Terms of service
- [ ] Cookie consent when non-essential cookies are used (analytics, ads)
- [ ] Users in India: consent and deletion rules of the DPDP Act, 2023. In the EU: GDPR

## 6. Spend and slow work (where applicable)
- [ ] Prove spend caps and alerts per account and per app for metered features
- [ ] AI keys stay on the server. Verify client bundles and responses have no key values
- [ ] Slow work runs in background jobs. Verify the user can see job status,
      including success and failure
- [ ] Write down the most one free account can cost you per day (AI calls, emails, SMS), and prove the limit
      stops it there

## 7. Forms that send email, and staying up (added v1.1)
- [ ] Any form that sends an email (signup, contact, waitlist, reset): the same address gets at most one email
      per 10 minutes, the email's domain is checked to exist (MX record) first, and one IP has an hourly cap.
      Proof: submit the same address 20 times in a minute and count the emails actually sent
- [ ] Email deliverability: SPF, DKIM and DMARC pass for the sending domain, and a bounce or complaint spike
      sends you an alert (a bot can burn your sender reputation before you notice)
- [ ] Debug mode is off in production: a forced error shows a plain error page, no stack trace, settings or paths
- [ ] The admin area is not at a default path (`/admin`, `/wp-admin`) and needs its own login with 2FA
- [ ] Uptime monitor pings the live site every few minutes and alerts you; error logs are kept and you get an
      alert on a spike
- [ ] Outside services (payments, email provider, AI API) alert you when they fail, hit a quota, or return
      errors, so a silent failure doesn't look like "no customers"
- [ ] Maintenance mode: one switch shows a friendly "back soon" page while you fix or migrate, and you have
      tried it once

## 8. Results
| Date | Who checked | Parts done | Open items |
|---|---|---|---|
| <YYYY-MM-DD> | <name> | 1–7 | <list or "none"> |

| Check | Status | Proof or reason for skip |
|---|---|---|
| <check> | <pass, open, blocked, or skipped> | <test result, measurement, or link> |
