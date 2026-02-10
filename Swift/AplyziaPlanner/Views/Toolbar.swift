//
//  Toolbar.swift
//  MOMENTUM Planner
//
//  Main toolbar with 6 tools (V9 design: pop-up on demand)
//

import SwiftUI

struct Toolbar: View {
    @State private var isVisible: Bool = false

    var body: some View {
        HStack(spacing: 0) {
            Spacer()

            if isVisible {
                HStack(spacing: 24) {
                    ToolButton(icon: "photo", title: "Image")
                    ToolButton(icon: "pencil", title: "Pen")
                    ToolButton(icon: "textformat", title: "Text")
                    ToolButton(icon: "square.on.square", title: "Layout")
                    ToolButton(icon: "crop", title: "Crop")
                    ToolButton(icon: "square.and.arrow.up", title: "Export")
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 2)
                )
                .transition(.scale.combined(with: .opacity))
            }

            Spacer()
        }
        .frame(height: 60)
        .onTapGesture {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                isVisible.toggle()
            }
        }
    }
}

struct ToolButton: View {
    let icon: String
    let title: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(Color(hex: "#1A1A1A"))

            Text(title)
                .font(.system(size: 10))
                .foregroundColor(Color(hex: "#666666"))
        }
        .frame(width: 60, height: 50)
        .contentShape(Rectangle())
    }
}

#Preview {
    Toolbar()
        .background(Color(hex: "#FBF8F3"))
}
