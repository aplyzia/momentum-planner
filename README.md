# MOMENTUM Digital Planner

**"The Paper Planner You Love. Now Intelligent."**

A native iOS/iPadOS smart digital planner built with SwiftUI, featuring intelligent handwriting recognition, automatic date/time detection, multi-view synchronization, and smart reminders.

---

## 📁 Project Structure

```
Aplyzia Planner/
├── Documentation/           # All project documentation
│   ├── MOMENTUM_MVP_UX_Flow_V1.md      # Complete UX flow specification
│   ├── MOMENTUM_ALIGNMENT.md           # Alignment between PRD and MVP design
│   ├── IMPLEMENTATION_STATUS.md        # Current implementation progress
│   ├── STRATEGY.md                     # Competitive strategy & positioning
│   ├── Brand_Guidelines.md             # Brand identity & design guidelines
│   └── README.md                       # Technical implementation guide
│
├── Design/                  # Design mockups and visual references
│   ├── README.md                       # Design file catalog
│   ├── daily-V9-*.png                  # Latest daily view designs (V9)
│   ├── weekly-*.png                    # Weekly view mockups
│   ├── monthly-view.png                # Monthly calendar design
│   ├── yearly-view.png                 # Yearly overview design
│   ├── goal-detail-*.png               # Goal setting pages
│   ├── home-*.png                      # Planner library home screen
│   └── [30+ design mockups]
│
└── Swift/                   # Swift implementation (iOS/iPadOS)
    ├── AplyziaPlanner.xcodeproj        # Xcode project
    └── AplyziaPlanner/
        ├── App/                         # Main app entry point
        ├── Models/                      # SwiftData models
        ├── Recognition/                 # Date/Time/Handwriting engines
        ├── Services/                    # Notification, Routing, Subscription
        └── Views/                       # SwiftUI views
```

---

## 🚀 Quick Start

### Documentation
Start here to understand the product vision and strategy:

1. **[MOMENTUM_MVP_UX_Flow_V1.md](Documentation/MOMENTUM_MVP_UX_Flow_V1.md)** - Complete user flow specification
2. **[MOMENTUM_ALIGNMENT.md](Documentation/MOMENTUM_ALIGNMENT.md)** - Key differences from original PRD
3. **[IMPLEMENTATION_STATUS.md](Documentation/IMPLEMENTATION_STATUS.md)** - Current progress and priorities
4. **[STRATEGY.md](Documentation/STRATEGY.md)** - Competitive positioning vs. GoodNotes, Notability, Full Focus

### Design
Visual mockups of all screens and UI iterations:
- **V9 Design** (current): Collapsed sidebar, toolbar pop-up, cleaner interface
- See [Design/README.md](Design/README.md) for complete catalog

### Swift Code
Navigate to `Swift/AplyziaPlanner/` to explore the implementation:
- ✅ **Models**: Entry, Reminder, TextBox, Goal, RoutingRecord, SubscriptionTier
- ✅ **Recognition Engines**: Date (20+ formats), Time (12/24-hour), Handwriting (Vision Framework)
- ✅ **Services**: Notifications (95%+ delivery), Routing (<1s sync), Subscriptions (StoreKit 2)
- ✅ **Views**: DailyView (three-column layout complete)

---

## 🎯 Product Overview

### Core Features (MVP)

| Feature | Description | Status |
|---------|-------------|--------|
| **Multi-Planner Support** | Create unlimited planners (SAAS Planner, Market Planner, etc.) | ⏳ Pending |
| **Date Intelligence** | Write "March 25" → auto-routes to that date | ✅ Complete (engine) |
| **Smart Reminders** | Write "2pm" → get reminder prompt | ✅ Complete (engine) |
| **Auto-Rollover** | Incomplete tasks roll to tomorrow automatically | ⏳ Pending |
| **Sprint System** | 3/6/12-month planning cycles with reflection | ⏳ Pending |
| **Cross-View Sync** | Write once, appears in daily/weekly/monthly | ✅ Complete (service) |
| **Handwriting Recognition** | Vision Framework with 95%+ accuracy target | ✅ Complete (engine) |

### Key Differentiators

**vs. GoodNotes (24M users)**:
- ✅ Smart Typist (write anywhere → text appears in box)
- ✅ Date Intelligence (no competitor has this)
- ✅ Planning structure (not just blank canvas)

**vs. Full Focus Planner (20K @ $160/year)**:
- ✅ Digital intelligence (auto-routing, reminders)
- ✅ Auto-rollover (no manual rewriting)
- ✅ Sprint flexibility (3/6/12 months vs. quarterly only)
- ✅ Search entire history
- ✅ $34.99/year vs. $160/year (78% savings)

---

## 🏗️ Technology Stack

- **Language**: Swift 5.9+
- **UI**: SwiftUI
- **Database**: SwiftData with CloudKit sync
- **Handwriting**: PencilKit + Vision Framework
- **Recognition**: Natural Language Framework + Regex
- **Notifications**: UserNotifications
- **Payments**: StoreKit 2

---

## 📊 Monetization

| Tier | Price | Key Features |
|------|-------|--------------|
| **Free** | $0 | 1 planner, daily view, 10 tasks/day, 5 Smart Typist conversions/day |
| **Pro** | $34.99/year | Unlimited planners, Date Intelligence, Auto-Rollover, 5 goals, 5 habits |
| **Pro+** | $54.99/year | Unlimited goals/habits, Analytics, Custom Templates, 3 Planners |

**Revenue Targets**:
- Year 1: $250K (100K downloads, 8% conversion)
- Year 3: $2.76M (500K downloads, 10% conversion)

---

## 🎨 Design System

**Brand Identity**: "MOMENTUM"
- **Palette**: Warm cream (`#FBF8F3`), dark text (`#1A1A1A`), tan borders (`#E8E2D6`)
- **Typography**: SF Pro (sans-serif), New York (serif for notes)
- **Aesthetic**: Paper-inspired, warm, inviting, professional

See [Brand_Guidelines.md](Documentation/Brand_Guidelines.md) for complete details.

---

## 📈 Development Status

### ✅ Phase 0: Foundation (Complete)
- Data models (Entry, Reminder, TextBox, Goal, RoutingRecord, SubscriptionTier)
- Recognition engines (Date, Time, Handwriting)
- Services (Notification, Routing, Subscription)
- DailyView with three-column layout

### 🔄 Phase 1: Core MVP (In Progress)
- [ ] Rebrand to MOMENTUM
- [ ] Planner Library home screen
- [ ] Sprint system (3/6/12-month cycles)
- [ ] Auto-Rollover for incomplete tasks
- [ ] Onboarding carousel (4 screens)
- [ ] Routing prompt UI
- [ ] Weekly Review modal
- [ ] Task options menu

### ⏳ Phase 2: Goals & Reflection (Pending)
- [ ] Goal Detail page (SMARTER framework)
- [ ] Quarterly Reflection (auto-triggered)
- [ ] Settings (auto-rollover toggles)
- [ ] Sprint history

**Target Launch**: Early January 2027 (peak New Year's planner season)

---

## 🤝 Contributing

This is a proprietary project. All documentation and code are confidential.

---

## 📄 License

Copyright © 2026 MOMENTUM. All rights reserved.

---

**Generated with Claude Code** 🤖
