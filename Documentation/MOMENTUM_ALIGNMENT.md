# MOMENTUM Digital Planner - Swift Implementation Alignment

**Based on**: `claude-files/MOMENTUM_MVP_UX_Flow_V1.md`
**Date**: February 10, 2026
**Status**: Architecture Update Required

---

## Critical Changes from Original PRD

### 1. **App Name Change**
- **Original**: "Smart Digital Planner" / "Aplyzia Planner"
- **MOMENTUM MVP**: "MOMENTUM"
- **Action Required**: Rebrand all files, update app name in Swift

### 2. **Multi-Planner Architecture (NEW)**
- **Original PRD**: Single planner per user
- **MOMENTUM MVP**: Planner Library with multiple planners
  - Users can create multiple planners (SAAS Planner 2024, Market Planner 2025, etc.)
  - Each planner has: Name, Sprint duration, Custom cover
  - Home screen shows planner grid with covers

**Implementation Impact**:
- Need `Planner` model (not just entries)
- SwiftData schema update for planner-entry relationships
- Home screen = Planner Library (not direct to daily view)

---

### 3. **Sprint Concept (NEW)**
- **Original PRD**: Quarterly focus
- **MOMENTUM MVP**: Configurable sprint length
  - Options: 3 months (default), 6 months, 12 months
  - Sprint = planning cycle with goals
  - Quarterly Reflection at sprint end

**Implementation Impact**:
- Add `Sprint` model with duration, start date, end date
- Goal system tied to sprint (not just quarterly)
- Sprint Reflection page (not just Weekly Review)

---

### 4. **Onboarding Flow (4 Carousels)**

| Screen | Message | Visual | Purpose |
|--------|---------|--------|---------|
| Welcome | "The Paper Planner You Love. Now Intelligent." | 📔 MOMENTUM logo | Brand introduction |
| Carousel 1 | "Write 'March 25 - Meeting.' It Just Appears on March 25." | 📅 ✨ | Date Intelligence hero feature |
| Carousel 2 | "Never Rewrite a Task Again. Unfinished? It rolls to tomorrow automatically" | ✓ → | Auto-rollover feature |
| Carousel 3 | "Write a Time. Get Reminded." | 🔔 | Smart Reminders |
| Carousel 4 | "Your Planner. Now It Thinks For You." | ✍️ 📔 | Transformation message |

**From MOMENTUM_MVP_UX_Flow_V1.md (lines 7-128)**

**Key Messaging**:
- "All the simplicity of paper. None of the limitations."
- Focus on **automatic** behavior (routing, rollover, reminders)
- Emphasize: "No flipping pages. No navigating. Just write."

---

### 5. **Auto-Rollover (NEW CRITICAL FEATURE)**

**From MOMENTUM_MVP_UX_Flow_V1.md, Carousel 2**:
> "Never Rewrite a Task Again. Unfinished? It rolls to tomorrow automatically"

**Implementation**:
- End of day: Incomplete tasks automatically move to next day
- Settings: `Auto-roll Focus Points` (ON/OFF)
- Settings: `Auto-roll Action List` (ON/OFF)
- User can configure which sections auto-roll

**Why This Matters**:
- This is prominently featured in onboarding (Carousel 2 of 4)
- Competitive advantage over paper planners (manual rewriting)
- NOT in original PRD — this is a MOMENTUM-specific innovation

---

### 6. **Routing Logic (Simplified)**

**From MOMENTUM_MVP_UX_Flow_V1.md (lines 430-437)**:

| Entry Type | Destination |
|------------|-------------|
| Date + Time | TIME BLOCK |
| Date only | ACTION LIST |
| Starred | MONTHLY VIEW |

**Simplified vs. PRD**:
- Original PRD: User selects views (daily/weekly/monthly)
- MOMENTUM MVP: Automatic routing based on entry type
- Starred items = automatic monthly view propagation

---

### 7. **UI Design V9 (Current)**

**From README.md in claude-files**:

**V9 Design** (daily-V9-sidebar-collapsed.png):
- **Sidebar**: Collapsed by default (3 icons: Toolbar toggle, Month tabs, Weekly view)
- **Top bar**: Home | Undo/Redo | Reminders | Search
- **Toolbar**: Pop-up on demand (5 icons: Image, Pen, Text, Shape, Selection)
- **Month navigation**: Expandable panel (12, JAN-DEC, NOTE)

**Key Changes from Original PRD**:
1. Sidebar starts collapsed (cleaner, more canvas space)
2. Toolbar hidden by default (appears on tap)
3. Reminders icon in top-right (quick access)
4. "12" icon at top of sidebar → yearly view

---

### 8. **Weekly Review Modal (NEW)**

**From MOMENTUM_MVP_UX_Flow_V1.md (lines 537-566)**:

Triggered by 📋 icon (appears Sunday/Monday):

```
WEEK 12 REVIEW
────────────────

┌──────┐  ┌──────┐  ┌──────┐
│Active│  │Complete│Overdue│
│ (5)  │  │ (12) │  │ (2)  │
└──────┘  └──────┘  └──────┘
   ●         ○         ○

ACTIVE TASKS
┌──────────────────────────────────┐
│ □  Complete quarterly report     │
│ □  Review team proposals         │
│ □  Email client                  │
└──────────────────────────────────┘
```

**Features**:
- 3 tabs: Active / Complete / Overdue
- Count badges
- Quick access to filter tasks
- Appears contextually (not always visible)

**NOT in Original PRD** — This is a simpler, modal-based review vs. full-page Weekly Preview/Review from Full Focus

---

### 9. **Task Options Menu (Long-press)**

**From MOMENTUM_MVP_UX_Flow_V1.md (lines 505-533)**:

Tap on a task → Options appear:
- ✓ Complete
- → Move to...
- ✕ Cancel
- ★ Star (show in monthly)
- ✎ Edit
- 🗑 Delete

**Implementation**: Long-press gesture opens context menu

---

### 10. **Goal Detail Page (Matches Full Focus)**

**From MOMENTUM_MVP_UX_Flow_V1.md (lines 570-610)**:

Layout matches Full Focus Planner:
- Life Categories (9 radio buttons)
- Goal Statement (3 lines)
- Goal Type (Achievement vs. Habit)
- Key Motivations (4 numbered lines)
- Next Steps (checkboxes)
- Celebration (2 lines)
- Goal Progress bar (0-100%)

**Difference from PRD**: No StreakTracker in MOMENTUM MVP V1 — simpler initial version

---

### 11. **Quarterly Reflection (Sprint End)**

**From MOMENTUM_MVP_UX_Flow_V1.md (lines 614-651)**:

Triggered at sprint end (e.g., "Q1 2025 COMPLETE"):
- After-Action Review (3 biggest wins)
- What Worked?
- What Didn't Work?
- What Will You Change?
- Rejuvenation (3 self-care items)
- Button: "Complete & Set New Goals"

**Competitive Advantage**: Full Focus does this in paper; MOMENTUM automates the trigger

---

## Updated Swift Architecture Requirements

### New Models Needed

```swift
// 1. Planner Model (Multi-planner support)
@Model
final class Planner {
    var id: UUID
    var name: String // "SAAS Planner 2024"
    var sprintDuration: SprintDuration // .threeMonths, .sixMonths, .twelveMonths
    var coverImageData: Data? // Custom cover art
    var startDate: Date
    var currentSprint: Sprint?
    var isActive: Bool

    @Relationship(deleteRule: .cascade) var sprints: [Sprint]?
    @Relationship(deleteRule: .cascade) var entries: [Entry]?
    @Relationship(deleteRule: .cascade) var goals: [Goal]?
}

enum SprintDuration: String, Codable {
    case threeMonths = "Three Months"
    case sixMonths = "Six Months"
    case twelveMonths = "Twelve Months"
}

// 2. Sprint Model
@Model
final class Sprint {
    var id: UUID
    var plannerID: UUID
    var number: Int // Sprint 1, 2, 3...
    var startDate: Date
    var endDate: Date
    var isActive: Bool
    var isCompleted: Bool
    var reflectionCompleted: Bool

    // Reflection data
    var afterActionReview: [String] // 3 biggest wins
    var whatWorked: String
    var whatDidntWork: String
    var whatToChange: String
    var rejuvenation: [String] // 3 self-care items

    @Relationship(deleteRule: .cascade) var goals: [Goal]?
}

// 3. AutoRolloverSettings Model
struct AutoRolloverSettings: Codable {
    var focusPointsEnabled: Bool = true
    var actionListEnabled: Bool = true
    var rolloverTime: Date = Date() // Default: end of day (8pm)
}
```

### Updated Entry Model

```swift
@Model
final class Entry {
    // ... existing properties ...

    // NEW: Planner relationship
    var plannerID: UUID?

    // NEW: Auto-rollover tracking
    var wasRolledOver: Bool = false
    var rolledOverFromDate: Date?
    var rolloverCount: Int = 0 // How many times rolled

    // NEW: Automatic routing destination
    var autoRoutedTo: AutoRouteDestination?
}

enum AutoRouteDestination: String, Codable {
    case timeBlock // Date + Time → TIME BLOCK
    case actionList // Date only → ACTION LIST
    case monthlyView // Starred → MONTHLY VIEW
}
```

---

## Key Implementation Priorities (Updated)

### Phase 0: Rebrand & Architecture (Week 1)
1. ✅ Rename app from "Aplyzia" to "MOMENTUM"
2. ✅ Create Planner model with multi-planner support
3. ✅ Create Sprint model with reflection data
4. ✅ Update Entry model with planner relationship
5. ✅ Add AutoRolloverSettings

### Phase 1: Core MVP (Weeks 2-8)
1. **Home Screen: Planner Library** (Week 2)
   - Grid view of planners with covers
   - "+" button to create new planner
   - New Planner modal (Name, Sprint, Cover)

2. **Onboarding Carousel** (Week 2)
   - 4 screens: Welcome, Date Intelligence, Auto-Rollover, Reminders, Transformation
   - Skip functionality
   - "Create Planner" CTA at end

3. **Auto-Rollover System** (Week 3)
   - End-of-day scan for incomplete tasks
   - Automatic move to next day (if settings enabled)
   - Rollover counter badge
   - Settings toggles

4. **Daily View V9** (Week 4)
   - Sidebar collapsed by default
   - Top bar: Home | Undo/Redo | 🔔 Reminders | 🔍 Search
   - Toolbar pop-up (5 icons)
   - Month sidebar expandable

5. **Routing Prompt UI** (Week 5)
   - "📅 Route to March 25?" card
   - Automatic destination: Time Block (if time), Action List (if date only)
   - "Yes" | "Keep Here" buttons

6. **Reminder System UI** (Week 5)
   - "🔔 Set a reminder?" section (appears after routing if time detected)
   - Options: 15 min, 1 hour, 1 day, Custom, No reminder
   - Smart defaults based on entry type

7. **Task Options Menu** (Week 6)
   - Long-press on task → Context menu
   - 6 options: Complete, Move to..., Cancel, Star, Edit, Delete
   - Star → automatic monthly view propagation

8. **Weekly Review Modal** (Week 6)
   - 📋 icon in top-right (appears Sun/Mon)
   - 3 tabs: Active (count) | Complete (count) | Overdue (count)
   - Task list per tab

### Phase 2: Goals & Reflection (Weeks 9-12)
1. **Goal Detail Page** (Week 9)
   - 9 life categories
   - Goal statement, type, motivations, next steps, celebration
   - Goal progress bar (0-100%)
   - Save goal → tied to current sprint

2. **Quarterly Reflection** (Week 10)
   - Triggered at sprint end
   - After-Action Review, What Worked/Didn't/Change
   - Rejuvenation (3 items)
   - "Complete & Set New Goals" → closes sprint, starts new one

3. **Settings** (Week 11)
   - General: Week start, Date format, Time format
   - Navigation: Daily view direction (horizontal/vertical)
   - Tasks: Auto-roll toggles for Focus Points and Action List
   - Reminders: Default time, Notification sound

4. **Sprint Management** (Week 12)
   - View sprint history
   - Sprint progress indicator
   - Goal completion statistics per sprint

---

## Competitive Positioning Updates

### MOMENTUM vs. Full Focus Planner

| Feature | Full Focus (Paper) | MOMENTUM (Digital) |
|---------|-------------------|-------------------|
| Multi-planner support | ❌ (buy multiple physical books) | ✅ Unlimited planners in one app |
| Sprint flexibility | ❌ (quarterly only) | ✅ 3/6/12-month sprints |
| Auto-rollover | ❌ (manual rewriting every day) | ✅ Automatic overnight |
| Date routing | ❌ (manual page navigation) | ✅ Write "March 25" → auto-routes |
| Reminders | ❌ (no notifications) | ✅ Smart reminders from handwriting |
| Sprint reflection | ✅ Manual prompts | ✅ Automatic trigger at sprint end |
| Goal tracking | ✅ Manual progress | ✅ Auto-calculated progress bar |

---

## Updated Monetization Considerations

### Free Tier Limits (Aligned with Multi-Planner)
- **Planners**: 1 planner (Pro/Pro+ = unlimited)
- **Sprint history**: Current sprint only (Pro+ = all history)
- **Goals per sprint**: 0 (Pro = 5, Pro+ = unlimited)
- **Auto-rollover**: ❌ Disabled (Pro/Pro+ = enabled)

### Pro Upgrade Triggers (NEW)
- **Create 2nd planner**: "Upgrade to Pro for unlimited planners"
- **Sprint ends**: "View your sprint history with Pro+"
- **Auto-rollover**: "Never rewrite tasks again — upgrade to Pro for auto-rollover"

---

## Critical Differences Summary

| Element | Original PRD | MOMENTUM MVP | Impact |
|---------|-------------|--------------|--------|
| **App Name** | "Aplyzia Planner" | "MOMENTUM" | Rebrand entire app |
| **Planner Model** | Single planner | Multiple planners with library | New data architecture |
| **Sprint System** | Quarterly focus | Configurable 3/6/12-month sprints | New Sprint model + reflection |
| **Auto-Rollover** | Not specified | Core feature (Carousel 2 of 4) | Critical implementation |
| **Routing Logic** | User selects views | Automatic based on entry type | Simplified UX |
| **Sidebar** | Always expanded | Collapsed by default (V9) | UI redesign |
| **Weekly Review** | Full-page Preview/Review | Modal with Active/Complete/Overdue tabs | Simpler modal approach |
| **Onboarding** | Not specified | 4-screen carousel with hero features | First-run experience |
| **Goal System** | Unlimited complexity | Sprint-tied, simpler V1 (no StreakTracker yet) | Phased approach |

---

## Next Actions

1. **Update App Name**: Rename all "Aplyzia" references to "MOMENTUM"
2. **Create Planner Model**: Multi-planner support with Sprint relationship
3. **Build Home Screen**: Planner Library with grid + create modal
4. **Implement Auto-Rollover**: End-of-day task migration system
5. **Build Onboarding**: 4-screen carousel with MOMENTUM messaging
6. **Update DailyView**: V9 design (collapsed sidebar, toolbar pop-up)
7. **Build Routing Prompt**: Automatic destination logic
8. **Build Task Options Menu**: Long-press context menu
9. **Build Weekly Review Modal**: 3-tab interface (Active/Complete/Overdue)
10. **Build Sprint Reflection**: Quarterly review with auto-trigger

---

**Generated with Claude Code** 🤖
Based on: `claude-files/MOMENTUM_MVP_UX_Flow_V1.md` + Original PRD v1.2 + Competitive Strategy + Monetization Model
