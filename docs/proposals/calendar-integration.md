# Proposal: calendar integration (draft, 2026-11-24)

Status: **Part B decided and built 2026-12-05** (phone calendars, read on the device, plus the phone's add-event screen; see `CLAUDE.md` §1). Part A (iCal feed) is still a proposal, not decided. Original note: **proposal, not decided.** `CLAUDE.md` lists "calendar" as out of
scope. Nothing here changes the spec until Thomas decides; if accepted, the
decision goes into `CLAUDE.md` §1, `docs/spec/features.md` and
`docs/spec/data-model.md`, with Jira items.

## 1. What problem it solves

Families already keep their appointments in Apple Calendar, Google Calendar
or Outlook. Hoomly should not become another calendar to keep up to date.
What is missing is the link in both directions:

- **Hoomly → calendar:** see tonight's dinner and your tasks next to your
  appointments, in the calendar you already open every day.
- **Calendar → Hoomly:** while planning meals, see which evenings are busy
  (football practice, late meeting), so you plan something quick that day.

So: **integrate with calendars, don't build one.** No household calendar
with its own events.

## 2. Options considered

| Option | What it is | Verdict |
| --- | --- | --- |
| A. Subscription feed (iCal) | The server publishes a private `.ics` link per user; the user subscribes in any calendar app | **Recommended, first.** No accounts, no keys, works on every self-hosted server |
| B. Phone calendars, read-only | The app reads the phone's calendars (on the device) to show busy evenings and today's events | **Recommended, second.** Data never leaves the phone; no server change |
| C. Two-way Google/Outlook sync | OAuth to Google and Microsoft, server writes events into their calendars | **Not recommended.** Google calendar scopes need app verification per host; every self-hoster would need their own Google Cloud and Azure apps; tokens to store and refresh; breaks local-first and bring-your-own-backend |
| D. Household calendar in Hoomly | A new Calendar tab with its own events | **Not recommended.** Explicitly out of scope; competes with calendars people already share |

## 3. Part A: "Add to my calendar" (iCal feed)

### What the user sees

**Settings → Calendar** (a new card, shown only when the server supports it):

- Switch **"Show Hoomly in my calendar"**. Turning it on creates the link.
- What to include: **Dinner (and other planned meals)**, **My tasks** or
  **All tasks**. Hidden options follow the household's feature toggles
  (no meal option when Meal Planning is off).
- Buttons: **"Add to Apple Calendar"** (opens `webcal://…`, iOS subscribes
  in one tap), **"Copy link"** (for Google Calendar: Other calendars → From
  URL, on the web; the Google Calendar app on Android cannot add a link),
  with short instructions per calendar app.
- **"Get a new link"** (the old link stops working) and turning the switch
  off (deletes the link).
- A note: "Anyone who has this link can see your meals and tasks. Your
  calendar app fetches it every few hours, so changes are not instant."

One link per user per household (someone in two households gets two
calendars, "Hoomly · Home" and "Hoomly · Test family").

### What appears in the calendar

| Hoomly item | Calendar event |
| --- | --- |
| Dinner on a day | All-day event "Dinner · Spaghetti bolognese" (NL "Avondeten · Spaghetti bolognese": the label is translated, the meal is shown as entered); prep-ahead note and servings in the description. Breakfast/lunch only when those slots are on |
| Task with a due day, no time | All-day event "Water the plants" |
| Task with a due time | 15-minute event at that time |
| Done task | Disappears from the feed |
| Recurring task | Only the next occurrence (Hoomly creates the next one on completion, so no `RRULE`) |

- Window: the last 7 days up to 8 weeks ahead.
- Times are **floating** (no time zone), matching how tasks are stored
  (`dueDate` = calendar day, `dueMinutes` = wall-clock time; see
  `DEVIATIONS.md`): 18:00 stays 18:00 for everyone.
- Each event has a stable `UID` (`task-42@nest-api.g3cko.be`,
  `meal-17@…`) so calendar apps update instead of duplicating.
- Calendar name and fixed words (the "Dinner" label in the description,
  "Open in Hoomly") in the user's language (rule 5). Each event links back
  with a deep link (`hoomly://tasks`, `hoomly://meals?date=…`) where the
  calendar app supports it.
- Suggested refresh: `REFRESH-INTERVAL` / `X-PUBLISHED-TTL` of 1 hour
  (Apple honours it; Google refreshes on its own schedule, often 8–24 h).

### Server design

New table `calendar_feeds` (household-scoped):

| Field | Notes |
| --- | --- |
| householdId, userId | unique together |
| tokenHash | SHA-256 of a 32-byte random token; the token itself is never stored |
| includeMeals, taskScope (none/mine/all) | |
| lastFetchedAt | for the admin count and clean-up |

Because only the hash is stored, the link is shown right after creating or
renewing it (and saved on that phone); "Get a new link" is the way back if
it is lost.

New endpoint `CalendarFeedEndpoint` (all methods start with
`HouseholdGuard.require`):

- `get(householdId)` → settings, without the token
- `enable(householdId, options)` → creates or renews, returns the URL once
- `update(householdId, options)`, `disable(householdId)`

New public web route on the API host (like `WebAppConfigRoute`):
`GET /calendar/<token>.ics`

- Looks up the hash; returns **404** for anything wrong (unknown token,
  member left the household, user disabled, household suspended, feature
  off), so the route never reveals why.
- Builds the feed with the same household filter as the normal endpoints;
  `householdId` comes from the feed row, never from the request.
- Plain-text iCalendar written by a small builder in `services/` (RFC 5545
  folding and escaping): **no new dependency**.
- `Cache-Control: private, max-age=900`, per-token rate limit, never logs
  the token (log the feed id).
- Removing a member or disabling a user deletes their feeds.

API level 17; the app shows the Settings card only on servers that report
it (rule 6). Works the same for every host: the link uses the server's own
public API address from config.

Admin portal: count of active feeds per household on the Households page
(a number only, rule 2).

### Tests

- Isolation test: the four new endpoint methods for household B fail for a
  user of household A.
- Feed tests: a token for household A never contains household B data;
  token of a removed member, disabled user or suspended household → 404;
  renewed token → old one 404; a done task disappears; DST week keeps
  18:00 at 18:00; Dutch user gets Dutch fixed words.
- iCal builder unit tests: escaping of `,;\` and newlines, line folding at
  75 octets, emoji.

### Things to check before building

- Cloudflare's bot protection must let Google's and Apple's calendar
  fetchers through to `/calendar/*` on `nest-api.g3cko.be`.
- Privacy policy: add the calendar link (data goes to the calendar
  provider the user chooses).

## 4. Part B: busy evenings from the phone's calendars

### What the user sees

- **Settings → Calendar → "Use my phone's calendars"**: asks for calendar
  permission, then a list of the phone's calendars with switches (stored on
  the phone only).
- **Meal planning:** each day card shows a small line under the date, e.g.
  "Busy evening: Football 18:30" (the first event between 17:00 and 20:00),
  so you can plan something quick. Tapping shows that evening's events.
- **Dashboard:** a compact "Today" card with your next two or three
  appointments above tonight's dinner, hidden when nothing is chosen.

### Design

- Read-only, on the device. Nothing is sent to the server, so no server
  change, no tenant concerns, works on every server.
- Needs a new dependency to read EventKit / Android CalendarContract
  (`device_calendar` is the established Flutter plugin): **needs Thomas's
  approval** (§2 of `CLAUDE.md`).
- iOS: `NSCalendarsFullAccessUsageDescription` (iOS 17+) in English and
  Dutch; Android: `READ_CALENDAR`. App Store and Play review notes and the
  data-safety form must say calendar data stays on the device.
- Event titles are personal: only the user sees them, on their own phone;
  they are never shared with the household.

## 5. Suggested order

1. Decide whether calendar integration moves into scope (and which parts).
2. Part A: server (API 17) + Settings card in the app, release with the next
   app version. Server can ship first; old apps simply don't show it.
3. Part B in a later app release, after the dependency is approved.
4. Leave C and D out unless families ask for them.

Screen designs: the "Hoomly calendar integration" canvas,
https://claude.ai/artifact/HZfGThLhvKiutKXTNyWU9m (private).

## 6. Open questions for Thomas

1. Move "calendar integration" (A, and maybe B) into scope, while a
   household calendar stays out?
2. Meals as all-day events, or timed at a household "dinner time"
   (e.g. 18:00)? All-day is simpler and needs no new setting.
3. Is `device_calendar` acceptable as a new dependency for Part B?
4. Which release: a 2.1, or wait for a larger 2.x?
