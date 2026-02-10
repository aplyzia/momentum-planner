# MOMENTUM - Setup Instructions

## ⚠️ Current Status: NOT READY FOR XCODE

The Swift code files exist, but the Xcode project structure is **incomplete**. The project cannot be opened in Xcode yet.

---

## What's Complete ✅

### Swift Code (15 files)
All Swift files are written and ready:
- **App**: `AplyziaApp.swift`, `ContentView.swift`
- **Models** (6): Entry, Reminder, TextBox, Goal, RoutingRecord, SubscriptionTier
- **Recognition** (3): DateRecognitionEngine, TimeRecognitionEngine, HandwritingRecognitionEngine
- **Services** (3): NotificationService, RoutingService, SubscriptionService
- **Views** (1): DailyView

### Documentation
- Complete PRD alignment
- UX flow specification
- Competitive strategy
- Brand guidelines
- 32 design mockups

### Configuration
- ✅ `Info.plist` (with permissions for notifications and Apple Pencil)
- ✅ `.gitignore` (Xcode-specific)

---

## What's Missing ❌

### 1. Proper Xcode Project File
**Issue**: `AplyziaPlanner.xcodeproj/project.pbxproj` is a placeholder

**What's needed**:
- Properly generated Xcode project structure
- File references for all Swift files
- Build settings and configurations
- Target definitions
- Framework linkages (SwiftUI, SwiftData, Vision, UserNotifications, StoreKit)

### 2. Missing Views (Stub Implementations Required)
These views are referenced but don't exist yet:
- `NotesView.swift` (referenced in ContentView)
- `Sidebar.swift` (referenced in docs)
- `Toolbar.swift` (referenced in docs)
- `HandwritingCanvasView.swift` (referenced in DailyView)

### 3. Build Configuration
- No scheme file
- No build phases configured
- No product bundle identifier set

---

## How to Create a Proper Xcode Project

### Option 1: Create in Xcode (Recommended)

1. **Open Xcode** → File → New → Project
2. Choose **iOS** → **App**
3. Set:
   - Product Name: `MOMENTUM`
   - Organization Identifier: `com.momentum` (or your team ID)
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Storage: **SwiftData**
4. Save to: `/Users/veelee/Aplyzia Planner/Swift/`
5. **Replace** the generated files with our existing Swift files:
   - Delete Xcode's generated `ContentView.swift`
   - Drag all files from `AplyziaPlanner/` folders into Xcode project navigator
   - Add to target when prompted

6. **Add Capabilities**:
   - Select project → Target → Signing & Capabilities
   - Add: **Push Notifications**
   - Add: **iCloud** → Enable CloudKit
   - Add: **In-App Purchase** (for StoreKit 2)

7. **Update Info.plist**:
   - Use the `Info.plist` we created (already has notification permissions)

8. **Test Build**: Cmd+B to build

### Option 2: Use Command Line (Advanced)

```bash
cd "/Users/veelee/Aplyzia Planner/Swift"

# Create new Xcode project programmatically (requires xcodeproj gem)
gem install xcodeproj
ruby generate_xcode_project.rb  # (script needs to be written)
```

---

## Missing Stub Implementations

Before the project will compile, we need stub views:

### NotesView.swift
```swift
import SwiftUI

struct NotesView: View {
    var body: some View {
        Text("Notes View - Coming Soon")
            .font(.title)
    }
}
```

### Sidebar.swift
```swift
import SwiftUI

struct Sidebar: View {
    @Binding var selectedView: NavigationView
    @Binding var selectedDate: Date

    var body: some View {
        Text("Sidebar - Coming Soon")
    }
}
```

### Toolbar.swift
```swift
import SwiftUI

struct Toolbar: View {
    var body: some View {
        HStack {
            Text("Toolbar - Coming Soon")
        }
    }
}
```

### HandwritingCanvasView.swift
```swift
import SwiftUI
import PencilKit

struct HandwritingCanvasView: View {
    @Binding var canvasView: PKCanvasView
    @Binding var activeTextBoxID: UUID?
    var onRecognitionComplete: (String, [RecognizedDate], [RecognizedTime]) -> Void

    var body: some View {
        Text("Handwriting Canvas - Coming Soon")
    }
}
```

---

## Recommended Approach

### Immediate Steps (To Make Git-Ready)

1. **Create stubs for missing views** (10 minutes)
   - Add NotesView.swift, Sidebar.swift, Toolbar.swift, HandwritingCanvasView.swift

2. **Create new Xcode project** (5 minutes)
   - Use Xcode → New Project
   - Save alongside existing code

3. **Import existing Swift files** (5 minutes)
   - Drag all `.swift` files into Xcode
   - Ensure target membership is set

4. **Add capabilities** (5 minutes)
   - Push Notifications
   - iCloud + CloudKit
   - In-App Purchase

5. **Test build** (1 minute)
   - Cmd+B to verify compilation

6. **Initialize Git** (2 minutes)
   ```bash
   cd "/Users/veelee/Aplyzia Planner"
   git init
   git add .
   git commit -m "Initial commit: MOMENTUM planner foundation"
   ```

**Total Time**: ~30 minutes to make git/Xcode ready

---

## Why Not Ready Now?

The current structure is **code-complete** but **not project-complete**. Think of it like this:

- ✅ All the **ingredients** (Swift files) are prepared
- ❌ The **recipe book** (Xcode project file) hasn't been written
- ❌ Some **garnishes** (stub views) are missing

You **cannot**:
- Open `AplyziaPlanner.xcodeproj` in Xcode (will fail)
- Build the project (no build system)
- Run on simulator or device (no target)

You **can**:
- Read all the Swift source code
- Review the architecture
- Understand the implementation
- See all documentation and designs

---

## Next Steps

**Do you want me to:**

1. ✅ **Create the missing stub views** (NotesView, Sidebar, Toolbar, HandwritingCanvas)?
   - This will make the code compilable once Xcode project is set up

2. ✅ **Write step-by-step instructions** for creating the Xcode project manually?
   - You'll do this in Xcode GUI (5-10 minutes)

3. ⏳ **Wait for you to create the Xcode project**, then help import files?

**After you choose**, we can:
- Initialize git repository
- Push to GitHub
- Open in Xcode
- Build and run on iPad simulator

---

## Current Folder Structure

```
Aplyzia Planner/
├── .gitignore ✅
├── README.md ✅
├── SETUP.md ✅ (this file)
│
├── Documentation/ ✅
├── Design/ ✅
│
└── Swift/
    ├── AplyziaPlanner/ ✅ (15 Swift files)
    │   ├── App/
    │   ├── Models/
    │   ├── Recognition/
    │   ├── Services/
    │   ├── Views/
    │   └── Info.plist ✅
    │
    └── AplyziaPlanner.xcodeproj/ ❌ (placeholder only)
```

**Status**: 95% complete — just needs Xcode project setup + 4 stub views

---

**Generated with Claude Code** 🤖
