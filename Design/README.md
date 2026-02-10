# Design Reference — Smart Digital Planner

**24 images organized into 4 categories**

---

## 📁 01-app-views-base/ (7 files)
Original planner page templates and app screens.

| File | Description |
|------|-------------|
| `home-planner-library.png` | Home screen with planner grid: 4 planners with cover art, names, + button |
| `home-planner-library-with-header.png` | Home screen with header: MOMENTUM logo, Search bar, Reminders icon, Settings icon |
| `home-new-planner-modal.png` | New Planner modal: Name, Sprint (Three Months), Cover selection (Import + presets) |
| `daily-view.png` | Daily page: Focus Points, Action List, Notes grid, Time Block, Today's Win |
| `weekly-view-time-blocked.png` | Weekly schedule: 7-day columns with 2-hour time blocks (05–01) |
| `monthly-view.png` | Monthly calendar: Mon–Sun grid, 5 rows |
| `yearly-view.png` | Yearly overview: 12 mini calendars (Jan–Dec) |

---

## 📁 02-app-iterations/ (13 files)
UI iterations of the app with sidebar, toolbar, and chrome.

| File | Description |
|------|-------------|
| `daily-V3.png` | V3 — 6 toolbar icons, undo/redo stacked below home, sidebar with months |
| `daily-V4.png` | V4 — Same layout, undo/redo stacked below home icon |
| `daily-V5.png` | V5 — Date header "MONDAY 01/01", 12 at top of sidebar |
| `daily-V6.png` | V6 — Same as V5 with minor spacing adjustments |
| `daily-V7.png` | V7 — Undo/redo moved inline with home icon |
| `daily-V8.png` | V8 — Undo/redo inline, cleaner sidebar spacing |
| `daily-V9-sidebar-collapsed.png` | V9 — Sidebar collapsed to 3 icons (toolbar, month tabs, weekly), top bar with home/undo/redo/reminders/search |
| `daily-V9-toolbar-open.png` | V9 — Toolbar popped up at top center (5 icons: image, pen, text, shape tool, selection) |
| `daily-V9-month-sidebar-expanded.png` | V9 — Month sidebar expanded showing 12, JAN–DEC, NOTE |
| `text-tool-options-bar.jpg` | Text Tool Options Bar — appears when T is selected: color, size, font family, B/I, alignment, preset (♡) |
| `daily-lighter-lines.png` | Variant — Lighter rule lines |
| `daily-most-important-subtitle.png` | Variant — "Most important tasks." subtitle under Focus Points |
| `weekly-focus-week-with-week-pills.png` | Focus Week view — "FOCUS WEEK 01" header, W01–W04 week selector pills |

---

## 📁 03-competitor-full-focus-planner/ (9 files)
Full Focus Planner (paper planner) — primary competitor for structured planning methodology.

| File | Description |
|------|-------------|
| `daily-spread-filled-tue-wed.png` | Filled daily spread: Daily Big 3, Other Tasks, hourly Schedule (5am–9pm), Daily Win |
| `daily-spread-filled-tue-wed-alt.png` | Same spread, alternate photo angle with more visible page numbers |
| `daily-spread-blank-no-schedule.png` | Blank daily: Daily Big 3, Appointments sidebar, Other Tasks & Notes, status legend footer |
| `daily-spread-blank-with-schedule.png` | Blank daily: Daily Big 3 + ritual checkboxes, Other Tasks & Notes, hourly Schedule, Daily Win + legend |
| `weekly-preview-filled.png` | Filled Weekly Preview: After-Action Review, wins, Professional/Personal commitments, Rejuvenation, Weekly Big 3 |
| `weekly-preview-review-blank.png` | Blank Weekly Preview/Review: habit tracker grid, Weekly Big 3 progress %, reflection prompts |
| `goal-detail-blank.png` | Goal Detail: life categories, SMARTER Goal statement, Key Motivations, Next Steps, Celebration |
| `goal-detail-with-streaktracker.png` | Goal Detail extended: adds Goal Progress bar (0–100%) and StreakTracker grid (M1–M3 × 31 days) |
| `monthly-calendar-october.png` | Monthly calendar spread: Mon–Sun with handwritten events (Dentist, Dad's Birthday, Reading Group, etc.) |

---

## 📁 04-competitor-other/ (2 files)
Other competitor / alternate design themes.

| File | Description |
|------|-------------|
| `weekly-green-orange-theme.png` | Weekly view with green sidebar pills + orange week pills, motivational quote, "September Week 01" |
| `yearly-overview-green-accent.png` | Yearly overview with green accent theme, Sep 2025–Aug 2026 academic year layout, month sidebar tabs |

---

## Key Design Decisions Tracked Across Iterations

| Element | V3–V4 | V5–V6 | V7–V8 | V9 (Current) |
|---------|-------|-------|-------|--------------|
| Toolbar | Always visible, 6 icons | Always visible, 6 icons | Always visible, 6 icons | Pop-up on demand, 5 icons |
| Toolbar position | Top center | Top center | Top center | Top center (hidden by default) |
| Undo/redo placement | Stacked below home | Stacked below home | Inline with home | Top-left, inline with home |
| Left sidebar | Always expanded (months) | Always expanded (months) | Always expanded (months) | Collapsed to 3 icons, expandable |
| Sidebar icons | N/A | N/A | N/A | Toolbar toggle, Month tabs, Weekly view |
| Month navigation | Always visible | Always visible | Always visible | Expandable panel |
| Top-right icons | Search only | Search only | Search only | Reminders + Search |
| Focus Points subtitle | None | None | None | "Most important tasks." |
