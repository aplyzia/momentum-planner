//
//  ContentView.swift
//  Aplyzia Planner
//
//  Main container view with sidebar navigation
//

import SwiftUI

struct ContentView: View {
    @State private var selectedView: NavigationView = .daily
    @State private var selectedDate: Date = Date()
    @State private var isSidebarVisible: Bool = true

    var body: some View {
        NavigationSplitView {
            // Sidebar
            Sidebar(
                selectedView: $selectedView,
                selectedDate: $selectedDate
            )
        } detail: {
            // Main content area
            ZStack {
                // Canvas background - warm cream
                Color(hex: "#FBF8F3")
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    // Toolbar
                    Toolbar()
                        .padding(.top, 8)

                    // Main view
                    viewForSelection()
                }
            }
        }
        .navigationSplitViewStyle(.balanced)
    }

    @ViewBuilder
    private func viewForSelection() -> some View {
        switch selectedView {
        case .daily:
            DailyView(date: selectedDate)
        case .weekly:
            WeeklyView(date: selectedDate)
        case .monthly:
            MonthlyView(date: selectedDate)
        case .yearly:
            YearlyView(year: Calendar.current.component(.year, from: selectedDate))
        case .notes:
            NotesView()
        }
    }
}

enum NavigationView {
    case yearly
    case monthly
    case weekly
    case daily
    case notes
}

// Color extension for hex colors
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
