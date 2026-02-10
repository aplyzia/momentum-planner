//
//  HandwritingCanvasView.swift
//  MOMENTUM Planner
//
//  PencilKit canvas with handwriting recognition
//  Scratch area for write-anywhere input
//

import SwiftUI
import PencilKit

struct HandwritingCanvasView: View {
    @Binding var canvasView: PKCanvasView
    @Binding var activeTextBoxID: UUID?
    var onRecognitionComplete: (String, [RecognizedDate], [RecognizedTime]) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var isRecognizing: Bool = false

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Canvas area
                CanvasViewRepresentable(canvasView: $canvasView)
                    .background(Color(hex: "#FBF8F3"))

                // Action bar
                HStack(spacing: 16) {
                    Button(action: clearCanvas) {
                        Label("Clear", systemImage: "trash")
                            .foregroundColor(Color(hex: "#666666"))
                    }

                    Spacer()

                    if isRecognizing {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle())
                    }

                    Spacer()

                    Button(action: recognizeHandwriting) {
                        Label("Convert to Text", systemImage: "wand.and.stars")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(Color(hex: "#1A1A1A"))
                            .cornerRadius(8)
                    }
                    .disabled(canvasView.drawing.strokes.isEmpty)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 16)
                .background(Color.white)
            }
            .navigationTitle("Handwriting")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }

    private func clearCanvas() {
        canvasView.drawing = PKDrawing()
    }

    private func recognizeHandwriting() {
        isRecognizing = true

        HandwritingRecognitionEngine.shared.recognizeWithContext(
            from: canvasView.drawing,
            context: .freeform
        ) { result in
            isRecognizing = false

            switch result {
            case .success(let recognitionResult):
                onRecognitionComplete(
                    recognitionResult.text,
                    recognitionResult.dates,
                    recognitionResult.times
                )
                dismiss()

            case .failure(let error):
                print("Recognition error: \(error)")
                // Show error alert to user
            }
        }
    }
}

// UIViewRepresentable wrapper for PKCanvasView
struct CanvasViewRepresentable: UIViewRepresentable {
    @Binding var canvasView: PKCanvasView

    func makeUIView(context: Context) -> PKCanvasView {
        canvasView.tool = PKInkingTool(.pen, color: .black, width: 2)
        canvasView.backgroundColor = .clear
        canvasView.isOpaque = false
        return canvasView
    }

    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        // Update if needed
    }
}

#Preview {
    HandwritingCanvasView(
        canvasView: .constant(PKCanvasView()),
        activeTextBoxID: .constant(nil),
        onRecognitionComplete: { text, dates, times in
            print("Recognized: \(text)")
        }
    )
}
