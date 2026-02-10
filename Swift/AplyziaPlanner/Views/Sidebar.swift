//
//  Sidebar.swift
//  MOMENTUM Planner
//
//  Navigation sidebar with month/week navigation
//  V9 Design: Collapsed by default
//

import SwiftUI

struct Sidebar: View {
    @Binding var selectedView: NavigationView
    @Binding var selectedDate: Date

    @State private var isExpanded: Bool = false

    var body: some View {
        VStack(spacing: 16) {
            // Yearly view button (12)
            Button(action: { selectedView = .yearly }) {
                Text("12")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(selectedView == .yearly ? Color(hex: "#1A1A1A") : Color(hex: "#666666"))
                    .frame(width: 50, height: 50)
                    .background(selectedView == .yearly ? Color(hex: "#E8E2D6") : Color.clear)
                    .cornerRadius(8)
            }

            Divider()

            // Month buttons (JAN-DEC)
            if isExpanded {
                ScrollView {
                    VStack(spacing: 4) {
                        ForEach(monthNames, id: \.self) { month in
                            Button(action: {
                                // Navigate to that month
                                selectedView = .monthly
                            }) {
                                Text(month)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(Color(hex: "#666666"))
                                    .frame(width: 50, height: 30)
                            }
                        }
                    }
                }
            } else {
                // Collapsed: Show current month only
                Button(action: { isExpanded.toggle() }) {
                    Text(currentMonthAbbreviation)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(Color(hex: "#666666"))
                        .frame(width: 50, height: 30)
                }
            }

            Divider()

            // Notes button
            Button(action: { selectedView = .notes }) {
                Text("NOTE")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(selectedView == .notes ? Color(hex: "#1A1A1A") : Color(hex: "#666666"))
                    .frame(width: 50, height: 40)
                    .background(selectedView == .notes ? Color(hex: "#E8E2D6") : Color.clear)
                    .cornerRadius(8)
            }

            Spacer()
        }
        .frame(width: 60)
        .padding(.vertical, 16)
        .background(Color(hex: "#F5F1EB"))
    }

    private var monthNames: [String] {
        ["JAN", "FEB", "MAR", "APR", "MAY", "JUN", "JUL", "AUG", "SEP", "OCT", "NOV", "DEC"]
    }

    private var currentMonthAbbreviation: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM"
        return formatter.string(from: selectedDate).uppercased()
    }
}

#Preview {
    Sidebar(
        selectedView: .constant(.daily),
        selectedDate: .constant(Date())
    )
}
