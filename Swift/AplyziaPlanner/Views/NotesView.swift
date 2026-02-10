//
//  NotesView.swift
//  MOMENTUM Planner
//
//  Notes view placeholder - to be implemented in Phase 1
//

import SwiftUI

struct NotesView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "note.text")
                .font(.system(size: 60))
                .foregroundColor(Color(hex: "#CCCCCC"))

            Text("Notes View")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(Color(hex: "#1A1A1A"))

            Text("Coming Soon")
                .font(.system(size: 16))
                .foregroundColor(Color(hex: "#666666"))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(hex: "#FBF8F3"))
    }
}

#Preview {
    NotesView()
}
