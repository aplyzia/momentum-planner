//
//  DailyView.swift
//  Aplyzia Planner
//
//  Daily view with three-column layout (Focus Points, Action List, Notes)
//

import SwiftUI
import SwiftData
import PencilKit

struct DailyView: View {
    let date: Date

    @Environment(\.modelContext) private var modelContext
    @Query private var entries: [Entry]
    @Query private var textBoxes: [TextBox]

    @State private var canvasView = PKCanvasView()
    @State private var showHandwritingCanvas = false
    @State private var activeTextBoxID: UUID?

    private let calendar = Calendar.current

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header
                headerView

                // Three-column layout
                HStack(alignment: .top, spacing: 16) {
                    // Left Column - Focus Points + Time Block
                    VStack(spacing: 20) {
                        focusPointsSection
                        timeBlockSection
                    }
                    .frame(width: 280)

                    // Center Column - Action List
                    actionListSection
                        .frame(width: 280)

                    // Right Column - Notes + Today's Win
                    VStack(spacing: 20) {
                        notesSection
                        todaysWinSection
                    }
                    .frame(width: 280)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 20)

                // Scratch Area (bottom)
                scratchAreaSection
                    .padding(.top, 40)
            }
        }
        .background(Color(hex: "#FBF8F3"))
        .sheet(isPresented: $showHandwritingCanvas) {
            HandwritingCanvasView(
                canvasView: $canvasView,
                activeTextBoxID: $activeTextBoxID,
                onRecognitionComplete: handleRecognizedText
            )
        }
    }

    // MARK: - Header

    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(dayName)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(Color(hex: "#1A1A1A"))

                Text(dateString)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(Color(hex: "#666666"))
            }

            Spacer()

            Button(action: { showHandwritingCanvas = true }) {
                Image(systemName: "pencil")
                    .font(.system(size: 20))
                    .foregroundColor(Color(hex: "#1A1A1A"))
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 20)
    }

    // MARK: - Focus Points Section

    private var focusPointsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text("FOCUS POINTS")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Color(hex: "#1A1A1A"))

                Text("Most important tasks.")
                    .font(.system(size: 11, weight: .regular))
                    .foregroundColor(Color(hex: "#666666"))
            }

            // 7 task rows
            ForEach(0..<7) { index in
                TaskRow(
                    entry: focusPointEntries.indices.contains(index) ? focusPointEntries[index] : nil,
                    onToggle: { toggleTask($0) }
                )
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(hex: "#E8E2D6"), lineWidth: 1)
        )
    }

    // MARK: - Action List Section

    private var actionListSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("ACTION LIST")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Color(hex: "#1A1A1A"))

                Spacer()

                Text("☺")
                    .font(.system(size: 14))
            }

            ScrollView {
                VStack(spacing: 8) {
                    ForEach(actionListEntries) { entry in
                        TaskRow(entry: entry, onToggle: { toggleTask($0) })
                    }

                    // Add button for new tasks
                    Button(action: { addNewTask(type: .actionList) }) {
                        HStack {
                            Image(systemName: "square")
                                .font(.system(size: 16))
                                .foregroundColor(Color(hex: "#CCCCCC"))

                            Text("Add task...")
                                .font(.system(size: 14))
                                .foregroundColor(Color(hex: "#999999"))

                            Spacer()
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(hex: "#E8E2D6"), lineWidth: 1)
        )
        .frame(height: 600)
    }

    // MARK: - Notes Section

    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("NOTES")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(Color(hex: "#1A1A1A"))

            // Grid paper area
            ZStack {
                GridPatternView()

                // Notes content
                Text("Tap to add notes...")
                    .font(.system(size: 14))
                    .foregroundColor(Color(hex: "#CCCCCC"))
            }
            .frame(height: 250)
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(hex: "#E8E2D6"), lineWidth: 1)
        )
    }

    // MARK: - Time Block Section

    private var timeBlockSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("TIME BLOCK")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(Color(hex: "#1A1A1A"))

            VStack(spacing: 0) {
                ForEach(timeSlots, id: \.self) { time in
                    HStack {
                        Text(time)
                            .font(.system(size: 12))
                            .foregroundColor(Color(hex: "#666666"))
                            .frame(width: 60, alignment: .leading)

                        Divider()

                        Text("")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .frame(height: 30)
                    }
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color(hex: "#E8E2D6")),
                        alignment: .bottom
                    )
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(hex: "#E8E2D6"), lineWidth: 1)
        )
    }

    // MARK: - Today's Win Section

    private var todaysWinSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("TODAY'S WIN")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(Color(hex: "#1A1A1A"))

            VStack(spacing: 8) {
                ForEach(0..<3) { _ in
                    Rectangle()
                        .frame(height: 1)
                        .foregroundColor(Color(hex: "#E8E2D6"))
                        .padding(.vertical, 8)
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(hex: "#E8E2D6"), lineWidth: 1)
        )
    }

    // MARK: - Scratch Area Section

    private var scratchAreaSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("SCRATCH AREA")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Color(hex: "#666666"))

                Spacer()

                Button("Clear") {
                    // Clear scratch area
                }
                .font(.system(size: 12))
                .foregroundColor(Color(hex: "#999999"))
            }

            Rectangle()
                .fill(Color.white.opacity(0.5))
                .frame(height: 200)
                .overlay(
                    Text("Write here - handwriting will convert to text")
                        .font(.system(size: 14))
                        .foregroundColor(Color(hex: "#CCCCCC"))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(style: StrokeStyle(lineWidth: 2, dash: [5, 5]))
                        .foregroundColor(Color(hex: "#CCCCCC"))
                )
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 40)
    }

    // MARK: - Computed Properties

    private var dayName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter.string(from: date).uppercased()
    }

    private var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd"
        return formatter.string(from: date)
    }

    private var timeSlots: [String] {
        let formatter = DateFormatter()
        formatter.dateFormat = "h a"

        var slots: [String] = []
        for hour in [6, 7, 8, 9, 10, 11, 12, 1, 2, 3, 4, 5] {
            let isPM = hour <= 5 && slots.count >= 7
            slots.append(hour == 12 ? "12 PM" : "\(hour) \(isPM ? "PM" : "AM")")
        }
        return slots
    }

    private var focusPointEntries: [Entry] {
        entries.filter { $0.entryType == .task && !$0.isCompleted }
            .prefix(7)
            .map { $0 }
    }

    private var actionListEntries: [Entry] {
        entries.filter { $0.entryType == .task }
    }

    // MARK: - Actions

    private func toggleTask(_ entry: Entry) {
        entry.isCompleted.toggle()
        entry.completedDate = entry.isCompleted ? Date() : nil
        try? modelContext.save()
    }

    private func addNewTask(type: TaskType) {
        let newEntry = Entry(
            content: "",
            entryType: .task,
            targetDate: date,
            hasCheckbox: true
        )
        modelContext.insert(newEntry)
    }

    private func handleRecognizedText(_ text: String, dates: [RecognizedDate], times: [RecognizedTime]) {
        // Create new entry with recognized text
        let newEntry = Entry(
            content: text,
            entryType: .task,
            targetDate: dates.first?.date ?? date,
            targetTime: times.first?.time,
            hasCheckbox: true
        )

        modelContext.insert(newEntry)

        // Show routing prompt if dates/times were found
        if !dates.isEmpty || !times.isEmpty {
            // Show routing and reminder prompt
        }
    }
}

// MARK: - Supporting Views

struct TaskRow: View {
    let entry: Entry?
    let onToggle: (Entry) -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: {
                if let entry = entry {
                    onToggle(entry)
                }
            }) {
                Image(systemName: entry?.isCompleted == true ? "checkmark.square.fill" : "square")
                    .font(.system(size: 16))
                    .foregroundColor(entry?.isCompleted == true ? Color(hex: "#4CAF50") : Color(hex: "#CCCCCC"))
            }

            if let entry = entry {
                Text(entry.content)
                    .font(.system(size: 14))
                    .foregroundColor(Color(hex: "#1A1A1A"))
                    .strikethrough(entry.isCompleted)

                Spacer()

                if entry.isStarred {
                    Image(systemName: "star.fill")
                        .font(.system(size: 12))
                        .foregroundColor(Color(hex: "#FFB800"))
                }
            } else {
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(Color(hex: "#E8E2D6"))
            }
        }
        .padding(.vertical, 8)
    }
}

struct GridPatternView: View {
    let gridSize: CGFloat = 20

    var body: some View {
        Canvas { context, size in
            let columns = Int(size.width / gridSize)
            let rows = Int(size.height / gridSize)

            for row in 0...rows {
                let y = CGFloat(row) * gridSize
                context.stroke(
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: y))
                        path.addLine(to: CGPoint(x: size.width, y: y))
                    },
                    with: .color(Color(hex: "#E8E2D6").opacity(0.3)),
                    lineWidth: 0.5
                )
            }

            for column in 0...columns {
                let x = CGFloat(column) * gridSize
                context.stroke(
                    Path { path in
                        path.move(to: CGPoint(x: x, y: 0))
                        path.addLine(to: CGPoint(x: x, y: size.height))
                    },
                    with: .color(Color(hex: "#E8E2D6").opacity(0.3)),
                    lineWidth: 0.5
                )
            }
        }
    }
}

enum TaskType {
    case focusPoint
    case actionList
}
